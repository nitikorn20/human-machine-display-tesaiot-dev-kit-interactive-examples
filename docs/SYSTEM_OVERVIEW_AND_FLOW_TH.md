# ภาพรวมระบบ (TH)

## แผนภาพการทำงาน

```mermaid
flowchart TD
    A[main.c] --> B[i3c_controller_init]
    A --> C[lv_port_indev_init]
    B --> D[bmm350_presenter_start]
    D --> E[bmm350_reader_init]
    E --> F[bmm350_driver_init]
    D --> G[LVGL timer poll]
    G --> H[bmm350_reader_poll]
    H --> I[bmm350_view_update_sample]
    D --> J[Calibrate button click]
    J --> K[bmm350_reader_start_calibration]
    K --> L[Calibration overlay + progress]
```

## Flow แบบสั้น

1. `main.c` เปิด I3C controller และ touch input
2. `bmm350_presenter_start()` สร้าง UI และเริ่ม timer poll
3. timer ของ LVGL อ่านเซนเซอร์เป็นคาบ
4. sample ล่าสุดถูกแปลงเป็น heading + field strength แล้วอัปเดตจอ
5. เมื่อกด `Calibrate` จะเริ่มเก็บ sample/coverage และแสดง overlay
6. เมื่อครบเงื่อนไข calibration จะจบเองและซ่อน overlay

## การแบ่งชั้นโค้ด

- Sensor layer: `app_sensor/bmm350/*`
- UI layer: `app_ui/bmm350/*`
- Platform/runtime: `proj_cm55/main.c`

## ข้อมูลที่แสดงบนจอ

- Heading (`deg`) + Cardinal direction
- X/Y/Z magnetic axis (`uT`) + bar
- Field strength (approx)
- Sensor temperature
- Sensor status (`Sensor: ...`)
- Calibration status (`Cal: pending/running/done`)