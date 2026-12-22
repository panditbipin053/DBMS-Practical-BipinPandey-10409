# Q1.1 University Database Blueprint

## Users
| User | Responsibilities | Required data |
|---|---|---|
| Administrator | Manage records, access, backup | All data |
| Faculty | Teach, give grades | Course rosters, grades |
| Student | Enroll, view results | Own profile, courses, grades |
| Examination cell | Conduct exams, publish results | Enrollments, grades |

## Three-schema architecture
```mermaid
flowchart TD
  A[Student view] --> C
  B[Faculty view] --> C
  D[Exam cell view] --> C
  C[Conceptual level: Department, Student, Course, Enrollment] --> I[Internal level: files, pages, indexes]
```

## Data independence
- **Logical:** the conceptual schema can change without changing external views. Example: adding `student.phone` does not affect `student_view`.
- **Physical:** storage can change without changing the conceptual schema. Example: adding an index on `student.name` needs no query change.
