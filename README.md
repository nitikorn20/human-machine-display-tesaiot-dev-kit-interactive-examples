# EP04 - BMM350 Compass (I3C)

ตัวอย่าง SensorHub สำหรับอ่าน `BMM350` ผ่าน `I3C` (CM55) และแสดงผลบนจอ 4.3 นิ้วด้วย `LVGL 9.2`

## Outcome

- อ่านค่า BMM350 ผ่าน I3C ได้จริง
- แสดงเข็มทิศ `0-359 deg` + ทิศ `N/NE/E/SE/S/SW/W/NW`
- แสดงค่าแกนแม่เหล็ก `X/Y/Z` ทั้งตัวเลขและ bar
- แสดงค่า `Field strength` และอุณหภูมิ
- มีปุ่ม `Calibrate` สำหรับเริ่ม calibration ตามต้องการ
- มี calibration overlay พร้อมคำแนะนำและ progress 2 ส่วน
  - `Sample Progress`
  - `Coverage Progress`

## โครงสร้างไฟล์ที่ใช้จริง

- `proj_cm55/main.c`
- `proj_cm55/app_sensor/bmm350/bmm350_driver.c`
- `proj_cm55/app_sensor/bmm350/bmm350_reader.c`
- `proj_cm55/app_ui/bmm350/bmm350_presenter.c`
- `proj_cm55/app_ui/bmm350/bmm350_view.c`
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
2. กดปุ่ม `Calibrate`
3. หมุนบอร์ดช้าๆ หลายทิศทาง (figure-8 / full circle)
4. รอให้ progress ทั้ง 2 ส่วนครบและเห็น `Cal: done`
5. ทดสอบหมุนบอร์ด 360 องศาเพื่อดูเข็มทิศ

## Serial Log ที่ควรเห็น

- `[EP04][BMM350] SAMPLE x=... y=... z=... heading=...`
- `[EP04][BMM350] CAL_START manual`
- `[EP04][BMM350] CAL_DONE`
- กรณีอ่านไม่สำเร็จ: `[EP04][BMM350] READ_FAIL rslt=...`

## พารามิเตอร์ที่ปรับได้

ไฟล์ `proj_cm55/app_sensor/bmm350/bmm350_config.h`

- `BMM350_SAMPLE_PERIOD_MS` sample period (sensor read)
- `BMM350_SAMPLE_LOG_INTERVAL` log interval
- `BMM350_AXIS_BAR_MAX_UT` bar range X/Y/Z
- `BMM350_CALIBRATION_SAMPLES` จำนวน sample ขั้นต่ำสำหรับจบ calibration
- `BMM350_CALIBRATION_MIN_SPAN_UT` ช่วงการหมุนขั้นต่ำของแกน XY
- `BMM350_HEADING_SWAP_XY`, `BMM350_HEADING_X_SIGN`, `BMM350_HEADING_Y_SIGN`, `BMM350_HEADING_OFFSET_DEG` สำหรับ tune heading orientation

## เอกสารเพิ่มเติม

- `docs/using_the_code_example.md`
- `docs/design_and_implementation.md`
- `docs/SYSTEM_OVERVIEW_AND_FLOW_TH.md`
- `docs/TROUBLESHOOTING_TH.md`
- `docs/REFERENCES_TH.md`