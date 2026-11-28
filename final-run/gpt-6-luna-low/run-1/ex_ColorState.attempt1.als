abstract sig Color {}

one sig Red, Yellow, Green extends Color {}

sig Light {}

sig LightState {
  color: Light -> one Color
}

sig Junction {
  lights: set Light
}

fact AtMostOneNonRedLightPerJunction {
  all s: LightState, j: Junction |
    lone l: j.lights | s.color[l] != Red
}