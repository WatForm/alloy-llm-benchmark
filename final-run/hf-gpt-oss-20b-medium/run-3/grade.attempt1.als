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

pred canGrade(p: Person, a: Assignment) {
    let c = a.associated_with |
        (p in c.assistant_for or p = c.instructor_of)
}

fact gradeConstraint {
    all p: Person, a: Assignment |
        canGrade(p,a) implies (p notin a.assigned_to)
}