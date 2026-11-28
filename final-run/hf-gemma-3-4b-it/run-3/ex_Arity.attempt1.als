```alloy
sig A {
    val: from B to C
}

sig B {}

sig C {}

func r : A -> C {
    this.val != null
}
```