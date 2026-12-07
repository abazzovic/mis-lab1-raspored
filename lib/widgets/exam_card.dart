import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final VoidCallback onTap;

  const ExamCard({
    super.key,
    required this.exam,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool isPast = exam.isPast;

    // Различни бои за поминати (сива/неутрална) и идни (сина/активна) испити
    final Color cardColor = isPast ? Colors.grey.shade200 : Colors.blue.shade50;
    final Color accentColor = isPast ? Colors.grey.shade600 : Colors.blue.shade800;

    return Card(
      color: cardColor,
      elevation: isPast ? 1 : 3,
      margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: isPast ? Colors.grey.shade400 : Colors.blue.shade300,
          width: 1,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      exam.subjectName,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: isPast ? Colors.grey.shade700 : Colors.black87,
                        decoration: isPast ? TextDecoration.lineThrough : null,
                      ),
                    ),
                  ),
                  Icon(
                    isPast ? Icons.check_circle_outline : Icons.schedule,
                    color: accentColor,
                    size: 20,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Icon(Icons.calendar_today, size: 16, color: accentColor),
                  const SizedBox(width: 6),
                  Text(
                    exam.formattedDate,
                    style: TextStyle(color: Colors.grey.shade800),
                  ),
                  const SizedBox(width: 18),
                  Icon(Icons.access_time, size: 16, color: accentColor),
                  const SizedBox(width: 6),
                  Text(
                    exam.formattedTime,
                    style: TextStyle(color: Colors.grey.shade800),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.location_on, size: 16, color: accentColor),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      exam.rooms.join(', '),
                      style: TextStyle(color: Colors.grey.shade800),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}