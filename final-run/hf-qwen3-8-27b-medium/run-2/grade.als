sig Person {}
sig Class {
    assistant_for: Student,
    instructor_of: Professor
}
sig Assignment {
    associated_with: Class,
    assigned_to: Student
}

sig Student extends Person {}
sig Professor extends Person {}

fact { Person = Student + Professor }
fact { Person & Class = none }
fact { Person & Assignment = none }
fact { Class & Assignment = none }

fact { all c: Class | one c.instructor_of }
fact { all a: Assignment | one a.associated_with }
fact { all a: Assignment | some a.assigned_to }

fact {
    all p: Person, a: Assignment |
        ((p in a.associated_with.assistant_for) or (p in a.associated_with.instructor_of))
        =>
        p !in a.assigned_to
}