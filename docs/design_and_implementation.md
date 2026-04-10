# Design And Implementation

## เป้าหมาย

- อ่าน SHT4x ผ่าน I2C ให้เสถียร
- ทำ indicator UI ที่สื่อสารค่าด้วยตัวเลข + สีได้ชัดเจน
- ใช้ LVGL 9.2 + Flex layout สำหรับ layout ที่อ่านง่าย

## สถาปัตยกรรม

1. `main.c`
- init display, LVGL, touch และ sensor I2C bus
- เรียก `sht4x_presenter_start()`

2. `app_sensor/sht4x/sht4x_driver.c`
- init SHT4x พร้อม fallback I2C address
- read humidity/temperature sample

3. `app_sensor/sht4x/sht4x_reader.c`
- เก็บ sample ล่าสุด
- เก็บ last error และ sample counter

4. `app_ui/sht4x/sht4x_presenter.c`
- poll sensor ด้วย `lv_timer`
- update view และจัดการ log policy

5. `app_ui/sht4x/sht4x_view.c`
- สร้าง cards สำหรับ temperature/humidity
- เปลี่ยนสี bar และ comfort chip ตาม threshold
- แสดง status ที่ footer

## Color/Zone Rules

- Temperature bar: `< 20 C` = cool, `20-32 C` = normal, `> 32 C` = hot
- Humidity zone: `< 40 %RH` = Dry, `40-60 %RH` = Comfort, `> 60 %RH` = Humid

## จุดสำคัญใน Makefile

- include path ของโมดูล `sht4x`
- dependency `sensor-humidity-sht4x.mtb`
- `CY_IGNORE` สำหรับไฟล์ที่ไม่ใช้