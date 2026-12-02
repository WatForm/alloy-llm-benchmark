abstract sig Person {}

sig Student, Professor extends Person {}

sig Class {
  assistant_for: set Student,
  instructor_of: one Professor
}

sig Assignment {
  associated_with: one Class,
  assigned_to: some Student
}

fact PersonPartition {
  Person = Student + Professor
  no Student & Professor
}

pred canGrade[p: Person, a: Assignment] {
  (p in Student and p in a.associated_with.assistant_for) or
  (p in Professor and p = a.associated_with.instructor_of)
}

fact GradingRule {
  all p: Person, a: Assignment |
    canGrade[p, a] implies p not in a.assigned_to
}