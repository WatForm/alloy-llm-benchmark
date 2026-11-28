```alloy
sig Color {
    value : from {Red, Yellow, Green}
}

sig Light {
}

sig LightState {
}

sig ColorLight {
    light : Light
    color : Color
}

sig Junction {
    lights : set Light
}

relation color {
    ls : LightState
    l : Light
    c : Color
}

fact {
    all l in Light : l in Color
}

fact {
    all c in Color : c in {Red, Yellow, Green}
}

fact {
    all ls in LightState : ls in color
}

fact {
    all l in Light : l in color
}

fact {
    all c in Color : c in color
}

fact {
    all ls in LightState :
        all l in ls.lights :
            ls.color != Red
            implies
                count (l in ls.lights : ls.color != Red) <= 1
}
```