sig Color {}

one sig Red extends Color {}
one sig Yellow extends Color {}
one sig Green extends Color {}

fact {
  Color = Red + Yellow + Green
}

sig Light {}

sig LightState {
  color: Light -> one Color
}

sig Junction {
  lights: set Light
}

fact {
  all ls: LightState, j: Junction |
    lone (j.lights - ((ls.color).Red))
}