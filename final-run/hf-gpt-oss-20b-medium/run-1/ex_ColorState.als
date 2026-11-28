abstract sig Color {}

one sig Red, Yellow, Green extends Color {}

sig Entity {
    color: one Color
}

sig Light extends Entity {}
sig LightState extends Entity {}

sig Junction {
    lights: set Light
}

fact {
    all ls: LightState, j: Junction |
        #({l: j.lights | color[l] != Red}) <= 1
}