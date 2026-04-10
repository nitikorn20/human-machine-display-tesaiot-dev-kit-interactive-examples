# ภาพรวมระบบ (TH)

## แผนภาพการทำงาน

```mermaid
flowchart TD
    A[main.c] --> B[sht4x_presenter_start]
    B --> C[sht4x_reader_init]
    C --> D[sht4x_driver_init]
    B --> E[LVGL timer poll]
    E --> F[sht4x_reader_poll]
    F --> G[sht4x_view_update_sample]
```

## Flow แบบสั้น

1. `main.c` init platform และ sensor I2C bus
2. `sht4x_presenter_start()` สร้าง UI และ init reader/driver
3. timer poll sensor ทุก `SHT4X_SAMPLE_PERIOD_MS`
4. sample ใหม่ถูกแสดงเป็น humidity/temperature
5. view update สีของ bar และ comfort zone ตาม threshold

## การแบ่งชั้นโค้ด

- Sensor layer: `app_sensor/sht4x/*`
- UI layer: `app_ui/sht4x/*`
- Platform/runtime: `proj_cm55/main.c`

## ข้อมูลที่แสดงบนจอ

- Humidity (`%RH`)
- Temperature (`C`)
- Comfort zone (`Dry / Comfort / Humid`)
- Sensor status (`Sensor: ...`)