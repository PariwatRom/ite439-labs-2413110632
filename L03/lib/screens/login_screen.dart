// ============================================================
// L03 · Lab ส่วนที่ 1 — ประกอบหน้า Login (ข้อ 1–3)
// ชื่อ-สกุล: ปริวัฒน์ โรมพันธ์  รหัสนักศึกษา: 2413110632
// ============================================================
//
// ก่อนเริ่ม: เปิด lib/main.dart แก้เป็น  const int kScreen = 2;  › Ctrl + S › กด R ใน terminal
// ดูแบบที่ต้องทำตาม: เปิดไฟล์ design/login_design.png ค้างไว้คู่กับ VS Code
//
// วิธีทำ: เขียนแทนบรรทัด // TODO ทีละข้อ ตามลำดับ 1 → 2 → 3
//         ทุกครั้งที่แก้ › Ctrl + S › พิมพ์ r ใน terminal ที่รันแอป (hot reload) ดูผลทีละนิดได้เลย
//         ผ่านแต่ละข้อ commit ทันที เช่น  git commit -m "L03: ทำข้อ 1 เสร็จ"
// สี ตัวอักษร และหน้าตาปุ่ม มีให้แล้วใน lib/app_style.dart (AppColors · AppText · AppButtons)
// ห้ามใช้ Positioned หรือ SizedBox ค่าใหญ่ๆ ดันของให้เข้าที่
// คำว่า const ไม่ใส่ก็ได้ · ถ้าใส่แล้วขึ้นเส้นแดง Invalid constant value ให้ลบ const ตัวนั้นออก
// ติดเกิน 5 นาที: เปิด L03/README.md หัวข้อ 6 ใช้ prompt ของข้อนั้นถาม AI ให้อธิบาย (ห้ามขอโค้ดทั้งข้อ)

import 'package:material_ui/material_ui.dart';

// เส้นเหลืองใต้บรรทัดนี้ (Unused import) หายเองเมื่อเริ่มใช้ AppColors / AppText ในข้อ 1
import '../app_style.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            // ลูกทุกตัวใน Column นี้จะกว้างเต็มความกว้าง (stretch)
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ===== ข้อ 1 — ส่วนหัว ==================================
              const SizedBox(height: 72),
              Center(
                child: Container(
                  width: 72,
                  height: 72,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text('MR', style: AppText.logo),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'MeetRoom',
                style: AppText.title,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                'จองห้องประชุมของคณะ',
                style: AppText.subtitle,
                textAlign: TextAlign.center,
              ),

              // ===== ข้อ 2 — ช่องกรอก 2 ช่อง ==========================
              const SizedBox(height: 43),
              const Text('อีเมล', style: AppText.label),
              const SizedBox(height: 8),
              Container(
                height: 52,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.border, width: 1.5),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.mail_outline, size: 18, color: AppColors.muted),
                    SizedBox(width: 10),
                    Text('you@tni.ac.th', style: AppText.hint),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const Text('รหัสผ่าน', style: AppText.label),
              const SizedBox(height: 8),
              Container(
                height: 52,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.border, width: 1.5),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.lock_outline, size: 18, color: AppColors.muted),
                    SizedBox(width: 10),
                    Text('••••••••', style: AppText.hint),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              const Align(
                alignment: Alignment.centerRight,
                child: Text('ลืมรหัสผ่าน?', style: AppText.link),
              ),

              // ===== ข้อ 3 — ปุ่มและบรรทัดล่างสุด ======================
              const SizedBox(height: 24),
              ElevatedButton(
                style: AppButtons.primary,
                onPressed: () {},
                child: const Text('เข้าสู่ระบบ'),
              ),
              const SizedBox(height: 16),
              const Row(
                children: [
                  Expanded(child: Divider()),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    child: Text('หรือ', style: AppText.small),
                  ),
                  Expanded(child: Divider()),
                ],
              ),
              const SizedBox(height: 16),
              OutlinedButton(
                style: AppButtons.outline,
                onPressed: () {},
                child: const Text('เข้าสู่ระบบด้วยบัญชีคณะ'),
              ),
              const Spacer(),
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('ยังไม่มีบัญชี? ', style: AppText.subtitle),
                  Text('สมัครสมาชิก', style: AppText.link),
                ],
              ),
              const SizedBox(height: 28),
            ],
          ),
        ),
      ),
    );
  }
}
