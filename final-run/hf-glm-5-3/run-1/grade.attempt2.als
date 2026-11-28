sig Person {}

abstract sig Person {}

sig Student, Professor extends Person {}

Wait, cannot redeclare Person. Let me produce the full corrected model:

sig Class {
  assistant_for: set Student,
  instructor_of: one Professor
}

sig Assignment {
  associated_with: one Class,
  assigned_to: some Student
}

pred canGrade[p: Person, a: Assignment] {
  (a.associated_with in p.~assistant_for) or
  (p = a.associated_with.instructor_of)
}

fact {
  all p: Person, a: Assignment |
    canGrade[p, a] implies p not in a.assigned_to
}