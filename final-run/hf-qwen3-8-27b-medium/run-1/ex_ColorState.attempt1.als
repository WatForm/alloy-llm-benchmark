sig Color {}
sig Red extends Color {}
sig Yellow extends Color {}
sig Green extends Color {}
sig Light {}
sig LightState {
    color: Light -> Color
}
sig Junction {
    lights: Light
}

all c: Color | c in Red + Yellow + Green

all ls: LightState, l: Light | one ls.color.l

all ls: LightState, j: Junction | #{l: j.lights | ls.color.l != Red} <= 1