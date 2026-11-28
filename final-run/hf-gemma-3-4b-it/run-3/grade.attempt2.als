```alloy
sig Person {
    student : boolean
    professor : boolean
}

sig Class {
    assistant_for : set Person
    instructor_of : set Person
}

sig Assignment {
    associated_with : set Class
    assigned_to : set Person
}

fact Disjoint {
    Person :: Class
    Person :: Assignment
    Class :: Assignment
}

fact Partition {
    Person -> (student | professor)
}

fact ClassAssistant {
    c : Class
    s : Person
    if s in c.assistant_for {
        s.student = true
    }
}

fact ClassInstructor {
    c : Class
    p : Person
    if p in c.instructor_of {
        p.professor = true
    }
}

fact AssignmentClass {
    a : Assignment
    c : Class
    if c in a.associated_with {
        a.associated_with = c
    }
}

fact AssignmentStudent {
    a : Assignment
    s : Person
    if s in a.assigned_to {
        a.assigned_to = s
    }
}

fact GradeCondition {
    p : Person
    a : Assignment
    c : Class
    if (p in c.assistant_for or p.professor) and c in a.associated_with {
        not (p in a.assigned_to)
    }
}
```