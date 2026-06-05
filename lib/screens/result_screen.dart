import 'package:flutter/material.dart';
import 'question_screen.dart'; 

// ใช้ StatelessWidget เพราะข้อมูลคำตอบถูกส่งเข้ามาแล้วและไม่เปลี่ยนแปลงอีก
class ResultScreen extends StatelessWidget {
  // รับ List ของคำตอบทั้งหมดเข้ามา (แต่ละตัวคือคะแนน 0-3, หรือ -1 ถ้าไม่ได้ตอบ)
  final List<int> answers;

  const ResultScreen({super.key, required this.answers});

  // ===== Getter คำนวณคะแนนรวม =====
  // fold() วนรวมค่าทุกตัวใน answers; ถ้าค่าเป็น -1 (ไม่ตอบ) ให้นับเป็น 0
  int get totalScore => answers.fold(0, (sum, a) => sum + (a == -1 ? 0 : a));

  // คะแนนเต็ม = จำนวนข้อ × 3 (เพราะแต่ละข้อมีคะแนนสูงสุด 3)
  int get maxScore => answers.length * 3;

  // ===== ฟังก์ชันคำนวณคะแนนเฉพาะช่วง (หมวดหมู่) =====
  // sublist(from, to) ตัดเอาคำตอบเฉพาะช่วงที่ต้องการ แล้วรวมคะแนน
  int _categoryScore(int from, int to) =>
      answers.sublist(from, to).fold(0, (sum, a) => sum + (a == -1 ? 0 : a));

  // ===== Getter ประเมินระดับผลลัพธ์ตามคะแนนรวม =====
  // คืน Map ที่บรรจุ ระดับ/ข้อความ/สี/ไอคอน เพื่อนำไปแสดงผล
  Map<String, dynamic> get _result {
    final score = totalScore;
    // แบ่งระดับเป็น 5 ช่วงตามคะแนน (ยิ่งคะแนนสูง = ยิ่งต้องใส่ใจ)
    if (score <= 48) {
      return {
        'level': 'ดีเยี่ยม',
        'message': 'สุขภาพจิตของคุณอยู่ในเกณฑ์ดีมาก ดูแลตัวเองต่อไปแบบนี้นะ',
        'color': const Color(0xFF2E7D32),   // สีตัวอักษร/ขอบ (เขียวเข้ม)
        'bgColor': const Color(0xFFE8F5E9),  // สีพื้นหลัง (เขียวอ่อน)
        'icon': Icons.sentiment_very_satisfied, // ไอคอนหน้ายิ้มมาก
      };
    } else if (score <= 96) {
      return {
        'level': 'ดี',
        'message': 'สุขภาพจิตของคุณอยู่ในเกณฑ์ดี ลองหาเวลาพักผ่อนและดูแลตัวเองเพิ่มขึ้น',
        'color': const Color(0xFF388E3C),
        'bgColor': const Color(0xFFF1F8E9),
        'icon': Icons.sentiment_satisfied,
      };
    } else if (score <= 144) {
      return {
        'level': 'ควรใส่ใจ',
        'message': 'คุณอาจกำลังเผชิญกับความเครียดหรือความกังวล ลองพูดคุยกับคนที่ไว้ใจหรือหาเวลาผ่อนคลาย',
        'color': const Color(0xFFF57F17),
        'bgColor': const Color(0xFFFFFDE7),
        'icon': Icons.sentiment_neutral,
      };
    } else if (score <= 192) {
      return {
        'level': 'ควรระวัง',
        'message': 'ผลลัพธ์บ่งชี้ว่าคุณอาจต้องการความช่วยเหลือ แนะนำให้ปรึกษาผู้เชี่ยวชาญด้านสุขภาพจิต',
        'color': const Color(0xFFE65100),
        'bgColor': const Color(0xFFFBE9E7),
        'icon': Icons.sentiment_dissatisfied,
      };
    } else {
      return {
        'level': 'ต้องการความช่วยเหลือ',
        'message': 'ผลลัพธ์ชี้ให้เห็นว่าคุณกำลังต้องการความช่วยเหลือ กรุณาพบผู้เชี่ยวชาญด้านสุขภาพจิตโดยด่วน',
        'color': const Color(0xFFB71C1C),
        'bgColor': const Color(0xFFFFEBEE),
        'icon': Icons.sentiment_very_dissatisfied,
      };
    }
  }

  @override
  Widget build(BuildContext context) {
    final result = _result;              // ดึงผลประเมิน (Map) มาเก็บไว้
    final score = totalScore;            // คะแนนรวม
    final percent = (score / maxScore * 100).round(); // คิดเป็นเปอร์เซ็นต์ (ปัดเศษ)

    // ===== กำหนดข้อมูลคะแนนแยกตามหมวดหมู่ =====
    // แต่ละหมวดดึงคะแนนจากช่วง index ของ answers ที่ต่างกัน
    final categories = [
      {'name': 'PHQ-9 ซึมเศร้า', 'score': _categoryScore(0, 10), 'max': 30},
      {'name': 'GAD-7 วิตกกังวล', 'score': _categoryScore(10, 20), 'max': 30},
      {'name': 'ASRS โรคสมาธิสั้น', 'score': _categoryScore(20, 30), 'max': 30},
      {'name': 'OCD ย้ำคิดย้ำทำ', 'score': _categoryScore(30, 40), 'max': 30},
      {'name': 'MDQ ไบโพลาร์', 'score': _categoryScore(40, 50), 'max': 30},
      {'name': 'AQ ออทิสติก', 'score': _categoryScore(50, 60), 'max': 30},
      {'name': 'PCL-5 โรคสะเทือนใจ', 'score':  _categoryScore(60, 70), 'max': 30},
      {'name': 'PSS ความเครียด', 'score': _categoryScore(70, 80), 'max': 30},
    ];

    return Scaffold(
      body: SafeArea( // SafeArea กันไม่ให้เนื้อหาทับ notch / status bar
        child: Column(
          children: [
            // ----- หัวข้อด้านบนสุด (นอกการ์ดขาว) -----
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 8),
              child: Text(
                'ผลการทดสอบ',
                style: TextStyle(color: Colors.white70, fontSize: 13),
              ),
            ),

            // ----- การ์ดสีขาวครอบเนื้อหาทั้งหมด -----
            Expanded(
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.symmetric(horizontal: 16),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                ),
                // SingleChildScrollView ทำให้เลื่อนได้ เผื่อเนื้อหายาวเกินจอ
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // ===== ส่วนหัว: ชื่อแอป + ข้อความสรุป =====
                      const Text(
                        'MentalCheck',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'ผลการทดสอบเสร็จสิ้น!',
                        style: TextStyle(fontSize: 16, color: Colors.black54),
                      ),
                      const SizedBox(height: 24),

                      // ===== วงกลมแสดงคะแนน =====
                      Container(
                        width: 140,
                        height: 140,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle, // ทำให้เป็นวงกลม
                          color: result['bgColor'] as Color,      // สีพื้นตามระดับผล
                          border: Border.all(
                            color: result['color'] as Color,      // สีขอบตามระดับผล
                            width: 3,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // ไอคอนสีหน้าตามระดับผล
                            Icon(
                              result['icon'] as IconData,
                              size: 36,
                              color: result['color'] as Color,
                            ),
                            const SizedBox(height: 4),
                            // ตัวเลขคะแนนรวม
                            Text(
                              '$score',
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: result['color'] as Color,
                              ),
                            ),
                            // ข้อความบอกคะแนนเต็ม
                            Text(
                              'จาก $maxScore คะแนน',
                              style: TextStyle(
                                fontSize: 11,
                                color: result['color'] as Color,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      // ===== ป้ายแสดงระดับผล + เปอร์เซ็นต์ =====
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 8),
                        decoration: BoxDecoration(
                          color: result['bgColor'] as Color,
                          borderRadius: BorderRadius.circular(20), // ขอบมนแบบแคปซูล
                          border: Border.all(color: result['color'] as Color),
                        ),
                        child: Text(
                          'ระดับ: ${result['level']}  ($percent%)',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: result['color'] as Color,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // ===== กล่องข้อความคำแนะนำ =====
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFAF7F2), // ครีมอ่อน
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFFEDE6DD)),
                        ),
                        child: Text(
                          result['message'] as String,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 14,
                            height: 1.6, // ระยะห่างระหว่างบรรทัด
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // ===== หัวข้อหมวด "คะแนนแต่ละหมวด" =====
                      const Align(
                        alignment: Alignment.centerLeft, // ชิดซ้าย
                        child: Text(
                          'คะแนนแต่ละหมวด',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),

                      // ===== วนลูปสร้างแถบคะแนนของแต่ละหมวด =====
                      // ใช้ spread operator (...) แปลง list ของ Widget มาวางต่อกัน
                      ...categories.map((cat) {
                        final catScore = cat['score'] as int;
                        final catMax = cat['max'] as int;
                        final catPercent = catScore / catMax; // สัดส่วน 0.0-1.0
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // แถวบน: ชื่อหมวด (ซ้าย) และคะแนน (ขวา)
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    cat['name'] as String,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: Colors.black54,
                                    ),
                                  ),
                                  Text(
                                    '$catScore/$catMax',
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.black87,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              // แถบ progress ของหมวดนั้น
                              ClipRRect(
                                borderRadius: BorderRadius.circular(6), // มุมมน
                                child: LinearProgressIndicator(
                                  value: catPercent,
                                  minHeight: 8,
                                  backgroundColor: const Color(0xFFE8E8E8),
                                  // เปลี่ยนสีแถบตามระดับคะแนน:
                                  // < 40% = เขียว, 40-65% = เหลือง, > 65% = แดง
                                  valueColor: AlwaysStoppedAnimation(
                                    catPercent < 0.4
                                        ? const Color(0xFF66BB6A)
                                        : catPercent < 0.65
                                            ? const Color(0xFFFFB300)
                                            : const Color(0xFFEF5350),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),

                      const SizedBox(height: 16),

                      // ===== ข้อความเตือน (Disclaimer) =====
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF5F5F5),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          '⚠️ ผลลัพธ์นี้เป็นเพียงการประเมินเบื้องต้นเท่านั้น ไม่สามารถใช้แทนการวินิจฉัยจากผู้เชี่ยวชาญด้านสุขภาพจิตได้',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.black54,
                            height: 1.5,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // ===== ปุ่มทำแบบทดสอบใหม่ =====
                      SizedBox(
                        width: double.infinity, // ปุ่มกว้างเต็มจอ
                        child: ElevatedButton(
                          // pushReplacement = แทนที่หน้าปัจจุบันด้วย QuestionScreen
                          // (กด back แล้วจะไม่ย้อนกลับมาหน้าผลลัพธ์)
                          onPressed: () => Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const QuestionScreen()),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF5A3E2B), // น้ำตาล
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          child: const Text(
                            'ทำแบบทดสอบอีกครั้ง',
                            style: TextStyle(fontSize: 16),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}