abstract sig Person {
}

sig Student extends Person {
}

sig Professor extends Person {
}

sig Class {
    assistant_for: set Student,
    instructor_of: Professor
}

sig Assignment {
    associated_with: Class,
    assigned_to: set Student
}

pred can_grade(p: Person, a: Assignment) {
    (p in a.associated_with.assistant_for) or 
    (p = a.associated_with.instructor_of)
}

pred not_assigned_to(p: Person, a: Assignment) {
    !(p in a.assigned_to)
}

fact grading_rules {
    all p: Person, a: Assignment | can_grade(p, a) implies not_assigned_to(p, a)
}