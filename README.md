# EP02 - BMI270 Motion Visual

ตัวอย่าง SensorHub สำหรับอ่าน `BMI270` (Accelerometer + Gyroscope) ผ่าน `I2C` บน `CM55` และแสดงผลแบบ motion dashboard ด้วย `LVGL 9.2`

## Outcome

- อ่านค่า `acc (g)` และ `gyro (dps)` ได้จริง
- แสดงค่า XYZ, magnitude, bar และ trend chart
- แสดง motion alert ด้วย hysteresis (`ON/OFF threshold`)
- ลดอาการ flicker ด้วย control ของ update rate และ animation flags

## โครงสร้างไฟล์ที่ใช้จริง

- `proj_cm55/main.c`
- `proj_cm55/app_sensor/bmi270/bmi270_config.h`
- `proj_cm55/app_sensor/bmi270/bmi270_driver.c`
- `proj_cm55/app_sensor/bmi270/bmi270_reader.c`
- `proj_cm55/app_ui/bmi270/bmi270_presenter.c`
- `proj_cm55/app_ui/bmi270/bmi270_view.c`
- `proj_cm55/Makefile`

## Build และ Run

ที่โฟลเดอร์ `proj_cm55`

```bash
make getlibs
make build_proj TOOLCHAIN=GCC_ARM CONFIG=Debug
make program TOOLCHAIN=GCC_ARM CONFIG=Debug
```

## วิธีใช้งาน

1. บูตระบบและรอ `Sensor: ready`
2. ขยับ/หมุนบอร์ดเพื่อให้ค่า acc/gyro เปลี่ยน
3. ดูการเปลี่ยนของ bar, trend และ alert state

## Serial Log ที่ควรเห็น

- `[EP02][BMI270] INIT_OK addr=...`
- `[EP02][BMI270] SAMPLE acc=(...) gyro=(...)`
- `[EP02][BMI270] ALERT ON/OFF ...`
- กรณีอ่านไม่สำเร็จ: `[EP02][BMI270] READ_FAIL rslt=...`

## พารามิเตอร์ที่ปรับได้

ไฟล์ `proj_cm55/app_sensor/bmi270/bmi270_config.h`

- `BMI270_SAMPLE_PERIOD_MS` sample period (sensor read)
- `BMI270_SAMPLE_LOG_INTERVAL` log interval
- `BMI270_UI_UPDATE_DIV` UI redraw divisor
- `BMI270_BAR_USE_ANIM` bar animation enable/disable
- `BMI270_ALERT_FADE_ENABLE` alert fade enable/disable
- `BMI270_ALERT_ACC_ON_G`, `BMI270_ALERT_ACC_OFF_G`
- `BMI270_ALERT_GYR_ON_DPS`, `BMI270_ALERT_GYR_OFF_DPS`

## เอกสารเพิ่มเติม

- `docs/using_the_code_example.md`
- `docs/design_and_implementation.md`
- `docs/SYSTEM_OVERVIEW_AND_FLOW_TH.md`
- `docs/TROUBLESHOOTING_TH.md`
- `docs/REFERENCES_TH.md`