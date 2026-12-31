from PIL import Image, ImageDraw

# ==============================
# Configuration
# ==============================

# A4 at 300 DPI
PAGE_WIDTH = 2480
PAGE_HEIGHT = 3508
DPI = 300

# Chessboard parameters
SQUARE_SIZE_MM = 12.5
# 20 -> 8
# x -> 3
# x = 20 * 3 / 8 = 7.5
# Number of squares
# (For OpenCV calibration a common board is 10x7 squares,
# corresponding to 9x6 inner corners.)
NUM_SQUARES_X = 5
NUM_SQUARES_Y = 8

# ==============================
# Conversion
# ==============================

MM_PER_INCH = 25.4
PIXELS_PER_MM = DPI / MM_PER_INCH

square_px = round(SQUARE_SIZE_MM * PIXELS_PER_MM)

board_width = NUM_SQUARES_X * square_px
board_height = NUM_SQUARES_Y * square_px

# Center the board
offset_x = (PAGE_WIDTH - board_width) // 2
offset_y = (PAGE_HEIGHT - board_height) // 2

# ==============================
# Create image
# ==============================

img = Image.new("RGB", (PAGE_WIDTH, PAGE_HEIGHT), "white")
draw = ImageDraw.Draw(img)

# Draw chessboard
for y in range(NUM_SQUARES_Y):
    for x in range(NUM_SQUARES_X):
        if (x + y) % 2 == 0:
            x0 = offset_x + x * square_px
            y0 = offset_y + y * square_px
            x1 = x0 + square_px
            y1 = y0 + square_px

            draw.rectangle([x0, y0, x1, y1], fill="black")

# ==============================
# Save
# ==============================

output_file = f"calibration_chessboard_{SQUARE_SIZE_MM}mm_A4_300dpi.png"

img.save(output_file, dpi=(DPI, DPI))

print(f"Saved: {output_file}")
print(f"Square size: {square_px} pixels")
print(f"Board size : {board_width} x {board_height} pixels")

print("="*10)
# ==============================
# Crop chessboard only
# ==============================

crop_box = (
    offset_x,
    offset_y,
    offset_x + board_width,
    offset_y + board_height,
)

cropped = img.crop(crop_box)

cropped_file = f"calibration_chessboard_cropped_{SQUARE_SIZE_MM}mm_A4_300dpi.png"
cropped.save(cropped_file, dpi=(DPI, DPI))

# ==============================
# Print dimensions
# ==============================

width_cm = board_width / PIXELS_PER_MM / 10
height_cm = board_height / PIXELS_PER_MM / 10

print(f"Cropped image saved as: {cropped_file}")
print("Dimensions:")
print(f"  Pixels : {board_width} × {board_height}")
print(f"  cm     : {width_cm:.2f} × {height_cm:.2f}")
print(f"  m     : {width_cm/100:.2f} × {height_cm/100:.2f}")
print(f"  inches : {board_width/DPI:.2f} × {board_height/DPI:.2f}")