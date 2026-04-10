# EP07 - Final SensorHub Dashboard

ตัวอย่างสรุปสำหรับ `Sensor Hub (HMI)` บน `TESAIoT Dev Kit` ที่รันทุกอย่างบน `CM55` และแสดงผลด้วย `LVGL 9.2` ในโครง `Header + Tabs + Content + Footer`

## Outcome

- อ่านค่า sensor onboard ได้พร้อมกัน
- แสดงผลแบบเหมาะกับ sensor แต่ละชนิด
- สลับหน้าได้ด้วย top tabs
- มีระบบ `Compass Calibration` แบบ manual พร้อม progress overlay
- มี serial log จุดสำคัญสำหรับ debug/สอน

## สิ่งที่แสดงบนหน้าจอ

- `Home` : สรุปสถานะทุกโดเมน (Env/Motion/Compass/Audio)
- `Env` : DPS368 + SHT4x (pressure, temperature, humidity)
- `Motion` : BMI270 (motion scope + intensity ring)
- `Compass` : BMM350 (heading + XYZ axis + calibration popup)
- `Audio` : Digital PDM mic stereo (L/R UI level + balance)

## โครงสร้างโค้ดที่ใช้จริง

- `proj_cm55/main.c` : init board, display/touch, sensor bus, start presenter/logger
- `proj_cm55/app_ui/sensorhub/*` : main UI + tab navigation + calibration overlay
- `proj_cm55/app_sensor/dps368/*` : pressure/temperature reader
- `proj_cm55/app_sensor/sht4x/*` : humidity/temperature reader
- `proj_cm55/app_sensor/bmi270/*` : motion reader
- `proj_cm55/app_sensor/bmm350/*` : compass reader + calibration backend
- `proj_cm55/app_audio/pdm/*` : stereo mic capture + log/metrics
- `proj_cm55/app_ui/mic/mic_presenter.*` : shared latest-sample interface สำหรับ Audio tab

## Build และ Program

ที่โฟลเดอร์ `proj_cm55`

```bash
make getlibs
make build_proj TOOLCHAIN=GCC_ARM CONFIG=Debug
make program TOOLCHAIN=GCC_ARM CONFIG=Debug
```

## วิธีทดสอบเร็ว (Workshop)

1. เปิดบอร์ดและดู log init ของ sensor ทั้งหมด
2. สลับ tab `Home/Env/Motion/Compass/Audio`
3. ที่ `Compass` กด `Calibrate` แล้วหมุนบอร์ดตามคำแนะนำจน progress เต็ม
4. ที่ `Audio` พูดใกล้ไมค์และดูค่า L/R + balance เปลี่ยนแบบ realtime

## Serial Log หลักที่ควรเห็น

- `[EP07][HUB] INIT page=Home`
- `[EP07][DPS368] INIT_OK`
- `[EP07][SHT4X] INIT_OK`
- `[EP07][BMI270] INIT_OK`
- `[EP07][BMM350] INIT_OK`
- `[EP07][BMM350] AUTO_CAL_START` หรือ `[EP07][BMM350] MANUAL_CAL_START`
- `[EP07][MIC] INIT_OK ...`
- `[EP07][MIC] LOGGER_START ...`

## เอกสารเพิ่มเติม

- `docs/using_the_code_example.md`
- `docs/design_and_implementation.md`
- `docs/SYSTEM_OVERVIEW_AND_FLOW_TH.md`
- `docs/TROUBLESHOOTING_TH.md`
- `docs/REFERENCES_TH.md`
