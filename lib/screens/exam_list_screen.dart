import 'package:material_ui/material_ui.dart';

import '../data/exam_data.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';
import 'exam_detail_screen.dart';

class ExamListScreen extends StatelessWidget {
  const ExamListScreen({super.key});

  static const String indexNumber = '233008';

  @override
  Widget build(BuildContext context) {
    final sortedExams = List<Exam>.of(exams)
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(title: const Text('Распоред за испити - $indexNumber')),
      body: SafeArea(
        child: ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: sortedExams.length,
          itemBuilder: (context, index) {
            final exam = sortedExams[index];

            return ExamCard(
              exam: exam,
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (context) => ExamDetailScreen(exam: exam),
                  ),
                );
              },
            );
          },
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Вкупно испити:'),
              const SizedBox(width: 8),
              Badge(label: Text('${sortedExams.length}')),
            ],
          ),
        ),
      ),
    );
  }
}
