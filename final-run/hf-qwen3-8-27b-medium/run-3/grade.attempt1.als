sig Person {}
sig Student extends Person {}
sig Professor extends Person {}

fact { Person = Student + Professor }

sig Class {
    assistant_for: set Student,
    instructor_of: one Professor
}

sig Assignment {
    associated_with: one Class,
    assigned_to: some Student
}

fact { Person & Class = none && Person & Assignment = none && Class & Assignment = none }

fun canGrade(p: Person, a: Assignment): Bool =
    (p in a.associated_with.assistant_for) || (p = a.associated_with.instructor_of)

assert gradingConstraint: all p: Person, a: Assignment |
    canGrade(p, a) => p !in a.assigned_to