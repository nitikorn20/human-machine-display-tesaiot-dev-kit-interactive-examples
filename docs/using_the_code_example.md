# วิธีใช้งานตัวอย่าง

## 1) เตรียมสภาพแวดล้อม

- ModusToolbox 3.7
- Modus shell:
  - `C:\Infineon\Tools\ModusToolbox\tools_3.7\modus-shell\bin`

## 2) ดึงไลบรารี

ที่โฟลเดอร์ `ep01_dps368_monitor/proj_cm55`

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
- มี `SAMPLE pressure=... temp=...`

### หน้าจอ

- แสดง pressure, temperature และ sample counter
- status เป็น `Sensor: ready`

## 5) จุดปรับแก้หลัก

- sensor config: `app_sensor/dps368/dps368_config.h`
- sensor logic: `app_sensor/dps368/dps368_driver.c`, `dps368_reader.c`
- UI/presenter: `app_ui/dps368/dps368_presenter.c`
- UI layout: `app_ui/dps368/dps368_view.c`

## 6) หมายเหตุ

- แอปหลักทำงานที่ CM55
- โปรเจคนี้เป็น baseline สำหรับ SensorHub EP ถัดไป