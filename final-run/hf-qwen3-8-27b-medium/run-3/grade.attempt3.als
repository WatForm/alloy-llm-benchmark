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

assert gradingConstraint { all p: Person, a: Assignment | ((p in a.associated_with.assistant_for) || (p = a.associated_with.instructor_of)) => p !in a.assigned_to }