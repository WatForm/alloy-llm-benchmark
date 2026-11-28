sig Color {
    Red: lone Color, 
    Yellow: lone Color, 
    Green: lone Color
}

sig Light {}

sig LightState {
    color: LightState -> Color
}

sig Junction {
    lights: set Light
}

fact {
    all ls: LightState, j: Junction |
        #((j.lights.color) - Red) <= 1
}