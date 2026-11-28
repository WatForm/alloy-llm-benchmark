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

fact GradingRule {
  all p: Person, a: Assignment |
    (p in a.associated_with.assistant_for or p = a.associated_with.instructor_of) implies
      p not in a.assigned_to
}