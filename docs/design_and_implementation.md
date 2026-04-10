# Design and Implementation

## Architecture

- `main.c`
  - init display/touch
  - init sensor I2C (1.8V) + I3C
  - start `sensorhub_presenter` และ `pdm_probe_logger`
- `sensorhub_presenter.c`
  - orchestrate polling ของทุก sensor
  - map data -> view update
  - handle tab change + compass calibration callback
- `sensorhub_view.c`
  - สร้าง UI shell (`Header + Tabs + Content + Footer`)
  - มี page ย่อย: Home / Env / Motion / Compass / Audio
  - จัดการ calibration overlay และ widget updates
- `app_sensor/*`
  - driver + reader ของ DPS368, SHT4x, BMI270, BMM350
- `app_audio/pdm/*`
  - digital mic capture + stereo metric + publish latest sample

## Data Flow

`Sensor Driver -> Reader -> Presenter Poll Timer -> View Update`

`PDM IRQ -> pdm_probe_logger_task -> mic_presenter_publish_sample -> Presenter Poll -> Audio Tab`

## Scheduling Model

- ใช้ `lv_timer` เดียว (`HUB_UI_POLL_MS`) เป็น heart-beat
- แต่ละ sensor มี `next_xxx_ms` ของตัวเอง เพื่อคุม rate แบบอิสระ
- ลด log noise ด้วย `HUB_STATUS_LOG_INTERVAL`

## Compass Calibration Design

- ตอนเริ่มระบบ: auto calibration start (ถ้า BMM350 พร้อม)
- ระหว่างรัน: กดปุ่ม `Calibrate` เพื่อเริ่ม manual calibration ได้
- overlay แสดง `Sample%`, `Coverage%`, `Remaining`
- presenter log เฉพาะ bucket progress (ทุก 10%) เพื่อลด spam

## Logging Policy (Current)

- `INIT_OK / INIT_FAIL` ของทุกโมดูลสำคัญ
- `READ_FAIL` เฉพาะตอน error code เปลี่ยน
- sample logs แบบช่วงเวลา (ไม่พิมพ์ทุก frame)
- calibration logs เฉพาะ progress milestone + done
