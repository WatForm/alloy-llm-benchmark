abstract sig "Person" {}
sig "Student" extends "Person" {}
sig "Professor" extends "Person" {}

fact "Person partition" {
  "Student" + "Professor" = "Person"
  "Student" & "Professor" = no "Person"
}

sig "Class" {
  "assistant_for": set "Student",
  "instructor_of": one "Professor"
}

sig "Assignment" {
  "associated_with": one "Class",
  "assigned_to": set "Student"
}

fact "Assigned to non-empty" {
  all a: "Assignment" | some a."assigned_to"
}

pred "canGrade"[p: "Person", a: "Assignment"] {
  p in a."associated_with"."assistant_for" || p = a."associated_with"."instructor_of"
}

fact "Grade assignment constraint" {
  all p: "Person", a: "Assignment" | "canGrade"[p, a] implies p not in a."assigned_to"
}