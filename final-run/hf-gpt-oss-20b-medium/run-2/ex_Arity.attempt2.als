sig A {}
sig B {}
sig C {}

r: A -> B -> C

fact {
  all a: A | all b: B | one c: C | r[a,b,c]
}