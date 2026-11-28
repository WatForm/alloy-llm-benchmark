sig Set {
  elements: set Element
}

sig Element {}

fact {
  some disj s1, s2: Set | all s3: Set | (s1.elements + s2.elements) != s3.elements
}