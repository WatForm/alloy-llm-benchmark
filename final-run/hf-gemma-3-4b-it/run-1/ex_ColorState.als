```alloy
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
  all LightState state : LightState
  all Junction junction : Junction
  count (c in color[state, junction] | c != Red) <= 1
}
```