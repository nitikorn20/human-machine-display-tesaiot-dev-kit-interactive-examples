# Troubleshooting (TH)

## 1) Build ไม่ผ่านเพราะยังไม่มีไลบรารี

อาการ
- แจ้งหาไฟล์/ไลบรารีไม่เจอ

วิธีแก้
- รัน `make getlibs` ที่โฟลเดอร์ `proj_cm55` ก่อนเสมอ

## 2) INIT_FAIL

อาการ
- serial ขึ้น `INIT_FAIL` หรือไม่พบ BMM350

วิธีแก้
- ตรวจว่า `Makefile` มี `COMPONENTS+=BMM350_I3C`
- ตรวจว่า prebuild script ทำงาน (`bmm350_fix_wrapper.bash`)
- ตรวจฮาร์ดแวร์และ config I3C ใน Device Configurator

## 3) กดปุ่มบนจอไม่ได้

อาการ
- ปุ่ม `Calibrate` หรือวัตถุ interactive กดไม่ติด

วิธีแก้
- ตรวจว่า `main.c` มีการเรียก `lv_port_indev_init();`
- ตรวจว่าจอ/สาย touch ต่อถูกต้อง
- power cycle บอร์ด 1 รอบหาก touch controller ค้าง

## 4) เข็มทิศเปลี่ยนไม่ครบ 360 หรือเด้งไปมา

อาการ
- หมุนบอร์ดแล้ว heading วิ่งช่วงแคบ

วิธีแก้
- กด `Calibrate` แล้วหมุนบอร์ดช้าๆ หลายทิศทางจน `Cal: done`
- หากยังไม่ตรง ให้จูน `BMM350_HEADING_SWAP_XY`, `BMM350_HEADING_X_SIGN`, `BMM350_HEADING_Y_SIGN`, `BMM350_HEADING_OFFSET_DEG`

## 5) มี `READ_FAIL` สลับกับ `SAMPLE`

อาการ
- อ่านได้เป็นช่วงๆ

วิธีแก้
- ตรวจสาย/ไฟเลี้ยงเซนเซอร์
- เพิ่ม `BMM350_SAMPLE_PERIOD_MS` ให้ช้าลงชั่วคราวเพื่อทดสอบเสถียรภาพ

## 6) Build fail ที่ prebuild script

วิธีแก้
- ตรวจว่าไฟล์ `proj_cm55/tools/bmm350_fix_wrapper.bash` ใช้งานได้
- ใช้ bash จาก Modus shell
- ระวัง line ending ของ script เมื่อนำไฟล์ข้ามเครื่อง