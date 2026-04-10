# วิธีใช้งานตัวอย่าง

## 1) เตรียมสภาพแวดล้อม

- ModusToolbox 3.7
- Modus shell:
  - `C:\Infineon\Tools\ModusToolbox\tools_3.7\modus-shell\bin`

## 2) ดึงไลบรารี

ที่โฟลเดอร์ `ep02_bmi270_motion_visual/proj_cm55`

```bash
make getlibs
```

## 3) Build และ Program

```bash
make build_proj TOOLCHAIN=GCC_ARM CONFIG=Debug
make program TOOLCHAIN=GCC_ARM CONFIG=Debug
```

## 4) ทดสอบผลลัพธ์

### Serial

- มี `INIT_OK`
- มี `SAMPLE` ต่อเนื่อง
- มี `ALERT ON/OFF` เมื่อเคลื่อนไหวถึง threshold

### หน้าจอ

- ค่า acc/gyro เปลี่ยนตามการขยับบอร์ด
- bar/chart update ต่อเนื่อง
- alert state เปลี่ยนตาม motion

## 5) จุดปรับแก้หลัก

- sensor/UI config: `app_sensor/bmi270/bmi270_config.h`
- sensor logic: `app_sensor/bmi270/bmi270_driver.c`, `bmi270_reader.c`
- presenter logic: `app_ui/bmi270/bmi270_presenter.c`
- UI layout/style: `app_ui/bmi270/bmi270_view.c`

## 6) หมายเหตุ

- แอปหลักทำงานที่ CM55
- EP นี้เน้นการสอน data visualization + performance tuning