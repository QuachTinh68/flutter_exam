import 'package:flutter/material.dart';
import 'dart:math';
import 'package:flutter_application_1/widgets/base_scaffold.dart';

// Painter for circular pattern background
class _CircularPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.05)
      ..style = PaintingStyle.fill;

    // Draw subtle circular patterns
    for (int i = 0; i < 5; i++) {
      for (int j = 0; j < 3; j++) {
        canvas.drawCircle(
          Offset(
            size.width * 0.2 * (i + 1),
            size.height * 0.3 * (j + 1),
          ),
          30,
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class CourseCard extends StatelessWidget {
  final String title;
  final String courseCode;
  final int studentCount;
  final Color backgroundColor;
  final List<Widget> decorativeIcons;

  const CourseCard({
    super.key,
    required this.title,
    required this.courseCode,
    required this.studentCount,
    required this.backgroundColor,
    this.decorativeIcons = const [],
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      height: 140,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Decorative background pattern
          Positioned.fill(
            child: CustomPaint(
              painter: _CircularPatternPainter(),
            ),
          ),
          // Decorative icons
          ...decorativeIcons,
          // Content
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.more_horiz,
                        color: Colors.white,
                      ),
                      onPressed: () {
                        // Handle menu action
                      },
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      courseCode,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '$studentCount học viên',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CourseList extends StatelessWidget {
  const CourseList({super.key});

  // Hàm tạo màu nền random
  Color _getRandomColor() {
    final random = Random();
    // Tạo màu với độ sáng vừa phải để chữ trắng vẫn đọc được
    return Color.fromRGBO(
      random.nextInt(100) + 50,   // R: 50-150
      random.nextInt(100) + 50,   // G: 50-150
      random.nextInt(100) + 50,   // B: 50-150
      1.0,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 8),
      children: [
        CourseCard(
          title: 'XML và ứng dụng - Nhóm 1',
          courseCode: '2025-2026.1.TIN4583.001',
          studentCount: 58,
          backgroundColor: _getRandomColor(),
          decorativeIcons: [
            Positioned(
              right: 20,
              top: 20,
              child: Icon(
                Icons.emoji_events,
                color: Colors.amber.shade300,
                size: 40,
              ),
            ),
            Positioned(
              right: 60,
              top: 50,
              child: Icon(
                Icons.school,
                color: Colors.white.withOpacity(0.7),
                size: 35,
              ),
            ),
            Positioned(
              right: 30,
              bottom: 30,
              child: Icon(
                Icons.attach_file,
                color: Colors.grey.shade600,
                size: 30,
              ),
            ),
          ],
        ),
        CourseCard(
          title: 'XML và ứng dụng - Nhóm 2',
          courseCode: '2025-2026.1.TIN4403.006',
          studentCount: 55,
          backgroundColor: _getRandomColor(),
          decorativeIcons: [
            Positioned(
              right: 30,
              top: 30,
              child: Container(
                width: 35,
                height: 45,
                decoration: BoxDecoration(
                  color: Colors.orange.shade400,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 20,
                      height: 2,
                      color: Colors.white,
                    ),
                    const SizedBox(height: 2),
                    Container(
                      width: 20,
                      height: 2,
                      color: Colors.white,
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              right: 70,
              top: 50,
              child: Container(
                width: 25,
                height: 25,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.pink.shade300, width: 2),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              right: 40,
              bottom: 35,
              child: Stack(
                children: [
                  Icon(
                    Icons.description,
                    color: Colors.white.withOpacity(0.6),
                    size: 30,
                  ),
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Icon(
                      Icons.attach_file,
                      color: Colors.grey.shade400,
                      size: 18,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        CourseCard(
          title: 'XML và ứng dụng - Nhóm 3',
          courseCode: '2025-2026.1.TIN4403.005',
          studentCount: 52,
          backgroundColor: _getRandomColor(),
          decorativeIcons: [
            Positioned(
              right: 30,
              top: 30,
              child: Container(
                width: 35,
                height: 45,
                decoration: BoxDecoration(
                  color: Colors.orange.shade400,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 20,
                      height: 2,
                      color: Colors.white,
                    ),
                    const SizedBox(height: 2),
                    Container(
                      width: 20,
                      height: 2,
                      color: Colors.white,
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              right: 70,
              top: 50,
              child: Container(
                width: 25,
                height: 25,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.pink.shade300, width: 2),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              right: 40,
              bottom: 35,
              child: Stack(
                children: [
                  Icon(
                    Icons.description,
                    color: Colors.white.withOpacity(0.6),
                    size: 30,
                  ),
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Icon(
                      Icons.attach_file,
                      color: Colors.grey.shade400,
                      size: 18,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        CourseCard(
          title: 'XML và ứng dụng - Nhóm 4',
          courseCode: '2025-2026.1.TIN4403.004',
          studentCount: 50,
          backgroundColor: _getRandomColor(),
          decorativeIcons: [
            Positioned(
              right: 25,
              top: 25,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E40AF),
                      shape: BoxShape.circle,
                    ),
                  ),
                  Icon(
                    Icons.school,
                    color: Colors.amber.shade300,
                    size: 30,
                  ),
                ],
              ),
            ),
          ],
        ),
        CourseCard(
          title: 'XML và ứng dụng - Nhóm 5',
          courseCode: '2025-2026.1.TIN4403.003',
          studentCount: 52,
          backgroundColor: _getRandomColor(),
          decorativeIcons: [
            Positioned(
              right: 20,
              top: 20,
              child: Icon(
                Icons.emoji_events,
                color: Colors.amber.shade300,
                size: 40,
              ),
            ),
            Positioned(
              right: 60,
              top: 50,
              child: Icon(
                Icons.school,
                color: Colors.white.withOpacity(0.7),
                size: 35,
              ),
            ),
            Positioned(
              right: 30,
              bottom: 30,
              child: Icon(
                Icons.attach_file,
                color: Colors.grey.shade600,
                size: 30,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// Wrapper widget để dùng như một màn hình hoàn chỉnh
class ClassRoomPage extends StatelessWidget {
  const ClassRoomPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseScaffold(
      title: 'Lớp học của tôi',
      body: const CourseList(),
    );
  }
}
