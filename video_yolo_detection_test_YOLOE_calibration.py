import threading
import time
from threading import Thread

import cv2
import numpy as np
import supervision as sv
import torch
from scipy.io import loadmat
from ultralytics import YOLO, YOLOE


class CalibrationLoader:
    """Loads camera calibration from .mat file."""
    
    def __init__(self, mat_file_path):
        self.mat_file_path = mat_file_path
        self.camera_matrix = None
        self.dist_coeffs = None
        self.fx = None
        self.fy = None
        self.cx = None
        self.cy = None

    def load(self):
        data = loadmat(self.mat_file_path)
        cam_matrix = np.array(data['cameraMatrix'], dtype=np.float64)
        dist_coeffs = np.array(data['distCoeffs'], dtype=np.float64).ravel()

        if dist_coeffs.size < 5:
            dist_coeffs = np.pad(dist_coeffs, (0, 5 - dist_coeffs.size), 'constant')
        elif dist_coeffs.size > 5:
            dist_coeffs = dist_coeffs[:5]

        self.camera_matrix = cam_matrix
        self.dist_coeffs = dist_coeffs
        
        # Extract intrinsic parameters
        self.fx = cam_matrix[0, 0]
        self.fy = cam_matrix[1, 1]
        self.cx = cam_matrix[0, 2]
        self.cy = cam_matrix[1, 2]
        
        print(f"Camera intrinsics loaded:")
        print(f"  Focal length: fx={self.fx:.2f}, fy={self.fy:.2f}")
        print(f"  Principal point: cx={self.cx:.2f}, cy={self.cy:.2f}")
        
        return cam_matrix, dist_coeffs


class PixelToWorldConverter:
    """Converts pixel coordinates to world coordinates (mm) using camera calibration."""
    
    def __init__(self, camera_matrix, dist_coeffs, object_height_mm=0):
        """
        Initialize converter with camera parameters.
        
        Args:
            camera_matrix: 3x3 camera intrinsic matrix
            dist_coeffs: Distortion coefficients
            object_height_mm: Height of detection plane from camera (Z coordinate in mm)
                              Set to 0 if objects are on the same plane as calibration
        """
        self.camera_matrix = camera_matrix
        self.dist_coeffs = dist_coeffs
        self.object_height_mm = object_height_mm
        
        # Extract intrinsic parameters
        self.fx = camera_matrix[0, 0]
        self.fy = camera_matrix[1, 1]
        self.cx = camera_matrix[0, 2]
        self.cy = camera_matrix[1, 2]
        
        # Pre-compute inverse camera matrix for faster conversion
        self.inv_camera_matrix = np.linalg.inv(camera_matrix)
        
    def pixel_to_world(self, pixel_x, pixel_y, depth_mm=None):
        """
        Convert pixel coordinates to world coordinates (mm).
        
        Args:
            pixel_x, pixel_y: Pixel coordinates in image
            depth_mm: Optional depth in mm. If None, assumes object is at object_height_mm
            
        Returns:
            world_x, world_y: World coordinates in mm
        """
        # Undistort pixel coordinates
        pixel_homogeneous = np.array([[[pixel_x, pixel_y]]], dtype=np.float32)
        undistorted_pixels = cv2.undistortPoints(
            pixel_homogeneous, 
            self.camera_matrix, 
            self.dist_coeffs, 
            P=self.camera_matrix
        )
        undistorted_x = undistorted_pixels[0][0][0]
        undistorted_y = undistorted_pixels[0][0][1]
        
        # If depth is not provided, use object height and solve for depth
        if depth_mm is None:
            # Assuming object is on a plane at Z = object_height_mm
            # We need to know the camera height or scale factor
            # For a simple approximation, use the focal length
            depth_mm = self.fx  # This is a placeholder; adjust based on your setup
        
        # Convert to world coordinates using pinhole camera model
        world_x = (undistorted_x - self.cx) * depth_mm / self.fx
        world_y = (undistorted_y - self.cy) * depth_mm / self.fy
        world_z = depth_mm
        
        return world_x, world_y, world_z
    
    def pixel_to_world_with_depth(self, pixel_x, pixel_y, depth_mm):
        """
        Convert pixel to world coordinates with known depth.
        
        Args:
            pixel_x, pixel_y: Pixel coordinates
            depth_mm: Depth (Z distance) in mm from camera
            
        Returns:
            world_x, world_y, world_z: World coordinates in mm
        """
        # Undistort pixel
        pixel_homogeneous = np.array([[[pixel_x, pixel_y]]], dtype=np.float32)
        undistorted_pixels = cv2.undistortPoints(
            pixel_homogeneous, 
            self.camera_matrix, 
            self.dist_coeffs, 
            P=self.camera_matrix
        )
        undistorted_x = undistorted_pixels[0][0][0]
        undistorted_y = undistorted_pixels[0][0][1]
        
        # Pinhole camera model
        world_x = (undistorted_x - self.cx) * depth_mm / self.fx
        world_y = (undistorted_y - self.cy) * depth_mm / self.fy
        
        return world_x, world_y, depth_mm
    
    def estimate_depth_from_ball_size(self, ball_pixel_diameter, real_ball_diameter_mm=40):
        """
        Estimate depth based on ball size in pixels.
        
        Args:
            ball_pixel_diameter: Diameter of ball in pixels
            real_ball_diameter_mm: Real ball diameter in mm
            
        Returns:
            depth_mm: Estimated depth in mm
        """
        if ball_pixel_diameter > 0:
            depth_mm = (self.fx * real_ball_diameter_mm) / ball_pixel_diameter
            return depth_mm
        return None


class DynamicColorPalette:
    """Generates color palette for detections."""
    
    COLOR_MAP = {"ball": (0, 255, 255)}

    @classmethod
    def create_for_classes(cls, target_classes):
        colors = []
        for name in target_classes:
            name_lower = name.lower()
            matched_color = (0, 255, 255)
            for key, bgr in cls.COLOR_MAP.items():
                if key in name_lower:
                    matched_color = bgr
                    break
            colors.append(sv.Color(*matched_color))
        return sv.ColorPalette(colors=colors)


class ImagePreprocessor:
    """Enhances image for better detection."""
    
    def __init__(self, enable_enhancement=True):
        self.enable_enhancement = enable_enhancement
        self.brightness_alpha = 1.3
        self.brightness_beta = 20
        self.saturation_alpha = 1.5
        self.sharpness_amount = 1.2

    def quick_enhance(self, frame):
        """Fast image enhancement for real-time performance."""
        if not self.enable_enhancement:
            return frame

        # Brightness and contrast
        enhanced = cv2.convertScaleAbs(frame, alpha=self.brightness_alpha, beta=self.brightness_beta)

        # Increase saturation
        hsv = cv2.cvtColor(enhanced, cv2.COLOR_BGR2HSV)
        h, s, v = cv2.split(hsv)
        s = cv2.multiply(s, self.saturation_alpha)
        s = np.clip(s, 0, 255).astype(np.uint8)
        enhanced = cv2.merge([h, s, v])
        enhanced = cv2.cvtColor(enhanced, cv2.COLOR_HSV2BGR)

        # Light sharpening
        kernel = np.array([[0, -1, 0], [-1, 5, -1], [0, -1, 0]])
        enhanced = cv2.filter2D(enhanced, -1, kernel)

        return enhanced


class VideoStream:
    """Threaded video stream reader."""
    
    def __init__(self, src, width=640, height=480):
        self.cap = cv2.VideoCapture(src)
        self.cap.set(cv2.CAP_PROP_FRAME_WIDTH, width)
        self.cap.set(cv2.CAP_PROP_FRAME_HEIGHT, height)
        self.cap.set(cv2.CAP_PROP_BUFFERSIZE, 1)
        self.cap.set(cv2.CAP_PROP_FPS, 30)

        self.latest_frame = None
        self.stopped = False
        self.lock = threading.Lock()

    def start(self):
        thread = Thread(target=self._update, args=())
        thread.daemon = True
        thread.start()
        return self

    def _update(self):
        while not self.stopped:
            ret, frame = self.cap.read()
            if ret:
                with self.lock:
                    self.latest_frame = frame
            else:
                time.sleep(0.01)

    def read(self):
        with self.lock:
            if self.latest_frame is not None:
                return self.latest_frame.copy()
            return None

    def stop(self):
        self.stopped = True
        time.sleep(0.1)
        self.cap.release()

    def isOpened(self):
        return self.cap.isOpened()


class YOLOEVideoDetector:
    """YOLO detector with camera calibration for world coordinate transformation."""
    
    def __init__(
        self,
        model_path,
        video_path,
        target_classes,
        conf_threshold=0.25,
        imgsz=320,
        max_det=1,
        use_preprocessing=True,
        use_calibration=True,
        mat_file="camera_calibration_ball.mat",
        known_distance_mm=None,
        real_ball_diameter_mm=40,  # Typical ball diameter in mm
    ):
        self.video_path = video_path
        self.conf_threshold = conf_threshold
        self.target_classes = target_classes
        self.imgsz = imgsz
        self.max_det = max_det
        self.use_calibration = use_calibration
        self.known_distance_mm = known_distance_mm
        self.real_ball_diameter_mm = real_ball_diameter_mm

        # Initialize preprocessor
        self.preprocessor = ImagePreprocessor(enable_enhancement=use_preprocessing)

        # Initialize calibration
        self.pixel_to_world_converter = None
        if self.use_calibration:
            self._initialize_calibration(mat_file)

        # Auto-select hardware acceleration
        if torch.cuda.is_available():
            self.device = "cuda"
            self.half = True
        elif torch.backends.mps.is_available():
            self.device = "mps"
            self.half = False
        else:
            self.device = "cpu"
            self.half = False

        print(f"Using device: {self.device.upper()}")
        print(f"Image preprocessing: {'Enabled' if use_preprocessing else 'Disabled'}")
        print(f"Camera calibration: {'Enabled' if use_calibration else 'Disabled'}")

        # Initialize model
        self.is_yoloe = "yoloe" in model_path.lower()

        if self.is_yoloe:
            self.model = YOLOE(model_path)
            text_embeddings = self.model.get_text_pe(self.target_classes)
            self.model.set_classes(self.target_classes, text_embeddings)
        else:
            self.model = YOLO(model_path)
            print(f"Using model: {model_path}")

        # Build palette
        self.palette = DynamicColorPalette.create_for_classes(self.target_classes)

        # Instantiate annotators
        self.box_annotator = sv.BoxAnnotator(
            color=self.palette, color_lookup=sv.ColorLookup.CLASS, thickness=2
        )
        self.label_annotator = sv.LabelAnnotator(
            color=self.palette,
            color_lookup=sv.ColorLookup.CLASS,
            text_scale=0.5,
            text_padding=5,
        )

    def _initialize_calibration(self, mat_file):
        """Initialize camera calibration from .mat file."""
        try:
            loader = CalibrationLoader(mat_file)
            camera_matrix, dist_coeffs = loader.load()
            
            # Initialize pixel to world converter
            self.pixel_to_world_converter = PixelToWorldConverter(
                camera_matrix, 
                dist_coeffs,
                object_height_mm=0  # Assume objects at same plane as calibration
            )
            
        except Exception as e:
            print(f"Warning: Could not load calibration file {mat_file}: {e}")
            print("Running without world coordinate transformation...")
            self.use_calibration = False

    def get_world_coordinates(self, bbox, frame_shape=None):
        """
        Convert YOLO bounding box to world coordinates.
        
        Args:
            bbox: [x1, y1, x2, y2] bounding box in pixels
            frame_shape: (height, width) of frame (optional)
            
        Returns:
            (world_x, world_y, depth_mm) or None if conversion fails
        """
        if not self.use_calibration or self.pixel_to_world_converter is None:
            return None
        
        x1, y1, x2, y2 = bbox
        
        # Get center of bounding box
        center_x = (x1 + x2) / 2
        center_y = (y1 + y2) / 2
        
        # Get ball diameter in pixels (use width for approximation)
        ball_pixel_diameter = x2 - x1
        
        try:
            # Option 1: Use known distance if provided
            if self.known_distance_mm is not None:
                world_coords = self.pixel_to_world_converter.pixel_to_world_with_depth(
                    center_x, center_y, self.known_distance_mm
                )
                return world_coords
            
            # Option 2: Estimate depth from ball size
            depth_mm = self.pixel_to_world_converter.estimate_depth_from_ball_size(
                ball_pixel_diameter, 
                self.real_ball_diameter_mm
            )
            
            if depth_mm is not None and depth_mm > 0:
                world_coords = self.pixel_to_world_converter.pixel_to_world_with_depth(
                    center_x, center_y, depth_mm
                )
                return world_coords
            else:
                # Fallback: use fx as depth approximation
                world_coords = self.pixel_to_world_converter.pixel_to_world(
                    center_x, center_y
                )
                return world_coords
                
        except Exception as e:
            print(f"Error converting coordinates: {e}")
            return None

    def process_frame(self, frame):
        """Process frame with YOLO detection and world coordinate transformation."""
        # Apply preprocessing
        if self.preprocessor.enable_enhancement:
            processed_frame = self.preprocessor.quick_enhance(frame)
        else:
            processed_frame = frame.copy()
        
        # Run YOLO inference
        if self.is_yoloe:
            results = self.model(
                processed_frame,
                conf=self.conf_threshold,
                device=self.device,
                half=self.half,
                imgsz=self.imgsz,
                max_det=self.max_det,
                verbose=False,
            )
        else:
            results = self.model(
                processed_frame,
                conf=self.conf_threshold,
                device=self.device,
                half=self.half,
                imgsz=self.imgsz,
                max_det=self.max_det,
                verbose=False,
                classes=[32],  # 32 = sports ball
            )
        
        detections = sv.Detections.from_ultralytics(results[0])
        
        if len(detections) == 0:
            return processed_frame if self.preprocessor.enable_enhancement else frame
        
        # Create labels with world coordinates
        labels = []
        world_positions = []
        
        for i, (class_id, confidence) in enumerate(zip(detections.class_id, detections.confidence)):
            # Get bounding box coordinates
            if hasattr(detections, 'xyxy') and len(detections.xyxy) > i:
                bbox = detections.xyxy[i]
                x1, y1, x2, y2 = bbox
                
                # Get world coordinates
                world_coords = self.get_world_coordinates(bbox)
                
                # Create label
                if self.is_yoloe:
                    class_name = self.target_classes[class_id]
                else:
                    class_name = "colored ball"
                
                if world_coords is not None:
                    world_x, world_y, depth = world_coords
                    label = f"{class_name} {confidence:.2f} | X:{world_x:.1f} Y:{world_y:.1f} Z:{depth:.1f}mm"
                    world_positions.append((world_x, world_y, depth))
                else:
                    label = f"{class_name} {confidence:.2f}"
                    world_positions.append(None)
                
                labels.append(label)
                
                # Draw additional info on frame
                if world_coords is not None:
                    center_x = int((x1 + x2) / 2)
                    center_y = int((y1 + y2) / 2)
                    
                    # Draw crosshair at center
                    cv2.drawMarker(
                        frame, 
                        (center_x, center_y), 
                        (0, 255, 255), 
                        markerType=cv2.MARKER_CROSS, 
                        markerSize=20, 
                        thickness=2
                    )
        
        # Draw on frame
        display_frame = frame.copy()
        
        annotated_frame = self.box_annotator.annotate(
            scene=display_frame, detections=detections
        )
        annotated_frame = self.label_annotator.annotate(
            scene=annotated_frame, detections=detections, labels=labels
        )
        
        # Add calibration status
        if self.use_calibration and self.pixel_to_world_converter is not None:
            status_text = "World coordinates: ENABLED"
            cv2.putText(
                annotated_frame,
                status_text,
                (10, annotated_frame.shape[0] - 20),
                cv2.FONT_HERSHEY_SIMPLEX,
                0.6,
                (0, 255, 0),
                2
            )
        elif self.use_calibration:
            status_text = "World coordinates: ERROR"
            cv2.putText(
                annotated_frame,
                status_text,
                (10, annotated_frame.shape[0] - 20),
                cv2.FONT_HERSHEY_SIMPLEX,
                0.6,
                (0, 0, 255),
                2
            )

        return annotated_frame

    def run(self, output_path=None, quality=0.5, frame_skip=1):
        """Run detection on video stream."""
        if "http" in self.video_path or "rtsp" in self.video_path:
            print("Using threaded video stream for live feed...")
            cap = VideoStream(self.video_path, width=640, height=480).start()
        else:
            cap = cv2.VideoCapture(self.video_path)

        if not cap.isOpened():
            print(f"Error: Could not open video file {self.video_path}")
            return

        frame_count = 0
        fps_start_time = time.time()
        fps_frame_count = 0

        try:
            while True:
                if "http" in self.video_path or "rtsp" in self.video_path:
                    frame = cap.read()
                    if frame is None:
                        time.sleep(0.01)
                        continue
                else:
                    ret, frame = cap.read()
                    if not ret:
                        break

                frame_count += 1
                if frame_count % frame_skip != 0:
                    continue
                
                last_annotated_frame = self.process_frame(frame)

                # Calculate FPS
                fps_frame_count += 1
                elapsed = time.time() - fps_start_time
                if elapsed >= 1.0:
                    fps = fps_frame_count / elapsed
                    print(f"FPS: {fps:.1f}    ", end="\r")
                    fps_start_time = time.time()
                    fps_frame_count = 0

                cv2.imshow("YOLO Detection with World Coordinates", last_annotated_frame)

                key = cv2.waitKey(1) & 0xFF
                if key == ord("q"):
                    break
                elif key == ord("e"):
                    self.preprocessor.enable_enhancement = not self.preprocessor.enable_enhancement
                    print(f"\nPreprocessing: {'Enabled' if self.preprocessor.enable_enhancement else 'Disabled'}")
                elif key == ord("c"):
                    self.use_calibration = not self.use_calibration
                    print(f"\nCalibration: {'Enabled' if self.use_calibration else 'Disabled'}")

        finally:
            if hasattr(cap, "stop"):
                cap.stop()
            else:
                cap.release()
            cv2.destroyAllWindows()
            print("\nVideo processing complete.")


if __name__ == "__main__":
    TARGET_CLASSES = ["colored ball"]
    
    MODEL_PATH = "C:/Users/amuntu/Desktop/splitter/yolo11n.onnx"
    VIDEO_PATH = "http://192.168.137.72/stream"
    
    detector = YOLOEVideoDetector(
        model_path=MODEL_PATH,
        video_path=VIDEO_PATH,
        target_classes=TARGET_CLASSES,
        conf_threshold=0.001,
        imgsz=320,
        max_det=1,
        use_preprocessing=True,
        use_calibration=True,
        mat_file="camera_calibration_ball.mat",  # Path to your calibration file
        known_distance_mm=None,  # Set to known distance if you want fixed depth
        real_ball_diameter_mm=40,  # Adjust based on your ball size
    )

    detector.run(
        output_path="C:/Users/amuntu/Desktop/splitter/BALL3_lower_quality.mp4",
        quality=0.5,
        frame_skip=1,
    )