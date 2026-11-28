sig Color {}
one sig Red, Yellow, Green extends Color {}

fact { Color = Red + Yellow + Green }

sig Light { color: one Color }
sig LightState { color: one Color }
sig Junction { lights: set Light }

fact JunctionConstraint {
  all ls: LightState, j: Junction |
    # { l: j.lights | l.color != Red } <= 1
}