# ภาพรวมระบบ (TH)

## แผนภาพการทำงาน

```mermaid
flowchart TD
    A[main.c] --> B[bmi270_presenter_start]
    B --> C[bmi270_reader_init]
    C --> D[bmi270_driver_init]
    B --> E[LVGL timer poll]
    E --> F[bmi270_reader_poll]
    F --> G[UI update every BMI270_UI_UPDATE_DIV]
    G --> H[bmi270_view_update_sample]
    F --> I[alert hysteresis check]
    I --> J[bmi270_view_set_alert]
```

## Flow แบบสั้น

1. `main.c` init platform และ sensor I2C bus
2. `bmi270_presenter_start()` สร้าง UI และ init reader/driver
3. timer poll sensor ทุก `BMI270_SAMPLE_PERIOD_MS`
4. presenter update UI ตาม divisor `BMI270_UI_UPDATE_DIV`
5. alert state คำนวณด้วย hysteresis แล้วสะท้อนบนจอ

## การแบ่งชั้นโค้ด

- Sensor layer: `app_sensor/bmi270/*`
- UI layer: `app_ui/bmi270/*`
- Platform/runtime: `proj_cm55/main.c`

## ข้อมูลที่แสดงบนจอ

- Accelerometer X/Y/Z (`g`) และ magnitude
- Gyroscope X/Y/Z (`dps`) และ magnitude
- Bars + trend chart
- Motion alert status
- Sensor status (`Sensor: ...`)