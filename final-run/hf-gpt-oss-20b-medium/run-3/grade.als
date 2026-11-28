sig Person {}

sig Student extends Person {}
sig Professor extends Person {}

sig Class {
    assistant_for: set Student,
    instructor_of: one Professor
}

sig Assignment {
    associated_with: one Class,
    assigned_to: set Student
}

fact personCoverage {
    all p: Person | p in Student or p in Professor
}

fact assignmentNonEmpty {
    all a: Assignment | some a.assigned_to
}

pred canGrade[p: Person, a: Assignment] {
    p in a.associated_with.assistant_for or
    p = a.associated_with.instructor_of
}

fact gradeConstraint {
    all p: Person, a: Assignment |
        canGrade[p, a] implies !(p in a.assigned_to)
}