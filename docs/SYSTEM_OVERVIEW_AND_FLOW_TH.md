# System Overview and Flow

## บล็อกการทำงาน

- Audio Capture Layer
  - `pdm_mic.c` รับข้อมูลจาก PDM mic แบบ stereo (L/R)
- Processing Layer
  - `pdm_probe_logger.c` คำนวณ `peak`, `avg`, `Raw %FS`, `UI%`, `balance`
- UI Adapter Layer
  - `mic_presenter.c` รับ sample ล่าสุดและส่งเข้า view ด้วย LVGL timer
- HMI Layer
  - `mic_view.c` แสดงผลในโครง `Header + Content + Footer`

## Data Flow

`PDM IRQ -> frame ready -> logger task -> presenter latest sample -> LVGL timer -> UI update`

## Thread/Context ที่สำคัญ

- PDM interrupt: รับข้อมูลเสียงดิบ
- Logger task: ประมวลผลสัญญาณและพิมพ์ serial log
- LVGL context: render หน้าจอจากข้อมูลล่าสุด

## หมายเหตุ

- ค่า `Raw %FS` เป็นค่าเชิงสัญญาณจริง
- ค่า `UI%` เป็น normalized scale เพื่อการมองเห็นที่ง่ายขึ้นในงานสอน
