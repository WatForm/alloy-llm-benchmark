```
```alloy
abstract sig Object {}

sig File extends Object {}

sig Dir extends Object {
    entries: set DirEntry,
    parent: lone Dir
}

one sig Root extends Dir {}

lone sig Cur extends Dir {}

sig Name {}

sig DirEntry {
    name: one Name,
    contents: one Object
}

fact {
    all f: File | some d: Dir, e: d.entries | e.contents = f
    
    all d: Dir | d.parent = entries.contents.d
    
    all d: Dir | all disj e1, e2: d.entries | e1.name != e2.name
    
    no d: Dir | d in d.^parent
    
    all d: Dir - Root | Root in d.^parent
    
    no Root.parent
    
    no Cur & Root
    
    all e: DirEntry | one entries.e
    
    all d: Dir - Root | one d.parent and one contents.d
}
```