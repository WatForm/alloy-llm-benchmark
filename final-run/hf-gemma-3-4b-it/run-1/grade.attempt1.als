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

relation can_grade {
    person : Person
    assignment : Assignment
    guards:
        (person in assistant_for(assignment) ) or (person in instructor_of(assignment.associated_with))
}

fact disjoint {
    Person :: Class
    Person :: Assignment
}

fact no_student_grading {
    forall person, assignment : Assignment | can_grade(person, assignment) => not (person in assigned_to(assignment))
}
```