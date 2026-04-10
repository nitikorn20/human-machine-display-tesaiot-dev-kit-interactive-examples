# Design And Implementation

## เป้าหมาย

- อ่าน DPS368 ผ่าน I2C ให้เสถียร
- แยกโค้ดเป็น Sensor layer และ UI layer ให้ชัดเจน
- ใช้ LVGL 9.2 สำหรับ periodic monitor UI

## สถาปัตยกรรม

1. `main.c`
- init display, LVGL, touch และ sensor I2C bus
- เรียก `dps368_presenter_start()`

2. `app_sensor/dps368/dps368_driver.c`
- init DPS368
- fallback address อัตโนมัติ (`0x77` -> `0x76`)
- read pressure/temperature

3. `app_sensor/dps368/dps368_reader.c`
- จัดการ sample ล่าสุดและ sample counter
- เก็บ last error สำหรับ presenter

4. `app_ui/dps368/dps368_presenter.c`
- สร้าง view
- poll sensor ด้วย `lv_timer`
- update status/log เมื่อ state เปลี่ยน

5. `app_ui/dps368/dps368_view.c`
- แสดง pressure, temperature, sample count
- แสดง status text ที่ footer

## เหตุผลที่ออกแบบแบบนี้

- แยก concern ชัด: sensor logic ไม่ปนกับ UI
- สอนง่ายสำหรับ Level 1
- เปลี่ยน timing/config ได้จากจุดเดียวใน `dps368_config.h`

## จุดสำคัญใน Makefile

- include path ของ `app_sensor/dps368` และ `app_ui/dps368`
- ใช้ `CY_IGNORE` ตัดไฟล์ legacy ที่ไม่ใช้จริง