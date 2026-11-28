```alloy
sig Person {
    student : boolean
    professor : boolean
}

sig Class {
    assistant_for : set Person
    instructor_of : Person
}

sig Assignment {
    associated_with : Class
    assigned_to : set Person
}

relation can_grade {
    person : Person
    assignment : Assignment
    guards:
        (person in assistant_for(assignment.associated_with)) or (person = assignment.instructor_of.associated_with.instructor_of)
}

fact disjoint {
    Person :: Class
    Person :: Assignment
}

fact no_student_grading {
    forall person, assignment : Assignment | can_grade(person, assignment) => not (person in assignment.assigned_to)
}
```