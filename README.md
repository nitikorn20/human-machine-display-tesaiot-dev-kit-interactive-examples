# EP06 - Digital Mic Probe (Stereo + LVGL Monitor)

ตัวอย่าง SensorHub สำหรับอ่าน `Digital PDM Mic` แบบ `Stereo (L/R)` บน `CM55` และแสดงผลบนจอ 4.3 นิ้วด้วย `LVGL 9.2` ในโครง `Header + Content + Footer`

## Outcome

- อ่านสัญญาณไมค์แบบแยกช่อง `Left/Right` ได้จริง
- แสดงค่าแบบคู่กันทั้ง `Raw %FS` และ `UI%`
- แสดง `Balance (L-R)` เพื่อดูความต่างระหว่างสองช่องสัญญาณ
- แสดงสถานะระบบที่ footer (`Frame`, `Lavg`, `Ravg`)
- มี serial log สำหรับ `INIT_OK`, `LOGGER_START`, และข้อมูล frame

## โครงสร้างไฟล์ที่ใช้จริง

- `proj_cm55/main.c`
- `proj_cm55/app_audio/pdm/pdm_mic.h`
- `proj_cm55/app_audio/pdm/pdm_mic.c`
- `proj_cm55/app_audio/pdm/pdm_probe_logger.h`
- `proj_cm55/app_audio/pdm/pdm_probe_logger.c`
- `proj_cm55/app_ui/mic/mic_presenter.h`
- `proj_cm55/app_ui/mic/mic_presenter.c`
- `proj_cm55/app_ui/mic/mic_view.h`
- `proj_cm55/app_ui/mic/mic_view.c`
- `proj_cm55/Makefile`

## Build และ Run

ที่โฟลเดอร์ `proj_cm55`

```bash
make getlibs
make build_proj TOOLCHAIN=GCC_ARM CONFIG=Debug
make program TOOLCHAIN=GCC_ARM CONFIG=Debug
```

## วิธีใช้งาน

1. บูตระบบและรอ log `LOGGER_START`
2. พูดหรือส่งเสียงใกล้ไมค์ เพื่อสังเกตการเปลี่ยนค่า `L/R`
3. ดูค่า `UI%` และ `Balance` บนจอ
4. ตรวจ serial log ว่ามี frame update ต่อเนื่อง

## Serial Log ที่ควรเห็น

- `[EP06][MIC] INIT_OK ... ch=L:2,R:3`
- `[EP06][MIC] LOGGER_START ok ...`
- `[EP06][MIC] frame=... L{...} R{...} bal=...`

## พารามิเตอร์ที่ปรับได้

ไฟล์ `proj_cm55/app_audio/pdm/pdm_probe_logger.c`

- `PDM_LOG_DECIMATE_FRAMES` ความถี่การพิมพ์ log
- `PDM_UI_FLOOR_ABS` ค่าเริ่มต้นของช่วง normalize UI
- `PDM_UI_CEIL_ABS` ค่าเพดานของช่วง normalize UI

ไฟล์ `proj_cm55/app_ui/mic/mic_presenter.c`

- `MIC_UI_TIMER_PERIOD_MS` คาบเวลาอัปเดต view ฝั่ง LVGL

## เอกสารเพิ่มเติม

- `docs/using_the_code_example.md`
- `docs/design_and_implementation.md`
- `docs/SYSTEM_OVERVIEW_AND_FLOW_TH.md`
- `docs/TROUBLESHOOTING_TH.md`
- `docs/REFERENCES_TH.md`
