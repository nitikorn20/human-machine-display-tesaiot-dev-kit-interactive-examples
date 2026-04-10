# System Overview and Flow

## ภาพรวมระบบ

ระบบนี้เป็น `Single-core CM55 SensorHub HMI` ที่อ่าน sensor หลายตัวพร้อมกัน แล้วรวมผลใน dashboard เดียว

- Env: DPS368 + SHT4x
- Motion: BMI270
- Compass: BMM350 (I3C)
- Audio: Digital PDM mic (stereo)

## UI Structure

- Header: ชื่อระบบ + logo
- Tabs: Home / Env / Motion / Compass / Audio
- Content: page ตาม tab
- Footer: page + readiness flags

## Runtime Flow

1. `main.c` init hardware และ middleware
2. `sensorhub_presenter_start()` สร้าง UI และ init readers
3. `pdm_probe_logger_start()` เริ่ม task อ่าน mic
4. `lv_timer` ใน presenter poll ข้อมูลและ update view
5. ผู้ใช้เปลี่ยน tab หรือกด calibrate ได้ตลอด

## Error Handling Flow

- init fail: log พร้อม `rslt` และคงระบบให้ส่วนอื่นรันต่อ
- read fail: log เมื่อ error เปลี่ยน (ลด spam)
- mic frame fail: log ที่ logger แล้ววนอ่าน frame ต่อ

## หมายเหตุด้านการสอน

- ตัวอย่างนี้ตั้งใจให้เห็นทั้ง architecture และ practical UI integration
- แต่ละ tab สามารถตัดไปแยกเป็น mini-example ได้ง่าย
