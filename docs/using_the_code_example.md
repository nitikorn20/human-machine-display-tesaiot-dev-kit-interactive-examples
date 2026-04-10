# วิธีใช้งานตัวอย่าง (EP06 - Digital Mic Probe)

## 1) Build

ที่ `proj_cm55`

```bash
make getlibs
make build_proj TOOLCHAIN=GCC_ARM CONFIG=Debug
```

## 2) Program

```bash
make program TOOLCHAIN=GCC_ARM CONFIG=Debug
```

## 3) ตรวจผลบนจอ

- Header แสดงชื่อหน้าและโหมด channel
- Content แสดง Left/Right level bars และ Balance bar
- Footer แสดง `Frame`, `Lavg`, `Ravg`

## 4) ตรวจผลที่ Serial

ตรวจว่ามี log ต่อเนื่อง:

- `[EP06][MIC] INIT_OK ...`
- `[EP06][MIC] LOGGER_START ...`
- `[EP06][MIC] frame=... L{...} R{...} bal=...`

## 5) จุดที่ปรับบ่อย

- `PDM_LOG_DECIMATE_FRAMES` ใน `app_audio/pdm/pdm_probe_logger.c`
- `PDM_UI_FLOOR_ABS`, `PDM_UI_CEIL_ABS` ใน `app_audio/pdm/pdm_probe_logger.c`
- `MIC_UI_TIMER_PERIOD_MS` ใน `app_ui/mic/mic_presenter.c`
