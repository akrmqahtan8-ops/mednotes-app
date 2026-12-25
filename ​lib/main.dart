import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MedNotesApp());
}

class MedNotesApp extends StatelessWidget {
  const MedNotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MedNotes',
      debugShowCheckedModeBanner: false,
      locale: const Locale('ar'),
      supportedLocales: const [
        Locale('ar'),
        Locale('fr'),
        Locale('en'),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF0E7C7B),
        scaffoldBackgroundColor: const Color(0xFFF6F9F9),
      ),
      home: const HomePlaceholderScreen(),
    );
  }
}

class HomePlaceholderScreen extends StatelessWidget {
  const HomePlaceholderScreen({super.key});

  static const List> sections = [
    {'ar': 'الأمراض', 'en': 'Diseases', 'fr': 'Maladies'},
    {'ar': 'الأعراض', 'en': 'Symptoms', 'fr': 'Symptômes'},
    {'ar': 'الحالات السريرية', 'en': 'Clinical Cases', 'fr': 'Cas cliniques'},
    {'ar': 'التشخيصات', 'en': 'Diagnosis', 'fr': 'Diagnostics'},
    {'ar': 'العلاجات', 'en': 'Treatments', 'fr': 'Traitements'},
    {'ar': 'الملاحظات الطبية', 'en': 'Medical Notes', 'fr': 'Notes médicales'},
    {'ar': 'المراجعة', 'en': 'Revision', 'fr': 'Révision'},
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('MedNotes — مرجع الطالب الطبي'),
          centerTitle: true,
        ),
        body: Column(
          children: [
            Container(
              width: double.infinity,
              margin: const EdgeInsets.all(12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF4E5),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE6A15C)),
              ),
              child: const Text(
                'تنبيه تعليمي: هذا التطبيق مخصص لتنظيم الملاحظات والمراجعة لطلاب الطب، ولا يُعد بديلاً عن الطبيب أو أداة تشخيص وعلاج لمرضى حقيقيين.',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
              ),
            ),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 1.15,
                ),
                itemCount: sections.length,
                itemBuilder: (context, index) {
                  final item = sections[index];
                  return Card(
                    elevation: 1.5,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            item['ar']!,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '${item['en']} • ${item['fr']}',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[700],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
