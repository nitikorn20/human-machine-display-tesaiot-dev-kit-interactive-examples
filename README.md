# EP01 - DPS368 Monitor

ตัวอย่าง SensorHub สำหรับอ่าน `DPS368` (Pressure + Temperature) ผ่าน `I2C` บน `CM55` และแสดงผลบนจอ 4.3 นิ้วด้วย `LVGL 9.2`

## Outcome

- อ่านค่า `Pressure (hPa)` และ `Temperature (C)` จาก DPS368 ได้จริง
- แสดงค่าบน HMI แบบ periodic update
- แสดงจำนวน sample และสถานะ sensor (`Sensor: ...`)
- มี serial log สำหรับ `INIT_OK`, `SAMPLE`, `READ_FAIL`

## โครงสร้างไฟล์ที่ใช้จริง

- `proj_cm55/main.c`
- `proj_cm55/app_sensor/dps368/dps368_config.h`
- `proj_cm55/app_sensor/dps368/dps368_driver.c`
- `proj_cm55/app_sensor/dps368/dps368_reader.c`
- `proj_cm55/app_ui/dps368/dps368_presenter.c`
- `proj_cm55/app_ui/dps368/dps368_view.c`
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
2. สังเกตค่า pressure/temperature บนจอ
3. ตรวจ serial log ว่ามี `SAMPLE` ต่อเนื่อง

## Serial Log ที่ควรเห็น

- `[EP01][DPS368] INIT_OK addr=...`
- `[EP01][DPS368] SAMPLE pressure=... hPa temp=... C`
- กรณีอ่านไม่สำเร็จ: `[EP01][DPS368] READ_FAIL rslt=...`

## พารามิเตอร์ที่ปรับได้

ไฟล์ `proj_cm55/app_sensor/dps368/dps368_config.h`

- `DPS368_SAMPLE_PERIOD_MS` sample period (sensor read)
- `DPS368_PRESSURE_RATE`, `DPS368_TEMPERATURE_RATE`
- `DPS368_PRESSURE_OVERSAMPLE`, `DPS368_TEMPERATURE_OVERSAMPLE`
- `DPS368_DATA_TIMEOUT_MS`, `DPS368_I2C_TIMEOUT_MS`

## เอกสารเพิ่มเติม

- `docs/using_the_code_example.md`
- `docs/design_and_implementation.md`
- `docs/SYSTEM_OVERVIEW_AND_FLOW_TH.md`
- `docs/TROUBLESHOOTING_TH.md`
- `docs/REFERENCES_TH.md`