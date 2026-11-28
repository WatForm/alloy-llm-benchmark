enum Color { Red, Yellow, Green }

sig Light {}

sig LightState {
    color: Color 
}

sig Junction {
    lights: set Light
}

fact {
    all ls: LightState, j: Junction |
        lone l: j.lights | l.color != Red
}