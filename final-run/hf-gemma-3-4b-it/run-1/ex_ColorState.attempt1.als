sig Color {
  Red : Color
  Yellow : Color
  Green : Color
}

sig Light {
}

sig LightState {
}

relation color {
  LightState : Light -> Color
}

sig Junction {
  lights : Light[]
}

fact {
  all light : Light | light in {Red, Yellow, Green}
  all lightState : LightState
  all junction : Junction
  count (color[lightState, junction] != Red) <= 1
}