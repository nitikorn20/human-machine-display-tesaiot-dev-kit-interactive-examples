# Troubleshooting (TH)

## 1) Build ไม่ผ่านเพราะยังไม่มีไลบรารี

อาการ
- แจ้งหาไฟล์/dependency ไม่เจอ

วิธีแก้
- รัน `make getlibs` ที่โฟลเดอร์ `proj_cm55`
- ตรวจว่า `proj_cm55/deps/sensor-xensiv-dps3xx.mtb` มีอยู่

## 2) INIT_FAIL

อาการ
- serial ขึ้น `[EP01][DPS368] INIT_FAIL ...`

วิธีแก้
- ตรวจ sensor I2C bus (SCB0 / P8.0, P8.1)
- ตรวจไฟเลี้ยงและการเชื่อมต่อบอร์ด
- ตรวจว่า address fallback (`0x77`, `0x76`) ไม่ชนกับอุปกรณ์อื่น

## 3) ไม่มีค่าอัปเดตบนจอ

อาการ
- ค่าค้าง หรือ `Sensor: ...` ไม่เปลี่ยน

วิธีแก้
- ตรวจว่า `lv_timer_create()` ใน presenter ถูกเรียก
- ตรวจ `DPS368_SAMPLE_PERIOD_MS`
- ตรวจ serial ว่ามี `SAMPLE` ต่อเนื่องหรือไม่

## 4) มี READ_FAIL เป็นช่วงๆ

อาการ
- มี `READ_FAIL` สลับกับ `SAMPLE`

วิธีแก้
- ลด sample rate หรือเพิ่ม timeout ใน `dps368_config.h`
- ตรวจความเสถียร I2C (สาย/ไฟเลี้ยง/ground)

## 5) ค่าช้าไปหรือเร็วไป

วิธีแก้
- ปรับ `DPS368_SAMPLE_PERIOD_MS` ให้เหมาะกับ demo