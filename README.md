# EP03 - SHT4x Indicator

ตัวอย่าง SensorHub สำหรับอ่าน `SHT4x` (Humidity + Temperature) ผ่าน `I2C` บน `CM55` และแสดงผลแบบ indicator ด้วย `LVGL 9.2`

## Outcome

- อ่านค่า `humidity (%RH)` และ `temperature (C)` ได้จริง
- แสดงค่าแบบตัวเลข + bar indicator
- เปลี่ยนสี bar/zone ตามระดับค่าแบบ realtime
- แสดง comfort zone (`Dry / Comfort / Humid`)
- แสดง system status ที่ footer (`Sensor: ...`)

## โครงสร้างไฟล์ที่ใช้จริง

- `proj_cm55/main.c`
- `proj_cm55/app_sensor/sht4x/sht4x_config.h`
- `proj_cm55/app_sensor/sht4x/sht4x_driver.c`
- `proj_cm55/app_sensor/sht4x/sht4x_reader.c`
- `proj_cm55/app_ui/sht4x/sht4x_presenter.c`
- `proj_cm55/app_ui/sht4x/sht4x_view.c`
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
2. สังเกต humidity/temperature บนจอ
3. ดู comfort zone เปลี่ยนตามสภาพแวดล้อม

## Serial Log ที่ควรเห็น

- `[EP03][SHT4X] INIT_OK addr=...`
- `[EP03][SHT4X] SAMPLE hum=... %RH temp=... C`
- กรณีอ่านไม่สำเร็จ: `[EP03][SHT4X] READ_FAIL rslt=...`

## พารามิเตอร์ที่ปรับได้

ไฟล์ `proj_cm55/app_sensor/sht4x/sht4x_config.h`

- `SHT4X_SAMPLE_PERIOD_MS` sample period (sensor read)
- `SHT4X_SAMPLE_LOG_INTERVAL` log interval
- `SHT4X_BAR_USE_ANIM` bar animation enable/disable
- `SHT4X_I2C_ADDR_PRIMARY`, `SHT4X_I2C_ADDR_ALTERNATE`

## เอกสารเพิ่มเติม

- `docs/using_the_code_example.md`
- `docs/design_and_implementation.md`
- `docs/SYSTEM_OVERVIEW_AND_FLOW_TH.md`
- `docs/TROUBLESHOOTING_TH.md`
- `docs/REFERENCES_TH.md`