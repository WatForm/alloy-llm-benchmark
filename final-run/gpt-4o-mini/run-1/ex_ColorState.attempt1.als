set Color { Red, Yellow, Green }

set Light

set LightState
one sig color extends LightState, Light { }

set Junction {
    lights: set Light
}

fact {
    all ls: LightState, j: Junction |
        (count(j.lights) - count(lights.color != Red) <= 1)
}