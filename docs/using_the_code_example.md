# วิธีใช้งานตัวอย่าง (Workshop)

## 1) เตรียมสภาพแวดล้อม

- ModusToolbox 3.7
- Modus shell: `C:\Infineon\Tools\ModusToolbox\tools_3.7\modus-shell\bin`
- บอร์ด + จอ 4.3 นิ้ว

## 2) ดึงไลบรารี (สำคัญเมื่อ clone ลงเครื่องใหม่)

ที่โฟลเดอร์ `proj_cm55`

```bash
make getlibs
```

ตรวจว่าไฟล์ dependency ที่ต้องมีอยู่ใน `proj_cm55/deps/`

- `sensor-motion-bmi270.mtb`
- `lvgl.mtb`
- `display-dsi-waveshare-4-3-lcd.mtb`

## 3) Build และ Program

```bash
make build_proj TOOLCHAIN=GCC_ARM CONFIG=Debug
make program TOOLCHAIN=GCC_ARM CONFIG=Debug
```

## 4) ตรวจผลลัพธ์บนหน้าจอ

- หัวข้อ `BMI270 Motion Radar`
- ซ้าย: `Motion Scope`
- ขวา: `Motion Intensity Rings`
- ล่าง: `Sensor: ready`

### พฤติกรรมที่ควรเห็น

- ตอนนิ่ง: เข็มซ่อน, แสดง `Motion Angle: -- (still)` และ `Level: STILL`
- ตอนขยับ: เข็มแสดงทิศ, ค่ามุมเปลี่ยน, ค่า ring `A%/G%` เพิ่มตามความแรง

## 5) ตรวจ Serial Log

ควรเห็น log กลุ่มนี้

- `[EP05][BMI270] INIT_OK ...`
- `[EP05][RADAR] BASELINE_READY ...`
- `[EP05][RADAR] SAMPLE ...`
- `[EP05][RADAR] READ_FAIL ...` (เฉพาะตอนอ่านผิดพลาด)

## 6) จุดที่ปรับได้บ่อย

ไฟล์ `proj_cm55/app_sensor/bmi270/bmi270_config.h`

- `BMI270_SAMPLE_PERIOD_MS`: ปรับความไวการอ่าน
- `BMI270_UI_UPDATE_DIV`: ลด/เพิ่มความถี่ redraw
- `BMI270_SAMPLE_LOG_INTERVAL`: ปรับความถี่พิมพ์ log

ไฟล์ `proj_cm55/app_ui/radar/radar_presenter.c`

- `RADAR_BASELINE_SAMPLES`
- `RADAR_STILL_ACC_DELTA_G`
- `RADAR_STILL_GYR_DELTA_DPS`

## 7) สรุป

ตัวอย่างนี้เน้นการทำ HMI จากข้อมูล motion แบบเข้าใจง่าย และใช้โครงสร้างที่พร้อมต่อยอดกับหน้า SensorHub อื่นได้ทันที