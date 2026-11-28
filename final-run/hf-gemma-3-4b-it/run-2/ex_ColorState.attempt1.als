signature Color = {Red, Yellow, Green}

signature Light

signature LightState

relation color(LightState, Light)

signature Junction

relation lights(Junction, Light)

property {
    all (ls, j) (color(ls, l) -> (l in Color))
    all (j) (lights(j, l) -> l in Light)
    all (ls, j) (forall l (lights(j, l) -> color(ls, l) != Red)) implies (lights(j, l) -> l in {Red, Yellow, Green})
}