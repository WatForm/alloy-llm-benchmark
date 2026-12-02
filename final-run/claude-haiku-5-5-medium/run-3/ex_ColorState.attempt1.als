abstract sig Color {}
one sig Red, Yellow, Green extends Color {}

sig Light {}

sig LightState {}

sig Junction {
  lights: set Light
}

fact {
  all ls: LightState, j: Junction |
    lone { l: j.lights | color[ls, l] != Red }
}

pred show {}

color: LightState -> Light -> one Color