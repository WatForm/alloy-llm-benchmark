abstract sig Color {}
one sig Red, Yellow, Green extends Color {}

sig Light {}

sig LightState {
  color: Light -> one Color
}

sig Junction {
  lights: set Light
}

fact JunctionLightConstraint {
  all ls: LightState, j: Junction |
    lone { l: j.lights | ls.color[l] != Red }
}