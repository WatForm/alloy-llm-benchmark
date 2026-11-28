module model

signature "Object" {}
signature "Name" {}

signature "File" extends "Object" {}

signature "Dir" extends "Object" {
    entries: set "DirEntry",
    parent: lone "Dir"
}

signature "DirEntry" {
    name: one "Name",
    contents: one "Object"
}

one "Root" extends "Dir"
optional "Cur" extends "Dir"

fact {
    no "Object" & "Name"

    "Object" = "File" + "Dir"

    "Root".parent = none

    "Cur" & "Root" = none

    all f : "File" | some e : "DirEntry" | e.contents = f && some d : "Dir" | e in d.entries

    all d : "Dir" | d.parent = {p : "Dir" | some e : "DirEntry" | e in p.entries && e.contents = d}

    all d : "Dir" | all e1, e2 : d.entries | e1.name = e2.name implies e1 = e2

    all d : "Dir" | d !in d.^parent

    all d : "Dir" - "Root" | "Root" in d.^parent

    all e : "DirEntry" | one {d : "Dir" | e in d.entries}

    all d : "Dir" - "Root" | |d.parent| = 1

    all d : "Dir" - "Root" | |{e : "DirEntry" | e.contents = d}| = 1
}