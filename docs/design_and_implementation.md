# Design And Implementation

## เป้าหมาย

- อ่าน BMI270 ผ่าน I2C ได้เสถียร
- แสดง motion data หลายรูปแบบในหน้าเดียว
- ลด flicker และลด UI churn ให้เหมาะกับจอ embedded

## สถาปัตยกรรม

1. `main.c`
- init display, LVGL, touch และ sensor I2C bus
- เรียก `bmi270_presenter_start()`

2. `app_sensor/bmi270/bmi270_driver.c`
- init BMI270 พร้อม fallback I2C address
- read raw data และ convert เป็น `g` / `dps`

3. `app_sensor/bmi270/bmi270_reader.c`
- เก็บ sample ล่าสุด
- เก็บ last error และ sample counter

4. `app_ui/bmi270/bmi270_presenter.c`
- poll sensor ด้วย `lv_timer`
- ควบคุมความถี่ redraw ด้วย `BMI270_UI_UPDATE_DIV`
- ประเมิน motion alert ด้วย hysteresis

5. `app_ui/bmi270/bmi270_view.c`
- render cards/bars/chart/alert status
- รองรับ animation flags จาก config

## เหตุผลที่ออกแบบแบบนี้

- รูปแบบ `driver -> reader -> presenter -> view` สม่ำเสมอกับ EP อื่น
- control update rate ได้จาก config เพื่อสอนเรื่อง performance tuning
- alert logic แยก ON/OFF threshold เพื่อลดการสลับถี่

## จุดสำคัญใน Makefile

- include path ของโมดูล `bmi270`
- ตัดไฟล์ legacy ที่ไม่ใช้งานด้วย `CY_IGNORE`