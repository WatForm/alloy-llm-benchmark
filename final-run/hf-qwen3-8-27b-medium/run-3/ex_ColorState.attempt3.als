sig Color {}
sig Red extends Color {}
sig Yellow extends Color {}
sig Green extends Color {}

one Red
one Yellow
one Green

fact { Color = Red + Yellow + Green }

sig Light {}

sig LightState {
    color: Light -> Color
}

sig Junction {
    lights: Light
}

fact {
    all ls: LightState, j: Junction | #{l: j.lights | ls.color[l] != Red} <= 1
}