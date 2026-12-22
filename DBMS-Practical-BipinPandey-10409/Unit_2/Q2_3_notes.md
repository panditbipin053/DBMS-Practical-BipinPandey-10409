# Q2.3 Relational algebra

1. π Student_ID, Name (STUDENT ⨝ σ Dept_Name='CS' (DEPARTMENT))
2. π Name (STUDENT ⨝ σ Course_ID='C1' (ENROLLMENT))
3. π Course_ID (COURSE) − π Course_ID (ENROLLMENT)
4. π Name (STUDENT ⨝ (π Student_ID, Course_ID (ENROLLMENT) ÷ π Course_ID (σ Dept_ID=1 (COURSE))))
5. π Student_ID (σ Course_ID='C1' (ENROLLMENT)) ∪ π Student_ID (σ Course_ID='C2' (ENROLLMENT))
