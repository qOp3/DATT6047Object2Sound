/*
 * ESP32 MPU-6050 / MPU-6050C diagnostic
 * -------------------------------------
 * Wiring (ESP32 DevKit):
 *   MPU VCC -> 3V3        MPU GND -> GND
 *   MPU SCL -> GPIO22     MPU SDA -> GPIO21
 *   AD0: leave open or GND (0x68), 3V3 = 0x69. XDA/XCL/INT: not connected.
 *
 * Open Serial Monitor at 115200 baud. Press the ESP32 EN/RST button to rerun.
 * Keep the sensor flat and still during steps 3 and 4.
 * After the tests it streams live data; type 'p' + Enter to switch to
 * Serial Plotter format, 'r' to rerun all tests.
 *
 * Uses only Wire, no extra libraries.
 */
#include <Wire.h>
#include <math.h>

struct Raw { int16_t ax, ay, az, t, gx, gy, gz; };

#define PIN_SDA 21
#define PIN_SCL 22
#define I2C_HZ  100000   // 100 kHz is the most forgiving for jumper wires

// MPU-6050 registers
#define REG_SELF_TEST_X 0x0D
#define REG_SMPLRT_DIV  0x19
#define REG_CONFIG      0x1A
#define REG_GYRO_CONFIG 0x1B
#define REG_ACCEL_CONFIG 0x1C
#define REG_ACCEL_XOUT_H 0x3B
#define REG_PWR_MGMT_1  0x6B
#define REG_WHO_AM_I    0x75

uint8_t addr = 0;
int passCount = 0, warnCount = 0, failCount = 0;
uint32_t i2cErrors = 0;
bool plotter = false;

// ---------- result helpers ----------
void resPass(const char *msg) { passCount++; Serial.printf("  [PASS] %s\n", msg); }
void resWarn(const char *msg) { warnCount++; Serial.printf("  [WARN] %s\n", msg); }
void resFail(const char *msg) { failCount++; Serial.printf("  [FAIL] %s\n", msg); }

// ---------- low-level I2C ----------
bool writeReg(uint8_t reg, uint8_t val) {
  Wire.beginTransmission(addr);
  Wire.write(reg);
  Wire.write(val);
  if (Wire.endTransmission() != 0) { i2cErrors++; return false; }
  return true;
}

bool readRegs(uint8_t reg, uint8_t *buf, uint8_t len) {
  Wire.beginTransmission(addr);
  Wire.write(reg);
  if (Wire.endTransmission(false) != 0) { i2cErrors++; return false; }
  if (Wire.requestFrom((int)addr, (int)len) != len) { i2cErrors++; return false; }
  for (uint8_t i = 0; i < len; i++) buf[i] = Wire.read();
  return true;
}

int readReg(uint8_t reg) {
  uint8_t v;
  return readRegs(reg, &v, 1) ? v : -1;
}

bool readRaw(Raw &r) {
  uint8_t b[14];
  if (!readRegs(REG_ACCEL_XOUT_H, b, 14)) return false;
  r.ax = (int16_t)(b[0] << 8 | b[1]);
  r.ay = (int16_t)(b[2] << 8 | b[3]);
  r.az = (int16_t)(b[4] << 8 | b[5]);
  r.t  = (int16_t)(b[6] << 8 | b[7]);
  r.gx = (int16_t)(b[8] << 8 | b[9]);
  r.gy = (int16_t)(b[10] << 8 | b[11]);
  r.gz = (int16_t)(b[12] << 8 | b[13]);
  return true;
}

// ---------- step 1: bus scan ----------
bool stepScan() {
  Serial.println("\n[1] I2C bus scan (SDA=21, SCL=22)");
  int found = 0;
  for (uint8_t a = 1; a < 127; a++) {
    Wire.beginTransmission(a);
    if (Wire.endTransmission() == 0) {
      Serial.printf("  device at 0x%02X\n", a);
      found++;
      if ((a == 0x68 || a == 0x69) && !addr) addr = a;
    }
  }
  if (found == 0) {
    resFail("no I2C device at all -> check VCC/GND, SDA/SCL not swapped, solder joints, cable");
    return false;
  }
  if (!addr) {
    resFail("devices found, but none at 0x68/0x69 -> not an MPU-6050 or AD0 floating oddly");
    return false;
  }
  char m[64]; snprintf(m, sizeof m, "MPU responds at 0x%02X", addr); resPass(m);
  return true;
}

// ---------- step 2: identity + wake ----------
bool stepIdentity() {
  Serial.println("\n[2] WHO_AM_I and wake-up");
  int who = readReg(REG_WHO_AM_I);
  if (who < 0) { resFail("cannot read WHO_AM_I"); return false; }
  Serial.printf("  WHO_AM_I = 0x%02X (%d)\n", who, who);
  if (who == 0x68)      resPass("genuine MPU-6050 ID (0x68)");
  else if (who == 0x70) resWarn("ID 0x70 = MPU-6500 (registers compatible, self-test differs)");
  else if (who == 0x71 || who == 0x73) resWarn("ID looks like MPU-9250/9255 (compatible accel/gyro)");
  else if (who == 0x98 || who == 0x72 || who == 0x19) resWarn("clone/compatible chip ID (6050C / 6886 etc.) - usually works");
  else if (who == 0x00 || who == 0xFF) { resFail("ID 0x00/0xFF -> chip not answering properly"); return false; }
  else resWarn("unknown ID - may be a clone, continuing");

  if (!writeReg(REG_PWR_MGMT_1, 0x80)) { resFail("reset write failed"); return false; } // device reset
  delay(100);
  if (!writeReg(REG_PWR_MGMT_1, 0x01)) { resFail("wake write failed"); return false; } // PLL with X gyro
  delay(50);
  int pm = readReg(REG_PWR_MGMT_1);
  if (pm < 0 || (pm & 0x40)) { resFail("chip still in SLEEP after wake"); return false; }
  writeReg(REG_SMPLRT_DIV, 0x07);   // 1 kHz / 8 = 125 Hz
  writeReg(REG_CONFIG, 0x03);       // DLPF ~44 Hz
  writeReg(REG_GYRO_CONFIG, 0x00);  // +/-250 dps
  writeReg(REG_ACCEL_CONFIG, 0x00); // +/-2 g
  delay(50);
  // register write/read-back check
  int g = readReg(REG_CONFIG);
  if (g != 0x03) { char m[64]; snprintf(m, sizeof m, "CONFIG read-back 0x%02X != 0x03", g); resFail(m); return false; }
  resPass("awake, configured, register read-back OK");
  return true;
}

// ---------- step 3: static sanity (sensor flat and still) ----------
void stepStatic() {
  Serial.println("\n[3] Static check - keep the sensor FLAT and STILL (2 s)");
  delay(500);
  const int N = 200;
  double sa[3] = {0}, sa2[3] = {0}, sg[3] = {0}, sg2[3] = {0}, st = 0;
  int ok = 0, same = 0;
  Raw prev = {0}, r;
  for (int i = 0; i < N; i++) {
    if (readRaw(r)) {
      double a[3] = {r.ax / 16384.0, r.ay / 16384.0, r.az / 16384.0};
      double gd[3] = {r.gx / 131.0, r.gy / 131.0, r.gz / 131.0};
      for (int k = 0; k < 3; k++) { sa[k] += a[k]; sa2[k] += a[k] * a[k]; sg[k] += gd[k]; sg2[k] += gd[k] * gd[k]; }
      st += r.t / 340.0 + 36.53;
      if (ok > 0 && memcmp(&r, &prev, sizeof r) == 0) same++;
      prev = r; ok++;
    }
    delay(8);
  }
  if (ok < N * 0.95) { char m[64]; snprintf(m, sizeof m, "only %d/%d reads succeeded -> unstable wiring", ok, N); resFail(m); if (ok < 10) return; }
  else resPass("200 reads, no I2C errors");

  double ma[3], na[3], mg[3], ng[3];
  for (int k = 0; k < 3; k++) {
    ma[k] = sa[k] / ok; na[k] = sqrt(fmax(0, sa2[k] / ok - ma[k] * ma[k]));
    mg[k] = sg[k] / ok; ng[k] = sqrt(fmax(0, sg2[k] / ok - mg[k] * mg[k]));
  }
  double mag = sqrt(ma[0] * ma[0] + ma[1] * ma[1] + ma[2] * ma[2]);
  double temp = st / ok;
  Serial.printf("  accel mean  x=%+.3f y=%+.3f z=%+.3f g   |a|=%.3f g\n", ma[0], ma[1], ma[2], mag);
  Serial.printf("  accel noise x=%.4f y=%.4f z=%.4f g\n", na[0], na[1], na[2]);
  Serial.printf("  gyro bias   x=%+.2f y=%+.2f z=%+.2f dps\n", mg[0], mg[1], mg[2]);
  Serial.printf("  gyro noise  x=%.3f y=%.3f z=%.3f dps\n", ng[0], ng[1], ng[2]);
  Serial.printf("  temperature %.1f C\n", temp);

  char m[96];
  if (same > ok / 2) resFail("data frozen (identical samples) -> chip not sampling");
  if (mag < 0.85 || mag > 1.15) { snprintf(m, sizeof m, "|a| = %.3f g, expected ~1.0 g -> accelerometer faulty or moving", mag); resFail(m); }
  else resPass("gravity magnitude ~1 g");
  if (fabs(ma[2]) < 0.8) resWarn("Z is not ~1 g -> sensor not flat? (OK if mounted on its side)");
  bool deadAxis = false;
  for (int k = 0; k < 3; k++) if (na[k] < 0.00005) deadAxis = true;
  if (deadAxis) resFail("an accel axis has zero noise -> stuck axis");
  else if (na[0] > 0.02 || na[1] > 0.02 || na[2] > 0.02) resWarn("accel noisy (>0.02 g) -> vibration or bad power");
  else resPass("accel noise normal");
  if (fabs(mg[0]) > 20 || fabs(mg[1]) > 20 || fabs(mg[2]) > 20) resWarn("gyro bias >20 dps (high, but clones often are; can be calibrated out)");
  else resPass("gyro bias normal");
  if (ng[0] < 0.001 || ng[1] < 0.001 || ng[2] < 0.001) resFail("a gyro axis has zero noise -> stuck axis");
  else if (ng[0] > 1.0 || ng[1] > 1.0 || ng[2] > 1.0) resWarn("gyro noisy (>1 dps)");
  else resPass("gyro noise normal");
  if (temp < -20 || temp > 70) resWarn("temperature reading implausible");
  else resPass("temperature plausible");
}

// ---------- step 4: factory self-test (MPU-6050 register map rev 4.2) ----------
void avgRaw(int n, double out[6]) {
  for (int k = 0; k < 6; k++) out[k] = 0;
  int ok = 0; Raw r;
  for (int i = 0; i < n; i++) {
    if (readRaw(r)) { out[0] += r.ax; out[1] += r.ay; out[2] += r.az; out[3] += r.gx; out[4] += r.gy; out[5] += r.gz; ok++; }
    delay(8);
  }
  for (int k = 0; k < 6; k++) out[k] /= (ok ? ok : 1);
}

void stepSelfTest() {
  Serial.println("\n[4] Factory self-test - keep STILL");
  // self-test is specified at accel +/-8 g and gyro +/-250 dps
  writeReg(REG_ACCEL_CONFIG, 0x10);
  writeReg(REG_GYRO_CONFIG, 0x00);
  delay(250);
  double off[6], on[6];
  avgRaw(50, off);
  writeReg(REG_ACCEL_CONFIG, 0xF0); // XA/YA/ZA_ST + 8 g
  writeReg(REG_GYRO_CONFIG, 0xE0);  // XG/YG/ZG_ST + 250 dps
  delay(250);
  avgRaw(50, on);
  writeReg(REG_ACCEL_CONFIG, 0x00); // back to +/-2 g
  writeReg(REG_GYRO_CONFIG, 0x00);
  delay(100);

  uint8_t t[4];
  if (!readRegs(REG_SELF_TEST_X, t, 4)) { resFail("cannot read self-test registers"); return; }
  int aT[3] = { ((t[0] >> 3) & 0x1C) | ((t[3] >> 4) & 0x03),
                ((t[1] >> 3) & 0x1C) | ((t[3] >> 2) & 0x03),
                ((t[2] >> 3) & 0x1C) | (t[3] & 0x03) };
  int gT[3] = { t[0] & 0x1F, t[1] & 0x1F, t[2] & 0x1F };

  if (aT[0] == 0 && aT[1] == 0 && aT[2] == 0 && gT[0] == 0 && gT[1] == 0 && gT[2] == 0) {
    resWarn("no factory trim stored (common on clones / 6050C) - self-test skipped");
    return;
  }
  const char *ax[3] = {"X", "Y", "Z"};
  bool allOk = true;
  for (int k = 0; k < 3; k++) {
    double ftA = aT[k] ? 4096.0 * 0.34 * pow(0.92 / 0.34, (aT[k] - 1.0) / 30.0) : 0;
    double ftG = gT[k] ? 25.0 * 131.0 * pow(1.046, gT[k] - 1.0) : 0;
    if (k == 1) ftG = -ftG;
    double strA = on[k] - off[k], strG = on[3 + k] - off[3 + k];
    double dA = ftA ? (strA - ftA) / ftA * 100.0 : NAN;
    double dG = ftG ? (strG - ftG) / ftG * 100.0 : NAN;
    Serial.printf("  accel %s: response %+7.0f  trim %7.0f  -> %+6.1f %%\n", ax[k], strA, ftA, dA);
    Serial.printf("  gyro  %s: response %+7.0f  trim %7.0f  -> %+6.1f %%\n", ax[k], strG, ftG, dG);
    if (!(fabs(dA) <= 14.0) || !(fabs(dG) <= 14.0)) allOk = false;
  }
  if (allOk) resPass("all axes within +/-14 % of factory trim");
  else resWarn("self-test outside +/-14 % (a real MPU-6050 should pass; clones often don't - trust step 3/5 more)");
}

// ---------- step 5: live ----------
void printHelp() {
  Serial.println("\n[5] Live data. Tilt the sensor: pitch/roll should follow, |a| stays ~1 g.");
  Serial.println("    'p' = toggle Serial Plotter format, 'r' = rerun tests");
}

void runTests() {
  passCount = warnCount = failCount = 0; i2cErrors = 0; addr = 0;
  Serial.println("\n================ MPU-6050 diagnostic ================");
  if (stepScan() && stepIdentity()) {
    stepStatic();
    stepSelfTest();
  }
  Serial.println("\n---------------- summary ----------------");
  Serial.printf("  PASS %d   WARN %d   FAIL %d   I2C errors %lu\n", passCount, warnCount, failCount, (unsigned long)i2cErrors);
  if (!addr)              Serial.println("  RESULT: sensor not found on the bus -> wiring/power/module problem");
  else if (failCount)     Serial.println("  RESULT: sensor answers but has a FAULT -> likely damaged, try another module");
  else if (warnCount)     Serial.println("  RESULT: sensor works (with warnings) -> fine for tilt control");
  else                    Serial.println("  RESULT: sensor is healthy");
  if (addr) printHelp();
}

void setup() {
  Serial.begin(115200);
  delay(1500);
  Wire.begin(PIN_SDA, PIN_SCL, I2C_HZ);
  Wire.setTimeOut(50);
  runTests();
}

void loop() {
  if (Serial.available()) {
    char c = Serial.read();
    if (c == 'p') plotter = !plotter;
    if (c == 'r') { runTests(); return; }
  }
  if (!addr) { delay(200); return; }
  static uint32_t last = 0;
  if (millis() - last < 100) return;
  last = millis();
  Raw r;
  if (!readRaw(r)) { Serial.println("read error"); return; }
  float ax = r.ax / 16384.f, ay = r.ay / 16384.f, az = r.az / 16384.f;
  float pitch = atan2f(ax, sqrtf(ay * ay + az * az)) * 57.2958f;
  float roll = atan2f(ay, az) * 57.2958f;
  float mag = sqrtf(ax * ax + ay * ay + az * az);
  float gz = r.gz / 131.f;
  if (plotter)
    Serial.printf("pitch:%.1f,roll:%.1f,gyroZ:%.1f,mag_x100:%.1f\n", pitch, roll, gz, mag * 100.f);
  else
    Serial.printf("ax=%+.2f ay=%+.2f az=%+.2f |a|=%.2f  pitch=%+6.1f roll=%+6.1f  gz=%+7.1f dps  T=%.1fC\n",
                  ax, ay, az, mag, pitch, roll, gz, r.t / 340.f + 36.53f);
}
