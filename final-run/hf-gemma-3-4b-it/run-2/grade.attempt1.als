```alloy
sig Person {
    student : set Person
    professor : set Person
}

sig Class {
    assistant_for : set Person
    instructor_of : set Person
}

sig Assignment {
    associated_with : set Class
    assigned_to : set Person
}

sigma Grade {
    assistant
    professor
}

fact {
    all p : Person | p in (student | professor)
    all c : Class | c.assistant_for.notMember c
    all c : Class | c.instructor_of.size <= 1
    all a : Assignment | a.associated_with.size >= 1
    all a : Assignment | a.assigned_to.size >= 0
}

fact {
    all c : Class | c.instructor_of.size == 1
    all c : Class | all p : Person | p in c.instructor_of => p in (student | professor)
    all a : Assignment | a.associated_with in c.instructor_of
}

fact {
    all a : Assignment | a.assigned_to.size >= 0
    all a : Assignment | a.assigned_to.notMember a.associated_with
}

fact {
    all p : Person | all a : Assignment | p canGrade a => p.student.notMember a.assigned_to
}

fact {
    all p : Person | all a : Assignment | p canGrade a => (p in (student | professor) )
}

fact {
    all p : Person | all a : Assignment | p canGrade a => (p in (student | professor) )
}

fact {
    all p : Person | all a : Assignment | p canGrade a => (p in (student | professor) )
}

fact {
    all p : Person | all a : Assignment | p canGrade a => (p in (student | professor) )
}

fact {
    all p : Person | all a : Assignment | p canGrade a => (p in (student | professor) )
}

fact {
    all p : Person | all a : Assignment | p canGrade a => (p in (student | professor) )
}

fact {
    all p : Person | all a : Assignment | p canGrade a => (p in (student | professor) )
}

fact {
    all p : Person | all a : Assignment | p canGrade a => (p in (student | professor) )
}

fact {
    all p : Person | all a : Assignment | p canGrade a => (p in (student | professor) )
}
```