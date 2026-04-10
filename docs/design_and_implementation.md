# Design And Implementation

## เป้าหมาย

- อ่าน BMM350 ผ่าน I3C ให้เสถียร
- แยกโค้ดเป็น Sensor layer และ UI layer เพื่อสอนง่ายและต่อยอดง่าย
- ใช้ LVGL 9.2 + Flex layout จัดหน้า
- รองรับ calibration แบบผู้ใช้กดเองผ่านปุ่ม `Calibrate`

## สถาปัตยกรรม

1. `main.c`
- ตั้งค่าระบบจอ, LVGL, I3C controller
- เรียก `lv_port_indev_init()` เพื่อเปิด touch input
- เรียก `bmm350_presenter_start()` หลัง I3C พร้อมใช้งาน

2. `app_sensor/bmm350/bmm350_driver.c`
- init BMM350
- เลือก I3C address หลัก/สำรองอัตโนมัติ
- อ่านค่าดิบ X/Y/Z/Temp

3. `app_sensor/bmm350/bmm350_reader.c`
- map แกนสำหรับ heading ตาม orientation ของบอร์ด
- คำนวณ heading และ field strength
- จัดการ calibration state
  - active/done
  - sample progress
  - coverage progress
- จบ calibration เมื่อครบทั้ง sample และ coverage

4. `app_ui/bmm350/bmm350_presenter.c`
- เชื่อม reader กับ view
- timer poll (`BMM350_SAMPLE_PERIOD_MS`)
- อัปเดตสถานะ calibration และ overlay
- รับ callback ปุ่ม `Calibrate`

5. `app_ui/bmm350/bmm350_view.c`
- สร้าง layout และ widget ทั้งหมด
- แสดงเข็มทิศ, ค่าแกน, field, temperature
- มีปุ่ม `Calibrate` ที่ footer
- มี overlay แนะนำการหมุน + progress bar 2 ชุด

## เหตุผลที่ออกแบบแบบนี้

- แยก concern ชัด: sensor logic ไม่ปนกับ LVGL
- คุมการเปลี่ยนแปลงได้ง่ายเวลาสอน
- ใช้ flow calibration แบบผู้ใช้กดเอง เข้าใจง่ายและใช้งานจริงได้

## จุดสำคัญใน Makefile

- `COMPONENTS+=BMM350_I3C`
- prebuild script `tools/bmm350_fix_wrapper.bash` สำหรับ middleware I3C
- ใช้ `CY_IGNORE` ตัดไฟล์ที่ไม่ใช้ เพื่อลดขนาด build และลดความสับสน