# SchoolSaaS Teacher

Attendance, homework, exams, marks & lesson planning

- **Package**: `school_saas_teacher`
- **Allowed Roles**: `teacher, principal, staff`
- **Shared Core**: `../packages/school_core`
- **Backend API**: `SchoolWeb_Api` (configured via `.env` → `API_BASE_URL`)

## Included Modules
- **Attendance** — Student attendance (`ApiEndpoints.studentAttendance`)
- **Homework** — Assignments & homework (`ApiEndpoints.assignments`)
- **Online Exams** — Exam schedules & quizzes (`ApiEndpoints.exams`)
- **Marks Entry** — Enter & review marks (`ApiEndpoints.examResults`)
- **Performance** — Student performance insights (`ApiEndpoints.studentPerformance`)
- **Lesson Plans** — Lesson planning & subjects (`ApiEndpoints.subjects`)

## Run Commands
```bash
flutter create --platforms=android,ios .
flutter pub get
flutter run
```
