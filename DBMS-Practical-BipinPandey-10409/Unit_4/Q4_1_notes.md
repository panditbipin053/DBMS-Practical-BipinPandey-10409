# Q4.1 Functional dependencies

- Student_ID → Student_Name, Dept_ID
- Dept_ID → Dept_Name
- Course_ID → Course_Name, Faculty_ID (assumption: one faculty per course)
- Faculty_ID → Faculty_Name
- Student_ID, Course_ID → Grade

## Closures
- {Student_ID}+ = {Student_ID, Student_Name, Dept_ID, Dept_Name}
- {Course_ID}+ = {Course_ID, Course_Name, Faculty_ID, Faculty_Name}
- {Student_ID, Course_ID}+ = all 9 attributes

**Candidate key:** (Student_ID, Course_ID). Neither attribute appears on any right side, so both must be in every key. It is the only candidate key and is chosen as primary key. Any superset, such as (Student_ID, Course_ID, Grade), is a super key.

**Partial dependencies:** those on Student_ID alone or Course_ID alone.
**Transitive dependencies:** Student_ID → Dept_ID → Dept_Name and Course_ID → Faculty_ID → Faculty_Name.
