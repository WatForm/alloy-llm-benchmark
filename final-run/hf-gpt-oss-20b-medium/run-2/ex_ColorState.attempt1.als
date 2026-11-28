sig Color {}

sig Red extends Color {}
sig Yellow extends Color {}
sig Green extends Color {}

sig Light {}

sig LightState {
    color: Light -> one Color
}

sig Junction {
    lights: set Light
}

fact colorAssignment {
    all ls: LightState, l: Light | one ls.color[l]
}

fact junctionConstraint {
    all ls: LightState, j: Junction |
        #(j.lights | ls.color[l] != Red) <= 1
}