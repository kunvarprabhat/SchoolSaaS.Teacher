import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_saas_teacher/core/school_core/school_core.dart';

class AppDashboardScreen extends ConsumerWidget {
  final Color brandColor;
  final void Function(int moduleIndex) onOpenModule;

  const AppDashboardScreen({
    super.key,
    required this.brandColor,
    required this.onOpenModule,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(authProvider).session;
    final name = session?.fullName ?? 'User';

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [brandColor, brandColor.withValues(alpha: 0.78)],
            ),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome, $name',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Attendance, homework, exams, marks & lesson planning',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.9),
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.32,
          children: [
          KpiCard(label: 'Attendance', value: 'Daily', icon: Icons.fact_check_rounded, color: brandColor, subtitle: 'Mark Now'),
          KpiCard(label: 'Homework', value: 'Tasks', icon: Icons.assignment_rounded, color: brandColor, subtitle: 'Assigned'),
          KpiCard(label: 'Exams', value: 'Online', icon: Icons.quiz_rounded, color: brandColor, subtitle: 'Schedules'),
          KpiCard(label: 'Marks', value: 'Entry', icon: Icons.grade_rounded, color: brandColor, subtitle: 'Grading'),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          'Modules',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 8),
        ModuleTile(title: 'Attendance', subtitle: 'Student attendance', icon: Icons.fact_check_rounded, color: brandColor, onTap: () => onOpenModule(0)),
        ModuleTile(title: 'Homework', subtitle: 'Assignments & homework', icon: Icons.assignment_rounded, color: brandColor, onTap: () => onOpenModule(1)),
        ModuleTile(title: 'Online Exams', subtitle: 'Exam schedules & quizzes', icon: Icons.quiz_rounded, color: brandColor, onTap: () => onOpenModule(2)),
        ModuleTile(title: 'Marks Entry', subtitle: 'Enter & review marks', icon: Icons.grade_rounded, color: brandColor, onTap: () => onOpenModule(3)),
        ModuleTile(title: 'Performance', subtitle: 'Student performance insights', icon: Icons.insights_rounded, color: brandColor, onTap: () => onOpenModule(4)),
        ModuleTile(title: 'Lesson Plans', subtitle: 'Lesson planning & subjects', icon: Icons.menu_book_rounded, color: brandColor, onTap: () => onOpenModule(5)),
      ],
    );
  }
}
