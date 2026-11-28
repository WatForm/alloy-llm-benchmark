sig Person {}
sig Class {}
sig Assignment {}

sig Student extends Person {}
sig Professor extends Person {}

fact { Person = Student + Professor }
fact { Student & Professor = none }

sig assistant_for: Class -> Student {}
sig instructor_of: Class -> Professor {}
sig associated_with: Assignment -> Class {}
sig assigned_to: Assignment -> Student {}

fact { all c: Class | one p: Professor | c in instructor_of: p }
fact { all a: Assignment | one c: Class | a in associated_with: c }
fact { all a: Assignment | some s: Student | a in assigned_to: s }

fact {
    all p: Person, a: Assignment |
        ((p in a.associated_with.assistant_for) or (p in a.associated_with.instructor_of))
        =>
        p !in a.assigned_to
}