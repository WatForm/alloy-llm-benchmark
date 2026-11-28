sig Person {}
sig Student extends Person {}
sig Professor extends Person {}

sig Class {
    assistant_for: Student,
    instructor_of: one Professor
}

sig Assignment {
    associated_with: one Class,
    assigned_to: some Student
}

fact {
    Student + Professor = Person
}

fact {
    all p: Person, a: Assignment: (p in a.associated_with.assistant_for or p in a.associated_with.instructor_of) => p not in a.assigned_to
}