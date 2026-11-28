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

fact Disjoint {
    Person :: Class
    Person :: Assignment
}

fact Partition {
    Person -> (student | professor)
}

fact ClassAssistant {
    class : Class
    student : Person
    inst : Class
    relation <<assistant_for>> : student -> inst
}

fact ClassInstructor {
    class : Class
    professor : Person
    inst : Class
    relation <<instructor_of>> : professor -> inst
}

fact AssignmentClass {
    assignment : Assignment
    class : Class
    relation <<associated_with>> : assignment -> class
}

fact AssignmentStudent {
    assignment : Assignment
    student : Person
    relation <<assigned_to>> : assignment -> student
}

fact GradeCondition {
    person : Person
    assignment : Assignment
    class_ : Class
    inst : Class
    relation <<can_grade>> : person -> assignment {
        class_ = associated_with(assignment)
        person in assistant_for(class_) or person = instructor_of(class_)
    }
}

fact NoStudentGrades {
    person : Person
    assignment : Assignment
    class_ : Class
    inst : Class
    if can_grade(person, assignment) then not assigned_to(assignment) in person.student
}
```