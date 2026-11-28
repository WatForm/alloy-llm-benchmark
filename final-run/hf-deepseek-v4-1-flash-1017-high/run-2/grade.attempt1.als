abstract sig Person {}

sig Student extends Person {}

sig Professor extends Person {}

sig Class {
  assistant_for: set Student,
  instructor_of: one Professor
}

sig Assignment {
  associated_with: one Class,
  assigned_to: some Student
}

fact noAssignedGraders {
  all p: Person, a: Assignment |
    let c = a.associated_with |
      (p in c.assistant_for or p in c.instructor_of) implies p not in a.assigned_to
}