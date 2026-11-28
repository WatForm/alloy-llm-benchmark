abstract sig Person {}

sig Student extends Person {}

sig Professor extends Person {}

sig Class {
    assistant_for: set Student,
    instructor_of: Professor
}

sig Assignment {
    associated_with: Class,
    assigned_to: set Student
}

fact {
    all c: Class | #c.assistant_for >= 0
    all a: Assignment | (one a.associated_with) and (#a.assigned_to >= 1)
}

fun can_grade(p: Person, a: Assignment): Bool {
    p in a.associated_with.instructor_of or p in a.associated_with.assistant_for
}

fact {
    all p: Person, a: Assignment | can_grade(p, a) implies (p not in a.assigned_to)
}