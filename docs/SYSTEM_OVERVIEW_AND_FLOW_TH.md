# ภาพรวมระบบ (TH)

## แผนภาพการทำงาน

```mermaid
flowchart TD
    A[main.c] --> B[radar_presenter_start]
    B --> C[bmi270_reader_init]
    C --> D[bmi270_driver_init]
    B --> E[LVGL timer poll]
    E --> F[bmi270_reader_poll]
    F --> G[Baseline + Delta + Motion detect]
    G --> H[radar_view_update_motion]
```

## Flow แบบสั้น

1. `main.c` init display/LVGL และ sensor I2C (SCB0 1.8V)
2. `radar_presenter_start()` สร้าง UI และ init BMI270 reader
3. timer poll sensor ทุก `BMI270_SAMPLE_PERIOD_MS`
4. presenter เก็บ baseline ตอนเริ่ม แล้วคำนวณ delta ต่อ sample
5. ถ้า `STILL` จะซ่อนเข็มและคงข้อความ still
6. ถ้ามี motion จะแสดงเข็ม, มุม, level และ ring `A%/G%`

## ข้อมูลที่แสดงบนจอ

- Motion Angle (deg)
- Motion Level (`STILL/LOW/MEDIUM/HIGH`)
- Motion Intensity Rings (`A%` จาก delta acc, `G%` จาก delta gyro)
- Delta Acc XY (`g`)
- |Delta Gyro Z| (`dps`)
- Sensor status (`Sensor: ...`)

## หมายเหตุสำคัญ

- มุมที่เห็นเป็น `relative motion angle` อ้างอิงแกนบอร์ด X/Y
- ไม่ใช่เข็มทิศแม่เหล็ก (magnetic north)