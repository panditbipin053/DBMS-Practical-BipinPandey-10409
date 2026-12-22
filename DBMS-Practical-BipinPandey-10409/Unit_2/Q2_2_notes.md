# Q2.2 Keys

| Table | Candidate keys | Primary key | Foreign keys |
|---|---|---|---|
| student | student_id, email | student_id | none |
| subject | subject_id, subject_name | subject_id | none |
| exam | exam_id | exam_id | subject_id |
| question | question_id | question_id | exam_id |
| student_response | (student_id, question_id) | (student_id, question_id) | student_id, question_id |

The four failing statements at the end of the script are rejected by primary key, NOT NULL, foreign key and CHECK constraints.
