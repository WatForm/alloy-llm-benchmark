enum Color { Red, Yellow, Green }

sig Light {}

sig LightState {
    color: Light -> Color
}

sig Junction {
    lights: Light
}

fact {
    all ls: LightState, l: Light | one ls.color.l
}

fact {
    all ls: LightState, j: Junction | #{l: j.lights | ls.color.l != Red} <= 1
}