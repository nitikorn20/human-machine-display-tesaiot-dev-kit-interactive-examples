# Design And Implementation

## เป้าหมายของตัวอย่าง

- อ่าน BMI270 บน CM55 ได้เสถียร
- แปลงค่าดิบให้เป็น motion ที่อ่านง่ายบน HMI
- แสดงทิศและความแรงแยกกัน (Scope + Rings)
- ลด false motion ตอนบอร์ดนิ่งด้วย baseline + still threshold

## สถาปัตยกรรมโค้ด

1. `main.c`
- init platform, display, LVGL, sensor I2C bus
- เรียก `radar_presenter_start()` เพื่อเริ่มแอป

2. `app_sensor/bmi270/*`
- `bmi270_driver.c`: init BMI270 + read sample ดิบ + แปลงหน่วย
- `bmi270_reader.c`: เก็บสถานะอ่านล่าสุดให้ presenter เรียกใช้ง่าย
- `bmi270_config.h`: รวมค่าปรับ sampling/UI/log

3. `app_ui/radar/radar_presenter.c`
- poll sensor ด้วย `lv_timer`
- เก็บ baseline ช่วงเริ่มต้น
- คำนวณ `dAccXY` และ `dGyroZ`
- แยกสถานะ `STILL / LOW / MEDIUM / HIGH`
- ส่งข้อมูลที่แปลงแล้วไป render ที่ view

4. `app_ui/radar/radar_view.c`
- จัด layout ด้วย LVGL Flex
- ซ้าย: Motion Scope (scale + needle)
- ขวา: Motion Intensity Rings (A/G)
- แสดง status/delta ที่จำเป็นสำหรับผู้เรียน

## เหตุผลการออกแบบ

- แยก Sensor/Presenter/View เพื่ออ่านและสอนได้ง่าย
- ใช้ LVGL widget มาตรฐาน (scale, line, arc, label) เพื่ออ้างอิง docs ได้ตรง
- จำกัด log และ update rate เพื่อลดอาการจอกระพริบ

## จุดสำคัญที่ควรสอนในวิดีโอ

- baseline ช่วยให้ STILL มีความหมายจริง
- motion angle คือทิศการเคลื่อนไหวตามแกนบอร์ด (ไม่ใช่ magnetic heading)
- ring A/G แสดงความแรงจากคนละแหล่งข้อมูล (acc delta vs gyro delta)