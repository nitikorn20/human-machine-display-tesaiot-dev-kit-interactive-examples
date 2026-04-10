# Troubleshooting (TH)

## 1) Build ไม่ผ่านเพราะยังไม่มีไลบรารี

อาการ
- แจ้งหา SHT4x dependency ไม่เจอ

วิธีแก้
- รัน `make getlibs` ที่ `proj_cm55`
- ตรวจว่า `proj_cm55/deps/sensor-humidity-sht4x.mtb` มีอยู่

## 2) INIT_FAIL

อาการ
- serial ขึ้น `[EP03][SHT4X] INIT_FAIL ...`

วิธีแก้
- ตรวจ sensor I2C bus (SCB0 / P8.0, P8.1)
- ตรวจไฟเลี้ยงและสาย
- ตรวจ address fallback ของ SHT4x

## 3) ค่าไม่อัปเดต

อาการ
- humidity/temperature ค้าง

วิธีแก้
- ตรวจว่า presenter สร้าง `lv_timer` สำเร็จ
- ตรวจ `SHT4X_SAMPLE_PERIOD_MS`
- ตรวจ serial ว่ามี `SAMPLE` ต่อเนื่อง

## 4) สี/zone ไม่เป็นตามที่ต้องการ

วิธีแก้
- ปรับ threshold ใน `sht4x_view.c`
- ตรวจช่วง bar range ให้สอดคล้องกับค่าจริงที่ต้องการสอน

## 5) UI มีอาการกระตุก

วิธีแก้
- เพิ่ม `SHT4X_SAMPLE_PERIOD_MS`
- ปิด animation ด้วย `SHT4X_BAR_USE_ANIM = 0`