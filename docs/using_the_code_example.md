# วิธีใช้งานตัวอย่าง (EP07 - Final SensorHub)

## 1) Build

ที่ `proj_cm55`

```bash
make getlibs
make build_proj TOOLCHAIN=GCC_ARM CONFIG=Debug
```

## 2) Program

```bash
make program TOOLCHAIN=GCC_ARM CONFIG=Debug
```

## 3) ตรวจผลบนจอ (ตามลำดับแนะนำ)

1. `Home` : เช็กว่ามีข้อมูลสรุปทุกส่วน
2. `Env` : ค่า Pressure/Temp/Humidity เปลี่ยนตามสภาพแวดล้อม
3. `Motion` : หมุน/ขยับบอร์ดเพื่อดู scope + intensity ring
4. `Compass` : ดู heading + direction และกด `Calibrate` ทดสอบ popup
5. `Audio` : พูดใกล้ไมค์และดู L/R level + balance

## 4) วิธีใช้งาน Compass Calibration

1. ไปที่ tab `Compass`
2. กดปุ่ม `Calibrate`
3. ทำท่าหมุนแบบ figure-8 และ sweep หลายทิศทาง
4. รอค่า `Sample` และ `Coverage` ขึ้นจนพอ (หรือเต็ม)
5. ปิด popup แล้วทดสอบ heading ใหม่

## 5) Serial Log ที่ควรเห็น

- `[EP07][HUB] INIT page=Home`
- `[EP07][DPS368] INIT_OK`
- `[EP07][SHT4X] INIT_OK`
- `[EP07][BMI270] INIT_OK`
- `[EP07][BMM350] INIT_OK`
- `[EP07][BMM350] AUTO_CAL...` หรือ `MANUAL_CAL...`
- `[EP07][MIC] INIT_OK ...`
- `[EP07][MIC] LOGGER_START ...`

## 6) จุดที่ปรับบ่อย

- `HUB_UI_POLL_MS` ใน `app_ui/sensorhub/sensorhub_presenter.c`
- คาบ sampling ของแต่ละ sensor ใน `app_sensor/*/*_config.h`
- `PDM_LOG_DECIMATE_FRAMES`, `PDM_UI_FLOOR_ABS`, `PDM_UI_CEIL_ABS` ใน `app_audio/pdm/pdm_probe_logger.c`
