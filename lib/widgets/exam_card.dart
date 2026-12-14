import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final VoidCallback onTap;

  const ExamCard({super.key, required this.exam, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final past = exam.dateTime.isBefore(DateTime.now());

    return Card(
      color: past ? const Color(0xFFE8F5E9) : const Color(0xFFA5D6A7),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(exam.name, style: Theme.of(context).textTheme.titleMedium),
              _infoRow(Icons.calendar_today, _formatDate(exam.dateTime)),
              _infoRow(Icons.access_time, _formatTime(exam.dateTime)),
              _infoRow(Icons.meeting_room, exam.classrooms.join(', ')),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _infoRow(IconData icon, String text) {
  return Row(
    children: [
      Icon(icon),
      const SizedBox(width: 8),
      Expanded(child: Text(text)),
    ],
  );
}

String _formatDate(DateTime dateTime) {
  return '${dateTime.day.toString().padLeft(2, '0')}.'
      '${dateTime.month.toString().padLeft(2, '0')}.'
      '${dateTime.year}';
}

String _formatTime(DateTime dateTime) {
  return '${dateTime.hour.toString().padLeft(2, '0')}:'
      '${dateTime.minute.toString().padLeft(2, '0')}';
}
