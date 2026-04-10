# วิธีใช้งานตัวอย่าง

## 1) เตรียมสภาพแวดล้อม

- ModusToolbox 3.7
- Modus shell:
  - `C:\Infineon\Tools\ModusToolbox\tools_3.7\modus-shell\bin`

## 2) ดึงไลบรารี

ที่โฟลเดอร์ `ep03_sht40_indicator/proj_cm55`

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
- มี `SAMPLE hum=... temp=...`

### หน้าจอ

- humidity และ temperature อัปเดตต่อเนื่อง
- bar สีเปลี่ยนตามระดับค่า
- comfort zone เปลี่ยนตาม humidity

## 5) จุดปรับแก้หลัก

- sensor config: `app_sensor/sht4x/sht4x_config.h`
- sensor logic: `app_sensor/sht4x/sht4x_driver.c`, `sht4x_reader.c`
- presenter logic: `app_ui/sht4x/sht4x_presenter.c`
- UI layout/threshold: `app_ui/sht4x/sht4x_view.c`

## 6) หมายเหตุ

- แอปหลักทำงานที่ CM55
- EP นี้เน้นการสอน indicator design ตามชนิดข้อมูล sensor