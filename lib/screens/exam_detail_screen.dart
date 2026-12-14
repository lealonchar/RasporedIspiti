import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailScreen({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(exam.name)),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.calendar_today),
            title: const Text('Датум'),
            subtitle: Text(_formatDate(exam.dateTime)),
          ),
          ListTile(
            leading: const Icon(Icons.access_time),
            title: const Text('Време'),
            subtitle: Text(_formatTime(exam.dateTime)),
          ),
          ListTile(
            leading: const Icon(Icons.meeting_room),
            title: const Text('Простории'),
            subtitle: Text(exam.classrooms.join(', ')),
          ),
          ListTile(
            leading: const Icon(Icons.hourglass_bottom),
            title: const Text('Преостанато време'),
            subtitle: Text(_remainingTime(exam.dateTime)),
          ),
        ],
      ),
    );
  }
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

String _remainingTime(DateTime examDateTime) {
  final now = DateTime.now();
  if (!examDateTime.isAfter(now)) {
    return 'Испитот е поминат';
  }

  final remaining = examDateTime.difference(now);
  return '${remaining.inDays} дена, ${remaining.inHours % 24} часа';
}
