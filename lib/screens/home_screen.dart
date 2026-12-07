import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';
import 'exam_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  final String studentIndex;

  const HomeScreen({
    super.key,
    required this.studentIndex,
  });

  List<Exam> _getSortedExams() {
    final List<Exam> exams = [
      Exam(
        subjectName: 'Мобилни информациски системи',
        dateTime: DateTime(2026, 12, 18, 9, 0),
        rooms: ['Лаб 215', 'Лаб 138'],
      ),
      Exam(
        subjectName: 'Веб програмирање',
        dateTime: DateTime(2026, 11, 25, 10, 30),
        rooms: ['Лаб 2', 'Лаб 3'],
      ),
      Exam(
        subjectName: 'Бази на податоци',
        dateTime: DateTime(2026, 12, 22, 12, 0),
        rooms: ['АМФ ФИНКИ', 'Лаб 117'],
      ),
      Exam(
        subjectName: 'Алгоритми и податочни структури',
        dateTime: DateTime(2026, 11, 18, 8, 30),
        rooms: ['Лаб 12', 'Лаб 13'],
      ),
      Exam(
        subjectName: 'Оперативни системи',
        dateTime: DateTime(2026, 12, 12, 14, 0),
        rooms: ['Лаб 200АБ'],
      ),
      Exam(
        subjectName: 'Компјутерски мрежи и безбедност',
        dateTime: DateTime(2027, 1, 14, 9, 30),
        rooms: ['Лаб 215'],
      ),
      Exam(
        subjectName: 'Вештачка интелигенција',
        dateTime: DateTime(2027, 1, 19, 11, 0),
        rooms: ['АМФ МФ', 'Лаб 138'],
      ),
      Exam(
        subjectName: 'Софтверско инженерство',
        dateTime: DateTime(2026, 12, 1, 13, 0),
        rooms: ['Барака 2.2'],
      ),
      Exam(
        subjectName: 'Дискретна математика',
        dateTime: DateTime(2027, 1, 23, 10, 0),
        rooms: ['АМФ ТМФ'],
      ),
      Exam(
        subjectName: 'Објектно ориентирано програмирање',
        dateTime: DateTime(2026, 12, 29, 15, 0),
        rooms: ['Лаб 2', 'Лаб 12', 'Лаб 13'],
      ),
    ];

    exams.sort((a, b) => a.dateTime.compareTo(b.dateTime));
    return exams;
  }

  @override
  Widget build(BuildContext context) {
    final List<Exam> sortedExams = _getSortedExams();

    return Scaffold(
      appBar: AppBar(
        title: Text('Распоред за испити - $studentIndex'),
        backgroundColor: Colors.blue.shade700,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.only(top: 10, bottom: 16),
        itemCount: sortedExams.length,
        itemBuilder: (context, index) {
          final exam = sortedExams[index];
          return ExamCard(
            exam: exam,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ExamDetailScreen(exam: exam),
                ),
              );
            },
          );
        },
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 6,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.blue.shade700,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.school, color: Colors.white, size: 18),
                  const SizedBox(width: 8),
                  Text(
                    'Вкупно испити: ${sortedExams.length}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}