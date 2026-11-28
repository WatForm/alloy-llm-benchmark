abstract sig Color {}

one sig Red, Yellow, Green extends Color {}

sig Light {}

sig LightState {
  color: Light -> one Color
}

fact LightStateTotal {
  all ls: LightState, l: Light | one ls.color[l]
}

sig Junction {
  lights: set Light
}

fact AtMostOneNonRed {
  all ls: LightState, j: Junction | lone l: j.lights | ls.color[l] != Red
}