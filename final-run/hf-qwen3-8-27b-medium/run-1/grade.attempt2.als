sig Person {}
sig Student extends Person {}
sig Professor extends Person {}

fact {
    Student + Professor = Person
    Student & Professor = none
}

sig Class {
    assistant_for: Student,
    instructor_of: one Professor
}

sig Assignment {
    associated_with: one Class,
    assigned_to: some Student
}

fact {
    all p: Person, a: Assignment:
        (p in a.associated_with.assistant_for or p in a.associated_with.instructor_of) => p not in a.assigned_to
}