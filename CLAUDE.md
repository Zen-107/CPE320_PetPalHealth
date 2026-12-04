## Bug fix workflow (เมื่อ user ขอให้แก้บั๊ก)
- Main agent: อ่านรายละเอียดบั๊กจาก PR (`gh pr view`) และเอกสาร AC/game-rules ที่อ้างถึง แล้ววางแผนเท่านั้น ห้ามแก้โค้ดเอง
- ส่งงานแก้โค้ดให้ subagent `dev`
- dev เสร็จ → ส่งให้ subagent `qa` เขียนเทสต์ boundary และรัน `flutter test`
- qa เจอปัญหา → ส่งกลับให้ `dev` แก้
- จบงาน: สรุปว่าบั๊กเกิดจากอะไร แก้ยังไง agent ไหนทำอะไร แก้ไฟล์ไหนบ้าง
- ห้าม commit, push หรือเปิด PR จนกว่า user จะสั่ง