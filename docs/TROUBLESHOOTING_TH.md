# Troubleshooting (TH)

## 1) Build ไม่ผ่านเพราะยังไม่มีไลบรารี

อาการ
- แจ้งหา BMI270 dependency ไม่เจอ

วิธีแก้
- รัน `make getlibs` ที่ `proj_cm55`
- ตรวจว่า `proj_cm55/deps/sensor-motion-bmi270.mtb` มีอยู่

## 2) INIT_FAIL

อาการ
- serial ขึ้น `[EP02][BMI270] INIT_FAIL ...`

วิธีแก้
- ตรวจ sensor I2C bus (SCB0 / P8.0, P8.1)
- ตรวจไฟเลี้ยง/สาย
- ตรวจว่า address ของ BMI270 ไม่ชนอุปกรณ์อื่น

## 3) ค่าไม่อัปเดตหรือ trend ค้าง

อาการ
- sample บนจอไม่เปลี่ยน

วิธีแก้
- ตรวจว่า presenter สร้าง `lv_timer` สำเร็จ
- ตรวจ `BMI270_SAMPLE_PERIOD_MS`
- ตรวจ serial ว่ามี `SAMPLE` ต่อเนื่อง

## 4) ALERT ติดง่ายหรือยากเกินไป

วิธีแก้
- ปรับ `BMI270_ALERT_ACC_ON_G`, `BMI270_ALERT_ACC_OFF_G`
- ปรับ `BMI270_ALERT_GYR_ON_DPS`, `BMI270_ALERT_GYR_OFF_DPS`
- ทดสอบกับการขยับบอร์ดจริงหลังปรับ

## 5) จอกระพริบหรือ redraw ถี่เกินไป

วิธีแก้
- เพิ่ม `BMI270_SAMPLE_PERIOD_MS`
- เพิ่ม `BMI270_UI_UPDATE_DIV`
- ตั้ง `BMI270_BAR_USE_ANIM = 0`
- ตั้ง `BMI270_ALERT_FADE_ENABLE = 0`