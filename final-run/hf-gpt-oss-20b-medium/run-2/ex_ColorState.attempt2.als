sig Color {}

one sig Red extends Color {}
one sig Yellow extends Color {}
one sig Green extends Color {}

fact colorFacts {
    #Color = 3
    no (Color - (Red + Yellow + Green))
}

sig Light {}

sig LightState {
    color: Light -> one Color
}

sig Junction {
    lights: set Light
}

fact junctionConstraint {
    all ls: LightState, j: Junction |
        #( { l: Light | l in j.lights and ls.color[l] != Red } ) <= 1
}