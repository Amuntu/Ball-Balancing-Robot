#include "esp_camera.h"
#include "esp_http_server.h"
#include "esp_timer.h"
#include "img_converters.h"
#include "fb_gfx.h"
#include "esp32-hal-ledc.h"
#include "sdkconfig.h"
#include "camera_index.h"
#include "Arduino.h"
#include "soc/soc.h"           // disable brownout problems
#include "soc/rtc_cntl_reg.h"  // disable brownout problems
#include <WiFi.h>
#include "driver/mcpwm.h"

#define MCPWM_UNIT MCPWM_UNIT_0
#define PART_BOUNDARY "123456789000000000000987654321"

#define SERVO_0_PIN 13
#define SERVO_1_PIN 14
#define SERVO_2_PIN 15

#define PWDN_GPIO_NUM 32
#define RESET_GPIO_NUM -1
#define XCLK_GPIO_NUM 0
#define SIOD_GPIO_NUM 26
#define SIOC_GPIO_NUM 27

#define Y9_GPIO_NUM 35
#define Y8_GPIO_NUM 34
#define Y7_GPIO_NUM 39
#define Y6_GPIO_NUM 36
#define Y5_GPIO_NUM 21
#define Y4_GPIO_NUM 19
#define Y3_GPIO_NUM 18
#define Y2_GPIO_NUM 5
#define VSYNC_GPIO_NUM 25
#define HREF_GPIO_NUM 23
#define PCLK_GPIO_NUM 22

// 4 for flash led or 33 for normal led
#define LED_GPIO_NUM 4

#if defined(ARDUINO_ARCH_ESP32) && defined(CONFIG_ARDUHAL_ESP_LOG)
#include "esp32-hal-log.h"
#endif

typedef struct {
  httpd_req_t *req;
  size_t len;
} jpg_chunking_t;

const char *ssid = "BALL";
const char *password = "123456789";
// MG995 pulse limits (safe range)
const int SERVO_MIN_US = 500;   // minimum pulse width
const int SERVO_MAX_US = 2500;  // maximum pulse width
const int SERVO_FREQ = 50;      // 50 Hz for servo motors

static const char *_STREAM_CONTENT_TYPE = "multipart/x-mixed-replace;boundary=" PART_BOUNDARY;
static const char *_STREAM_BOUNDARY = "\r\n--" PART_BOUNDARY "\r\n";
static const char *_STREAM_PART = "Content-Type: image/jpeg\r\nContent-Length: %u\r\nX-Timestamp: %d.%06d\r\n\r\n";

httpd_handle_t stream_httpd = NULL;
httpd_handle_t servo_httpd = NULL;

int s1_angle = 0, s2_angle = 0, s3_angle = 0;

void initServos() {
  // 1. Map GPIO pins to MCPWM signals
  mcpwm_gpio_init(MCPWM_UNIT, MCPWM0A, SERVO_0_PIN);  // Timer 0, Operator A
  mcpwm_gpio_init(MCPWM_UNIT, MCPWM0B, SERVO_1_PIN);  // Timer 0, Operator B
  mcpwm_gpio_init(MCPWM_UNIT, MCPWM1A, SERVO_2_PIN);  // Timer 1, Operator A
  // 2. Configure MCPWM parameters
  mcpwm_config_t pwm_config;
  pwm_config.frequency = SERVO_FREQ;
  pwm_config.cmpr_a = 0;  // duty cycle A
  pwm_config.cmpr_b = 0;  // duty cycle B
  pwm_config.counter_mode = MCPWM_UP_COUNTER;
  pwm_config.duty_mode = MCPWM_DUTY_MODE_0;
  // 3. Initialize Timer 0 (controls Servo 0 and Servo 1)
  mcpwm_init(MCPWM_UNIT, MCPWM_TIMER_0, &pwm_config);
  // 4. Initialize Timer 1 (controls Servo 2)
  mcpwm_init(MCPWM_UNIT, MCPWM_TIMER_1, &pwm_config);
}
void writeServoPulse(mcpwm_timer_t timer, mcpwm_operator_t op, int pulse_us) {
  pulse_us = constrain(pulse_us, SERVO_MIN_US, SERVO_MAX_US);
  // Convert microseconds → duty cycle percentage (20ms period at 50Hz)
  float duty = (pulse_us / 20000.0f) * 100.0f;
  mcpwm_set_duty(MCPWM_UNIT, timer, op, duty);
  mcpwm_set_duty_type(MCPWM_UNIT, timer, op, MCPWM_DUTY_MODE_0);
}
void writeServoAngle(mcpwm_timer_t timer, mcpwm_operator_t op, int angle) {
  angle = constrain(angle, 0, 180);
  int pulse = map(angle, 0, 180, SERVO_MIN_US, SERVO_MAX_US);
  writeServoPulse(timer, op, pulse);
}
void writeAllServoAngles(int angle0, int angle1, int angle2) {
  writeServoAngle(MCPWM_TIMER_0, MCPWM_OPR_A, angle0);  // Servo 0 (Pin 13)
  writeServoAngle(MCPWM_TIMER_0, MCPWM_OPR_B, angle1);  // Servo 1 (Pin 14)
  writeServoAngle(MCPWM_TIMER_1, MCPWM_OPR_A, angle2);  // Servo 2 (Pin 15)
}


static esp_err_t stream_handler(httpd_req_t *req) {
  camera_fb_t *fb = NULL;
  struct timeval _timestamp;
  esp_err_t res = ESP_OK;
  size_t _jpg_buf_len = 0;
  uint8_t *_jpg_buf = NULL;
  char *part_buf[128];

  static int64_t last_frame = 0;
  if (!last_frame) last_frame = esp_timer_get_time();

  res = httpd_resp_set_type(req, _STREAM_CONTENT_TYPE);
  if (res != ESP_OK) return res;

  httpd_resp_set_hdr(req, "Access-Control-Allow-Origin", "*");
  httpd_resp_set_hdr(req, "X-Framerate", "60");

  while (true) {
    fb = esp_camera_fb_get();
    if (!fb) {
      log_e("Camera capture failed");
      res = ESP_FAIL;
    } else {
      _timestamp.tv_sec = fb->timestamp.tv_sec;
      _timestamp.tv_usec = fb->timestamp.tv_usec;
      if (fb->format != PIXFORMAT_JPEG) {
        bool jpeg_converted = frame2jpg(fb, 80, &_jpg_buf, &_jpg_buf_len);
        esp_camera_fb_return(fb);
        fb = NULL;
        if (!jpeg_converted) {
          log_e("JPEG compression failed");
          res = ESP_FAIL;
        }
      } else {
        _jpg_buf_len = fb->len;
        _jpg_buf = fb->buf;
      }
    }
    if (res == ESP_OK)
      res = httpd_resp_send_chunk(req, _STREAM_BOUNDARY, strlen(_STREAM_BOUNDARY));
    if (res == ESP_OK) {
      size_t hlen = snprintf((char *)part_buf, 128, _STREAM_PART, _jpg_buf_len, _timestamp.tv_sec, _timestamp.tv_usec);
      res = httpd_resp_send_chunk(req, (const char *)part_buf, hlen);
    }
    if (res == ESP_OK)
      res = httpd_resp_send_chunk(req, (const char *)_jpg_buf, _jpg_buf_len);
    if (fb) {
      esp_camera_fb_return(fb);
      fb = NULL;
      _jpg_buf = NULL;
    } else if (_jpg_buf) {
      free(_jpg_buf);
      _jpg_buf = NULL;
    }
    if (res != ESP_OK) {
      log_e("Send frame failed");
      break;
    }
    int64_t fr_end = esp_timer_get_time();

    int64_t frame_time = fr_end - last_frame;
    last_frame = fr_end;

    frame_time /= 1000;

    log_i(
      "MJPG: %uB %ums (%.1ffps), AVG: %ums (%.1ffps)", (uint32_t)(_jpg_buf_len), (uint32_t)frame_time, 1000.0 / (uint32_t)frame_time, avg_frame_time,
      1000.0 / avg_frame_time);
  }
  return res;
}
static esp_err_t parse_get(httpd_req_t *req, char **obuf) {
  char *buf = NULL;
  size_t buf_len = 0;

  buf_len = httpd_req_get_url_query_len(req) + 1;
  if (buf_len > 1) {
    buf = (char *)malloc(buf_len);
    if (!buf) {
      httpd_resp_send_500(req);
      return ESP_FAIL;
    }
    if (httpd_req_get_url_query_str(req, buf, buf_len) == ESP_OK) {
      *obuf = buf;
      return ESP_OK;
    }
    free(buf);
  }
  httpd_resp_send_404(req);
  return ESP_FAIL;
}

static esp_err_t servo_handler(httpd_req_t *req) {
  char *buf = NULL;
  char s1_val[32] = {0};
  char s2_val[32] = {0};
  char s3_val[32] = {0};

  if (parse_get(req, &buf) != ESP_OK) {
    return ESP_FAIL;
  }

  // Try to get all three values
  httpd_query_key_value(buf, "s1", s1_val, sizeof(s1_val));
  httpd_query_key_value(buf, "s2", s2_val, sizeof(s2_val));
  httpd_query_key_value(buf, "s3", s3_val, sizeof(s3_val));
  
  free(buf);

  // Update only if value exists
  if (strlen(s1_val) > 0) s1_angle = atoi(s1_val);
  if (strlen(s2_val) > 0) s2_angle = atoi(s2_val);
  if (strlen(s3_val) > 0) s3_angle = atoi(s3_val);
  Serial.print(s1_angle);
  Serial.print('\t');
  Serial.print(s2_angle);
  Serial.print('\t');
  Serial.println(s3_angle);
  
  writeAllServoAngles(s1_angle, s2_angle, s3_angle);
  
  httpd_resp_set_hdr(req, "Access-Control-Allow-Origin", "*");
  return httpd_resp_send(req, NULL, 0);
}

void startCameraServer() {
  httpd_config_t config = HTTPD_DEFAULT_CONFIG();
  config.max_uri_handlers = 16;
  httpd_uri_t stream_uri = {
    .uri = "/stream",
    .method = HTTP_GET,
    .handler = stream_handler,
    .user_ctx = NULL
  };
  httpd_uri_t servo_uri = {
    .uri = "/servo",
    .method = HTTP_GET,
    .handler = servo_handler,
    .user_ctx = NULL
  };

  log_i("Starting stream server on port: '%d'", config.server_port);
  if (httpd_start(&stream_httpd, &config) == ESP_OK) {
    httpd_register_uri_handler(stream_httpd, &stream_uri);
  }
  config.server_port += 1;
  config.ctrl_port += 1;
  log_i("Starting stream server on port: '%d'", config.server_port);
  if (httpd_start(&servo_httpd, &config) == ESP_OK) {
    httpd_register_uri_handler(servo_httpd, &servo_uri);
  }
}

void setup() {
  Serial.begin(115200);
  Serial.setDebugOutput(true);
  Serial.println();

  initServos();
  delay(500);
  
  camera_config_t config;
  config.ledc_channel = LEDC_CHANNEL_0;
  config.ledc_timer = LEDC_TIMER_0;
  config.pin_d0 = Y2_GPIO_NUM;
  config.pin_d1 = Y3_GPIO_NUM;
  config.pin_d2 = Y4_GPIO_NUM;
  config.pin_d3 = Y5_GPIO_NUM;
  config.pin_d4 = Y6_GPIO_NUM;
  config.pin_d5 = Y7_GPIO_NUM;
  config.pin_d6 = Y8_GPIO_NUM;
  config.pin_d7 = Y9_GPIO_NUM;
  config.pin_xclk = XCLK_GPIO_NUM;
  config.pin_pclk = PCLK_GPIO_NUM;
  config.pin_vsync = VSYNC_GPIO_NUM;
  config.pin_href = HREF_GPIO_NUM;
  config.pin_sccb_sda = SIOD_GPIO_NUM;
  config.pin_sccb_scl = SIOC_GPIO_NUM;
  config.pin_pwdn = PWDN_GPIO_NUM;
  config.pin_reset = RESET_GPIO_NUM;
  config.xclk_freq_hz = 20000000;
  config.frame_size = FRAMESIZE_QVGA;
  config.pixel_format = PIXFORMAT_JPEG;  // for streaming
  config.grab_mode = CAMERA_GRAB_WHEN_EMPTY;
  config.fb_location = CAMERA_FB_IN_PSRAM;
  config.jpeg_quality = 12;
  config.fb_count = 2;

  if (config.pixel_format == PIXFORMAT_JPEG) {
    if (psramFound()) {
      config.jpeg_quality = 10;
      config.fb_count = 2;
      config.grab_mode = CAMERA_GRAB_LATEST;
    } else {
      // Limit the frame size when PSRAM is not available
      config.frame_size = FRAMESIZE_SVGA;
      config.fb_location = CAMERA_FB_IN_DRAM;
    }
  } else {
    // Best option for face detection/recognition
    config.frame_size = FRAMESIZE_240X240;
#if CONFIG_IDF_TARGET_ESP32S3
    config.fb_count = 2;
#endif
  }

  // camera init
  esp_err_t err = esp_camera_init(&config);
  if (err != ESP_OK) {
    Serial.printf("Camera init failed with error 0x%x", err);
    return;
  }

  WiFi.begin(ssid, password);
  WiFi.setSleep(false);

  Serial.print("WiFi connecting");
  while (WiFi.status() != WL_CONNECTED) {
    delay(500);
    Serial.print(".");
  }
  Serial.println("");
  Serial.println("WiFi connected");

  startCameraServer();

  Serial.print("Camera Ready! Use 'http://");
  Serial.print(WiFi.localIP());
  Serial.println("' to connect");
  writeAllServoAngles(90, 90, 90);
}

void loop() {
  delay(10000);
}
