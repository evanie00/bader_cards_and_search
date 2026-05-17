import 'dart:ui';
import 'package:downlowdpdf/cards/pdfservice.dart';
import 'package:downlowdpdf/cards/volunteer_rank.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart' as intl;

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final GlobalKey _globalKey = GlobalKey();
  int userPoints = 7000;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xffe6e6e6),
        body: Column(
          children: [
            RepaintBoundary(
              key: _globalKey,
              child: Center(
                child: Column(
                  children: [
                    const SizedBox(height: 150),
                    VolunteerCard1(
                      name: 'فاطمة عبدالباري الحبشي',
                      points: userPoints,
                      governorate: 'حضرموت',
                      city: 'سيئون',
                      joinDate: DateTime(2026, 6, 17),
                      issueDate: DateTime(2026, 11, 17),
                      rank: '',
                      logo: Image.asset(
                        'assets/logo.png',
                        fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(height: 20),
                    VolunteerCard2(points: userPoints),
                  ],
                ),
              ),
            ),
            SizedBox(height: 60),
            SizedBox(
              width: 370,
              height: 60,
              child: ElevatedButton(
                onPressed: () async {
                  await Future.delayed(const Duration(milliseconds: 500));
                  await PdfService.captureAndSave(_globalKey);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 4,
                ),
                child: const Text(
                  "حفظ PDF",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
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

class VolunteerCard1 extends StatelessWidget {
  final String name;
  final String governorate;
  final int points;
  final String city;
  final DateTime joinDate;
  final DateTime issueDate;
  final String rank;
  final Widget logo;

  const VolunteerCard1({
    super.key,
    required this.name,
    required this.points,
    required this.governorate,
    required this.city,
    required this.joinDate,
    required this.issueDate,
    required this.rank,
    required this.logo,
  });

  String format(DateTime d) => intl.DateFormat('yyyy-M-d').format(d);

  @override
  Widget build(BuildContext context) {
    final rankData = getRank(points);
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Center(
        child: Container(
          width: 520,
          height: 280,
          decoration: BoxDecoration(
            color: const Color(0xfff2f2f2),
            border: Border.all(
              color: Colors.grey.withOpacity(0.3), // 👈 حدود خفيفة
              width: 1,
            ),
          ),
          child: Column(

            children: [
              // Header
              Container(
                height: 50,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: rankData.mainColor,
                ),
                alignment: Alignment.centerRight,
                child: const Text(
                  'بطاقة متطوع',
                  style: TextStyle(
                    fontFamily: 'Lateef',
                    fontSize: 30,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),

              Expanded(
                child: Row(
                  children: [
                    // Right (Logo + Rank)
                    Container(
                      width: 140,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: rankData.lightColor,
                        border: const Border(
                          left: BorderSide(color: Colors.grey, width: 0.5),
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            height: 120,
                            child: logo,
                          ),
                          Text(
                            'الرتبة',
                            style: const TextStyle(
                              color: Color.fromARGB(255, 148, 148, 148),
                              fontFamily: 'Lateef',
                              fontSize: 20,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 6),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              border:
                              Border.all(color: Colors.grey.shade400),
                              color: Colors.white.withOpacity(0.5),
                            ),
                            child: Text(
                              rankData.title,
                              style: const TextStyle(
                                fontFamily: 'Lateef',
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          SizedBox(height: 9,),
                        ],
                      ),
                    ),

                    // Left (Info)
                    Expanded(
                      child: Container(
                          color: Colors.white,
                          child: Stack(
                            children: [
                              Opacity(
                                opacity: 0.06,
                                child: Center(
                                  child: Image.asset(
                                    'assets/logo3.png',
                                    width: 300,
                                    height: 300,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),

                              Padding(
                                padding: const EdgeInsets.only(right: 16, top: 10,bottom: 10),
                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'الإسم',
                                      style: const TextStyle(
                                        color: Color.fromARGB(255, 148, 148, 148),
                                        fontFamily: 'Lateef',
                                        fontSize: 20,
                                      ),
                                    ),
                                    Text(
                                      name,
                                      style: const TextStyle(
                                        fontFamily: 'Lateef',
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                        height: 1.2,
                                        wordSpacing: -2,
                                      ),
                                    ),

                                    const SizedBox(height: 10),

                                    buildRow('المحافظة', governorate),
                                    buildRow('المدينة', city),
                                    buildRow(
                                        'تاريخ الانضمام', format(joinDate)),
                                    buildRow(
                                        'تاريخ الإصدار', format(issueDate)),

                                    const Spacer(),
                                    Padding(
                                      padding: const EdgeInsets.only(right: 17),
                                      child: const Text(
                                        'www.bader.org',
                                        style: TextStyle(
                                          color: Color.fromARGB(255, 148, 148, 148),
                                          fontSize: 12,
                                          fontFamily: 'Lateef',
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          )
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),


      ),

    );
  }


  Widget buildRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Row(
        children: [
          SizedBox(
            width: 120,
            child: Text(
              title,
              style: TextStyle(
                color: Color.fromARGB(255, 148, 148, 148),
                fontFamily: 'Lateef',
                fontSize: 20,
                height: 1.0,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontFamily: 'Lateef',
                fontSize: 20,
                height: 0.8,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class VolunteerCard2 extends StatelessWidget {
  final int points;

  const VolunteerCard2({
    Key? key,
    required this.points,
  }) : super(key: key);

  // ألوان الرموز
  static const Color chipGray = Color(0xFFBDBDBD);
  static const Color chipOrange = Color(0xFFF4A57F);
  static const Color chipGreen = Color(0xFF67C198);
  static const Color chipBlue = Color(0xFF9EC7F7);
  static const Color chipYellow = Color(0xFFF3D28A);

  @override
  Widget build(BuildContext context) {
    final rankData = getRank(points);
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Center(
        child: Container(
          width: 520,
          height: 282,
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
              color: Colors.grey.withOpacity(0.3), // 👈 حدود خفيفة
              width: 1,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // الشريط العلوي
              Container(
                height: 50,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: rankData.mainColor,
                ),
                alignment: Alignment.centerRight,
              ),

              // المحتوى
              Padding(
                padding: const EdgeInsets.only(top: 16, bottom: 5,right: 16,left: 16),
                child: Column(
                  children: [
                    // النص
                    const Text(
                      'تُقدّم هذه البطاقة شهادة تقدير للمتطوّع، تُبيّن مستوى مساهمته وتُساعد في توثيق رتبته وسجل عمله التطوّعي',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        height: 1.45,
                        color: Colors.black87,
                        fontFamily: 'Lateef',
                      ),
                    ),
                    const SizedBox(height: 5),
                    // المستويات
                    Center(
                      child:Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          buildLevel('متطوّع مشارك', chipGray),
                          buildLevel('متطوّع مبادر', chipOrange),
                          buildLevel('متطوّع متمكّن', chipGreen),
                          buildLevel('متطوّع مؤثر', chipBlue),
                          buildLevel('متطوع رائد', chipYellow),
                        ],
                      ),
                    ),
                    Divider(
                      thickness: 1,
                      color: Colors.grey.shade200,
                    ),
                    // النص السفلي
                    const Text(
                      'بادر .. طريقك إلى الفرص التطوعية',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Color.fromARGB(255,12, 166, 92),
                        fontFamily: 'Lateef',
                      ),
                    ),
                    SizedBox(height: 6,),
                    const Text(
                      'www.bader.org',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        color: Color.fromARGB(255, 148, 148, 148),
                        fontFamily: 'Lateef',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildLevel(String title, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 70,
            height: 50,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.white, width: 5),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05), // خفيف جدًا
                  blurRadius: 1,   // نعومة الظل
                  spreadRadius: 1, // يخليه قريب من البوردر
                  offset: const Offset(0, 0), // بدون اتجاه (يحيط بالعنصر)
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.black87,
              fontFamily: 'Lateef',
            ),
          ),
        ],
      ),
    );
  }
}