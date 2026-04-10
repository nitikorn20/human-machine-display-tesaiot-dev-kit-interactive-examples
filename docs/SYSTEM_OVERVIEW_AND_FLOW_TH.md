# ภาพรวมระบบ (TH)

## แผนภาพการทำงาน

```mermaid
flowchart TD
    A[main.c] --> B[dps368_presenter_start]
    B --> C[dps368_reader_init]
    C --> D[dps368_driver_init]
    B --> E[LVGL timer poll]
    E --> F[dps368_reader_poll]
    F --> G[dps368_view_update_sample]
```

## Flow แบบสั้น

1. `main.c` init platform และ sensor I2C bus
2. `dps368_presenter_start()` สร้าง UI และ init reader/driver
3. timer ของ LVGL poll sensor ทุก `DPS368_SAMPLE_PERIOD_MS`
4. sample ใหม่ถูกแสดงเป็น pressure/temperature บนจอ
5. status และ serial log อัปเดตตาม state ปัจจุบัน

## การแบ่งชั้นโค้ด

- Sensor layer: `app_sensor/dps368/*`
- UI layer: `app_ui/dps368/*`
- Platform/runtime: `proj_cm55/main.c`

## ข้อมูลที่แสดงบนจอ

- Pressure (`hPa`)
- Temperature (`C`)
- Sample counter
- Sensor status (`Sensor: ready/init failed/read error`)