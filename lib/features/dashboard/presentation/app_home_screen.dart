import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:school_saas_teacher/core/school_core/school_core.dart';
import 'dashboard_screen.dart';

class AppHomeScreen extends StatefulWidget {
  final Color brandColor;

  const AppHomeScreen({super.key, required this.brandColor});

  @override
  State<AppHomeScreen> createState() => _AppHomeScreenState();
}

class _AppHomeScreenState extends State<AppHomeScreen> {
  static const List<CrudModuleConfig> _modules = [
    CrudModuleConfig(
      title: 'Attendance',
      endpoint: ApiEndpoints.studentAttendance,
      icon: Icons.fact_check_rounded,
      primaryField: 'studentName',
      secondaryFields: ['date', 'status'],
      createEndpoint: ApiEndpoints.markAttendance,
      formFields: [
        CrudFieldSpec(key: 'classId', label: 'Class ID', type: CrudFieldType.number),
        CrudFieldSpec(key: 'sectionId', label: 'Section ID', type: CrudFieldType.number),
        CrudFieldSpec(key: 'attendanceDate', label: 'Date', type: CrudFieldType.date),
        CrudFieldSpec(key: 'status', label: 'Default Status', type: CrudFieldType.dropdown, options: ['Present', 'Absent', 'Late']),
      ],
    ),
    CrudModuleConfig(
      title: 'Homework',
      endpoint: ApiEndpoints.assignments,
      icon: Icons.assignment_rounded,
      primaryField: 'title',
      secondaryFields: ['subjectName', 'dueDate', 'status'],
      createEndpoint: ApiEndpoints.createAssignment,
      formFields: [
        CrudFieldSpec(key: 'classId', label: 'Class ID', type: CrudFieldType.number),
        CrudFieldSpec(key: 'sectionId', label: 'Section ID', type: CrudFieldType.number),
        CrudFieldSpec(key: 'teacherId', label: 'Teacher ID', type: CrudFieldType.number),
      ],
    ),
    CrudModuleConfig(
      title: 'Online Exams',
      endpoint: ApiEndpoints.exams,
      icon: Icons.quiz_rounded,
      primaryField: 'examName',
      secondaryFields: ['className', 'examDate'],
      idField: 'examId',
      createEndpoint: '/api/Exam',
      updateEndpoint: '/api/Exam',
      deleteEndpoint: '/api/Exam',
      formFields: [
        CrudFieldSpec(key: 'examName', label: 'Exam Name'),
        CrudFieldSpec(key: 'startDate', label: 'Start Date', type: CrudFieldType.date),
        CrudFieldSpec(key: 'endDate', label: 'End Date', type: CrudFieldType.date),
        CrudFieldSpec(key: 'description', label: 'Description', type: CrudFieldType.multiline, required: false),
      ],
    ),
    CrudModuleConfig(
      title: 'Marks Entry',
      endpoint: ApiEndpoints.examResults,
      icon: Icons.grade_rounded,
      primaryField: 'studentName',
      secondaryFields: ['subjectName', 'marksObtained'],
    ),
    CrudModuleConfig(
      title: 'Performance',
      endpoint: ApiEndpoints.studentPerformance,
      icon: Icons.insights_rounded,
      primaryField: 'studentName',
      secondaryFields: ['averageScore', 'grade'],
    ),
    CrudModuleConfig(
      title: 'Lesson Plans',
      endpoint: ApiEndpoints.aiLessonPlan,
      icon: Icons.menu_book_rounded,
      primaryField: 'title',
      secondaryFields: ['subjectName', 'className'],
      idField: 'id',
      createEndpoint: '/api/AiLessonPlan/Create',
      updateEndpoint: '/api/AiLessonPlan/Update',
      deleteEndpoint: '/api/AiLessonPlan/Delete',
      formFields: [
        CrudFieldSpec(key: 'title', label: 'Topic / Title'),
        CrudFieldSpec(key: 'subject', label: 'Subject'),
        CrudFieldSpec(key: 'objectives', label: 'Learning Objectives', type: CrudFieldType.multiline, required: false),
      ],
    ),
    CrudModuleConfig(
      title: 'Timetable',
      endpoint: '/api/Timetable',
      icon: Icons.schedule_rounded,
      primaryField: 'subjectName',
      secondaryFields: ['className', 'dayOfWeek', 'startTime'],
    ),
    CrudModuleConfig(
      title: 'Substitution',
      endpoint: '/api/TeacherSubstitution/workspace',
      icon: Icons.swap_calls_rounded,
      primaryField: 'teacherName',
      secondaryFields: ['className', 'subjectName', 'status'],
    ),
    CrudModuleConfig(
      title: 'Question Bank',
      endpoint: '/api/QuestionBank',
      icon: Icons.help_center_rounded,
      primaryField: 'questionText',
      secondaryFields: ['subjectName', 'difficultyLevel', 'marks'],
      idField: 'id',
      createEndpoint: '/api/QuestionBank',
      updateEndpoint: '/api/QuestionBank',
      deleteEndpoint: '/api/QuestionBank',
      formFields: [
        CrudFieldSpec(key: 'questionText', label: 'Question Text', type: CrudFieldType.multiline),
        CrudFieldSpec(key: 'questionType', label: 'Type', type: CrudFieldType.dropdown, options: ['MCQ', 'ShortAnswer', 'LongAnswer', 'TrueFalse']),
        CrudFieldSpec(key: 'difficultyLevel', label: 'Difficulty', type: CrudFieldType.dropdown, options: ['Easy', 'Medium', 'Hard']),
        CrudFieldSpec(key: 'marks', label: 'Marks', type: CrudFieldType.number),
      ],
    ),
    CrudModuleConfig(
      title: 'LMS Courses',
      endpoint: '/api/LmsEnterprise/courses',
      icon: Icons.cast_for_education_rounded,
      primaryField: 'courseName',
      secondaryFields: ['programType', 'instructorName', 'status'],
      createEndpoint: '/api/LmsEnterprise/courses',
      formFields: [
        CrudFieldSpec(key: 'courseName', label: 'Course Name'),
        CrudFieldSpec(key: 'programType', label: 'Program Type', required: false),
        CrudFieldSpec(key: 'description', label: 'Description', type: CrudFieldType.multiline, required: false),
      ],
    ),
    CrudModuleConfig(
      title: 'LMS Announcements',
      endpoint: '/api/LmsAnnouncement/GetAll',
      icon: Icons.campaign_rounded,
      primaryField: 'title',
      secondaryFields: ['message', 'createdDate'],
      idField: 'id',
      createEndpoint: '/api/LmsAnnouncement/Create',
      deleteEndpoint: '/api/LmsAnnouncement',
      formFields: [
        CrudFieldSpec(key: 'title', label: 'Title'),
        CrudFieldSpec(key: 'message', label: 'Announcement', type: CrudFieldType.multiline),
      ],
    ),
    CrudModuleConfig(
      title: 'Leave Requests',
      endpoint: '/api/LeaveRequest',
      icon: Icons.event_busy_rounded,
      primaryField: 'leaveTypeName',
      secondaryFields: ['fromDate', 'toDate', 'status'],
      idField: 'id',
      createEndpoint: '/api/LeaveRequest',
      formFields: [
        CrudFieldSpec(key: 'leaveTypeId', label: 'Leave Type ID', type: CrudFieldType.number),
        CrudFieldSpec(key: 'fromDate', label: 'From Date (YYYY-MM-DD)', type: CrudFieldType.date),
        CrudFieldSpec(key: 'toDate', label: 'To Date (YYYY-MM-DD)', type: CrudFieldType.date),
        CrudFieldSpec(key: 'reason', label: 'Reason', type: CrudFieldType.multiline),
      ],
    ),
    CrudModuleConfig(
      title: 'Online Classes',
      endpoint: '/api/OnlineClassAttendance/GetAll',
      icon: Icons.video_camera_front_rounded,
      primaryField: 'studentName',
      secondaryFields: ['sessionTitle', 'joinTime', 'status'],
    ),
    CrudModuleConfig(
      title: 'At-Risk Students',
      endpoint: '/api/AiStudentPerformance/at-risk-students',
      icon: Icons.warning_amber_rounded,
      primaryField: 'studentName',
      secondaryFields: ['riskLevel', 'attendancePercentage', 'averageScore'],
    ),
  ];

  void _openModule(int index) {
    final mod = _modules[index];
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => Scaffold(
          appBar: AppBar(title: Text(mod.title)),
          body: ApiListView.fromConfig(mod, color: widget.brandColor),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final brandColor = widget.brandColor;
    return RoleShell(
      title: 'SchoolSaaS Teacher',
      brandColor: brandColor,
      onLogout: () => context.go('/login'),
      tabs: [
        RoleShellTab(
          label: 'Home',
          icon: Icons.dashboard_rounded,
          page: AppDashboardScreen(brandColor: brandColor, onOpenModule: _openModule),
        ),
        ..._modules.take(3).map(
              (m) => RoleShellTab(
                label: m.title,
                icon: m.icon,
                page: ApiListView.fromConfig(m, color: brandColor),
              ),
            ),
      ],
    );
  }
}
