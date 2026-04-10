# Troubleshooting

## 1) Build ไม่ผ่านหลัง clone ใหม่

- รัน `make getlibs` ที่ `proj_cm55` ก่อนเสมอ
- ตรวจว่าใช้ `TOOLCHAIN=GCC_ARM` และ `CONFIG=Debug` ตามตัวอย่าง

## 2) จอขึ้นแต่ไม่มีข้อมูล sensor

- ดู serial ว่ามี `INIT_OK` ของ sensor ที่ต้องการหรือไม่
- ถ้าเห็น `INIT_FAIL` ให้ตรวจ bus/สาย/ไฟเลี้ยงของบอร์ดและ config display kit

## 3) Compass heading ดูไม่นิ่งหรือทิศเพี้ยน

- เข้า tab `Compass` แล้วกด `Calibrate`
- ทำ figure-8 + sweep ให้ coverage เพิ่ม
- รอจน progress ดีขึ้นแล้วทดสอบใหม่

## 4) Audio ค่าไม่ขึ้น

- ตรวจว่ามี `[EP07][MIC] INIT_OK` และ `LOGGER_START`
- พูดใกล้ไมค์เพื่อให้ค่าเฉลี่ยเกิน noise floor
- ถ้ายังไม่ขึ้น ให้ power-cycle แล้วทดสอบอีกครั้ง

## 5) Log เยอะเกินไป

- ปรับ `PDM_LOG_DECIMATE_FRAMES` (mic)
- ปรับ `HUB_STATUS_LOG_INTERVAL` (sensor periodic logs)

## 6) UI ค้างหรือไม่อัปเดต

- ตรวจว่า `sensorhub_presenter_start()` ผ่าน
- ตรวจว่ามี `[EP07][HUB] INIT page=Home`
- ถ้ายังค้าง ให้ reset board 1 รอบและเทสต์ซ้ำ
