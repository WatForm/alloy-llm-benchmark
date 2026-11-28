sig Color {
    Red, Yellow, Green: lone Color
} {
    Color = Red + Yellow + Green
    #Color = 3
}

sig Light {}

sig LightState {}

sig Junction {
    lights: Light
}

fun color: LightState -> Light -> Color {}

fact {
    all ls: LightState, j: Junction | #{l: j.lights | ls.color[l] != Red} <= 1
}