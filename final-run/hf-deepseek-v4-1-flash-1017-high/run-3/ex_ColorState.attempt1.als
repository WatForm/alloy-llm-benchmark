abstract sig Color {}
one sig Red extends Color {}
one sig Yellow extends Color {}
one sig Green extends Color {}
sig Light {}
sig LightState {
  color: Light -> one Color
}
sig Junction {
  lights: set Light
}
fact {
  all s: LightState, j: Junction |
    lone l: Light | l in j.lights and s.color[l] != Red
}