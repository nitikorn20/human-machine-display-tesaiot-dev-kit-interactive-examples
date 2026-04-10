# BMI270 Motion Radar View

Workshop นี้สาธิตการอ่าน `BMI270` (Accelerometer + Gyroscope) แล้วแปลงเป็นภาพแบบ Motion Scope + Motion Intensity Rings ด้วย `LVGL 9.2` บน `CM55`

## วัตถุประสงค์

- อ่านค่า `acc/gyro` จาก BMI270 ได้จริงบนบอร์ด
- ใช้ baseline ตอนเริ่มต้นเพื่อลดผลกระทบจาก noise ตอนบอร์ดนิ่ง
- คำนวณ `motion angle` (อ้างอิงแกนบอร์ด X/Y) เพื่อแสดงทิศการเคลื่อนไหว
- แสดงความแรงการเคลื่อนไหวด้วย Dual Rings (`A%` และ `G%`)
- มีสถานะและ log สำคัญสำหรับ debug (`INIT_OK`, `BASELINE_READY`, `SAMPLE`, `READ_FAIL`)

## สิ่งที่ผู้เรียนจะได้

- เข้าใจ flow `Sensor -> Reader -> Presenter -> View`
- เห็นตัวอย่างการแยก logic กับ UI อย่างเป็นระเบียบ
- รู้จุดปรับความลื่นของ UI และความถี่ log

## โครงสร้างไฟล์ที่ใช้จริง

- `proj_cm55/main.c`
- `proj_cm55/app_sensor/bmi270/bmi270_config.h`
- `proj_cm55/app_sensor/bmi270/bmi270_driver.c`
- `proj_cm55/app_sensor/bmi270/bmi270_reader.c`
- `proj_cm55/app_ui/radar/radar_presenter.c`
- `proj_cm55/app_ui/radar/radar_view.c`
- `proj_cm55/Makefile`

## Build และ Program

ที่โฟลเดอร์ `proj_cm55`

```bash
make getlibs
make build_proj TOOLCHAIN=GCC_ARM CONFIG=Debug
make program TOOLCHAIN=GCC_ARM CONFIG=Debug
```

## จุดสังเกตผลลัพธ์บนจอ

- มี `Motion Scope` ทางซ้าย และ `Motion Intensity Rings` ทางขวา
- ตอน `STILL` จะซ่อนเข็ม motion และขึ้น `Motion Angle: -- (still)`
- ตอนขยับบอร์ด เข็มจะปรากฏและหมุนตามทิศการเคลื่อนไหว
- ค่า `Delta Acc XY` และ `|Delta Gyro Z|` อัปเดตตามการเคลื่อนไหวจริง
- สถานะล่างสุดเป็น `Sensor: ready` เมื่อระบบพร้อม

## Serial Log ที่ควรเห็น

- `[EP05][BMI270] INIT_OK addr=...`
- `[EP05][RADAR] BASELINE_READY acc=(...) gyr_z=...`
- `[EP05][RADAR] SAMPLE angle=... dacc_xy=... dgyr_z=...`
- กรณีอ่านไม่สำเร็จ: `[EP05][RADAR] READ_FAIL rslt=...`

## จุดที่ปรับบ่อย

ไฟล์ `proj_cm55/app_sensor/bmi270/bmi270_config.h`

- `BMI270_SAMPLE_PERIOD_MS`: คาบเวลาอ่านเซนเซอร์
- `BMI270_UI_UPDATE_DIV`: ความถี่การอัปเดต UI
- `BMI270_SAMPLE_LOG_INTERVAL`: ความถี่การพิมพ์ log

## เอกสารประกอบ

- `docs/using_the_code_example.md`
- `docs/design_and_implementation.md`
- `docs/SYSTEM_OVERVIEW_AND_FLOW_TH.md`
- `docs/TROUBLESHOOTING_TH.md`
- `docs/REFERENCES_TH.md`