# วิธีใช้งานตัวอย่าง

## 1) เตรียมสภาพแวดล้อม

- ติดตั้ง ModusToolbox 3.7
- ใช้ Modus shell:
  - `C:\Infineon\Tools\ModusToolbox\tools_3.7\modus-shell\bin`

## 2) ดึงไลบรารี

ที่โฟลเดอร์ `ep04_bmm350_compass/proj_cm55`

```bash
make getlibs
```

ตรวจว่า dependency สำคัญมีอยู่ เช่น

- `sensor-orientation-bmm350.mtb`
- `BMM350_SensorAPI.mtb`
- `lvgl.mtb`
- `touch-ctp-ft5406.mtb`

## 3) Build และ Program

```bash
make build_proj TOOLCHAIN=GCC_ARM CONFIG=Debug
make program TOOLCHAIN=GCC_ARM CONFIG=Debug
```

## 4) ทดสอบผลลัพธ์

### Serial

- มี log `SAMPLE` ต่อเนื่อง
- เมื่อกดปุ่ม จะเห็น `CAL_START manual`
- เมื่อจบจะเห็น `CAL_DONE`

### หน้าจอ

- เข็มทิศหมุนตามบอร์ด
- ค่า X/Y/Z และ bar เปลี่ยนตามจริง
- มีปุ่ม `Calibrate`
- มีสถานะ `Cal: pending/running/done`

## 5) ขั้นตอน Calibration (แนะนำ)

1. กด `Calibrate`
2. หมุนบอร์ดช้าๆ หลายทิศทาง (figure-8 / full circle)
3. ดู progress ทั้ง `Sample` และ `Coverage`
4. รอ `Cal: done` แล้วทดสอบหมุน 360 องศา

## 6) จุดปรับแก้หลัก

- พารามิเตอร์ sensor/calibration: `app_sensor/bmm350/bmm350_config.h`
- logic อ่านและคำนวณ: `app_sensor/bmm350/bmm350_reader.c`
- flow UI/presenter: `app_ui/bmm350/bmm350_presenter.c`
- layout/overlay/button: `app_ui/bmm350/bmm350_view.c`

## 7) หมายเหตุ

- โปรเจคนี้ทำงานแอปหลักที่ CM55
- ตัวอย่างนี้ใช้ touch interaction จริง ต้องมี `lv_port_indev_init()`