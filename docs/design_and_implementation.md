# Design and Implementation

## Architecture

- `pdm_mic.c`
  - init PDM HW และ channel mapping (L/R)
  - รับข้อมูลผ่าน interrupt + ping-pong buffer
  - ส่ง frame ที่พร้อมใช้งานให้ชั้นบน
- `pdm_probe_logger.c`
  - รับ frame จาก mic driver
  - คำนวณ `peak/avg`, `Raw %FS`, `UI%`, `balance`
  - พิมพ์ serial log แบบ decimate
  - publish sample ล่าสุดไปยัง presenter
- `mic_presenter.c`
  - รับ sample จาก logger
  - timer ฝั่ง LVGL เรียก update หน้าจออย่างปลอดภัย
- `mic_view.c`
  - สร้าง UI โครง `Header + Content + Footer`
  - แสดง Left/Right bars และ Balance bar

## Data Flow

`PDM IRQ -> frame ready -> logger task -> presenter latest-sample -> LVGL timer -> view apply`

## Scaling

- `Raw %FS`: เทียบค่า int16 full scale (`32767`)
- `UI%`: normalize จาก `avg_abs` ตามช่วงที่เหมาะกับงานสอน/demo
- `Balance`: คำนวณจากความต่าง `Lavg` และ `Ravg` แล้ว normalize เป็น `-100..100`
