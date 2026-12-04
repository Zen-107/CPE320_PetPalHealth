/// ค่าคงที่กติกาเกมของฟีเจอร์ water (บันทึกการกินน้ำ)
///
/// ตัวเลขทุกตัวมาจาก docs/water/game-rules.md — ห้ามแก้ตัวเลขที่นี่โดยไม่แก้เอกสารก่อน
/// ค่าที่เอกสารไม่ได้กำหนดจะมีคอมเมนต์ ASSUMPTION กำกับ
class WaterRules {
  WaterRules._();

  // ---------------------------------------------------------------------------
  // game-rules.md §1 ค่าหลัก
  // ---------------------------------------------------------------------------

  /// water_increment_per_cup — จำนวนแก้วที่เพิ่มต่อการกดบันทึก 1 ครั้ง (US-1, AC-1)
  static const int waterIncrementPerCup = 1;

  /// energy_increment_percentage — % พลังงานที่เพิ่มต่อ 1 แก้ว (AC-1)
  static const double energyIncrementPercentage = 12.5;

  /// energy_max_display_percentage — % สูงสุดของหลอดพลังงานบน UI (AC-1, EC-1)
  static const double energyMaxDisplayPercentage = 100;

  /// anti_spam_interval_minutes — ระยะป้องกันการกดซ้ำ (US-4, AC-3, AC-4)
  static const int antiSpamIntervalMinutes = 5;

  /// daily_reset_hour — เวลารีเซ็ตรายวัน 05:00 น. (US-5, AC-5)
  static const int dailyResetHour = 5;

  /// daily_reset_hour — ส่วนนาทีของ 05:00 น. (US-5, AC-5)
  static const int dailyResetMinute = 0;

  // ---------------------------------------------------------------------------
  // game-rules.md §2 สถานะ/อารมณ์ของสัตว์เลี้ยง (ช่วงรวมขอบ)
  // ---------------------------------------------------------------------------

  /// เหี่ยวเฉา ป่วย ใกล้ตาย: 0 ถึง 3 แก้ว (รวมขอบ) → ขั้นต่ำของสถานะถัดไปคือ 4
  /// เริ่มเพลีย อ่อนแรง แลบลิ้น: 4 ถึง 6 แก้ว (รวมขอบ) (AC-2)
  static const int tiredMinCups = 4;

  /// สดชื่น ร่าเริง มีความสุข: 7 แก้วขึ้นไป (รวม 7)
  static const int happyMinCups = 7;

  static const String statusCriticalText = 'เหี่ยวเฉา ป่วย ใกล้ตาย';
  static const String statusTiredText = 'เริ่มเพลีย อ่อนแรง แลบลิ้น';
  static const String statusHappyText = 'สดชื่น ร่าเริง มีความสุข';

  // DECIDED (owner 2026-10-14): ไม่มีค่าคงที่ภาพสัตว์เลี้ยง PNG อีกต่อไป — ทั้งแอปใช้
  // shared PetCharacter (lib/shared/pet/) ท่าต่อสถานะดู WaterLogic.poseFor

  // ---------------------------------------------------------------------------
  // ux-flow.md §5 ไอคอน
  // ---------------------------------------------------------------------------
  static const String waterPlusIcon = 'assets/icons/water_plus.png';
  static const String calendarReportIcon = 'assets/icons/calendar_report.png';

  // ---------------------------------------------------------------------------
  // AC-6 / ux-flow.md S-2 — ค่าเฉลี่ยแสดงทศนิยม 1 ตำแหน่ง
  // ---------------------------------------------------------------------------
  static const int monthlyAverageDecimals = 1;

  // ---------------------------------------------------------------------------
  // game-rules.md §4 Toast Anti-Spam
  // ---------------------------------------------------------------------------

  /// ระยะเวลาแสดง Toast Anti-Spam
  // DECIDED: team 2026-10-08 — Toast Anti-Spam หายเองใน 2 วินาที (game-rules.md §4, §5)
  // DECIDED: Zen-107 2026-10-08 — นับ 2 วินาทีตั้งแต่ Toast แสดงเต็มจอ ไม่นับเวลา
  // animation (ux-flow.md §6) — SnackBar เริ่มจับเวลา duration หลัง animation
  // เข้าเสร็จแล้วอยู่แล้ว
  // NOTE: ux-flow.md S-1 รอบใหม่เขียนว่า 3 วินาที แต่ game-rules.md §4 และข้อตัดสินทีม
  // ยังเป็น 2 วินาที — ตัวเลขกติกายึด game-rules.md จึงคง 2 ไว้ รอทีมยืนยัน
  static const int antiSpamToastSeconds = 2;

  // ---------------------------------------------------------------------------
  // ข้อความบนหน้าจอ (ux-flow.md §2, §4)
  // ---------------------------------------------------------------------------
  // DECIDED: team 2026-10-08 — ข้อความ Toast ตาม AC-3 (ux-flow.md §4 แก้ให้ตรงแล้ว)
  static const String antiSpamMessage = 'กรุณารอสักครู่ (1 แก้วต่อ 5 นาที)';
  // ux-flow.md S-1 (design รอบ demo/record-water): ปุ่มแสดงแค่ "+"
  static const String logButtonText = '+';
  // ASSUMPTION: ปุ่ม "+" ไม่มีคำอธิบายบนปุ่มแล้ว จึงคงคำไทยไว้เป็น tooltip และ
  // ข้อความสำหรับโปรแกรมอ่านหน้าจอ
  static const String logButtonTooltip = 'ดื่มน้ำ 1 แก้ว';
  static const String monthlyReportButtonText = 'รายงานรายเดือน';
  static const String monthlyReportHeader = 'รายงานการดื่มน้ำรายเดือน';
  static const String monthlyEmptyText = 'ยังไม่มีประวัติการดื่มน้ำในเดือนนี้';
  static const String backButtonText = 'ย้อนกลับ';

  // ux-flow.md S-1 (design รอบ demo/record-water): "<daily_water_count> แก้ว"
  static String waterCountText(int cups) => '$cups แก้ว';
  static String monthlyAverageText(String average) =>
      'ค่าเฉลี่ย: $average แก้ว/วัน';
}
