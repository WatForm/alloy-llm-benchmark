enum Color { Red, Yellow, Green }

sig Light {}

sig LightState {
  color: Light -> one Color
}

sig Junction {
  lights: set Light
}

fact AtMostOneNonRedLight {
  all s: LightState, j: Junction |
    lone l: j.lights | s.color[l] != Red
}