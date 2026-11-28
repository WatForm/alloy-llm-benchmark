sig Thing {
  touches: one Thing,
  hasProperty: set Property
}

sig Property {
  influences: set Property,
  state: one QuallitativeState
}

abstract sig QuallitativeState {}

one sig INCREASING, DECREASING, NOCHANGE extends QuallitativeState {}

sig Process {
  increases: one HEAT,
  decreases: one HEAT
}

sig ThermalThing in Thing {}

sig ThermalProperty in Property {}

sig HEAT in ThermalProperty {
  greaterThan: lone HEAT
}

sig TEMPERATURE in ThermalProperty {}

sig HeatFlow in Process {}

one sig Cup, Substance in ThermalThing {}

one sig Coffee in Substance {}

one sig HEAT_OF_COFFEE, HEAT_OF_CUP in HEAT {}

one sig TEMPERATURE_OF_COFFEE, TEMPERATURE_OF_CUP in TEMPERATURE {}

fact {
  Thing = ThermalThing
  Property = ThermalProperty
  no HEAT & TEMPERATURE
  Process = HeatFlow
  no Cup & Substance
  no ThermalThing - (Cup + Coffee)
  no HEAT_OF_COFFEE & HEAT_OF_CUP
  no TEMPERATURE_OF_COFFEE & TEMPERATURE_OF_CUP
}

fact {
  touches = ~touches
  all t: Thing | t.touches != t
  all h: HEAT | h not in h.greaterThan
  greaterThan != ~greaterThan
  hasProperty = (Coffee -> TEMPERATURE_OF_COFFEE) + (Coffee -> HEAT_OF_COFFEE) +
                (Cup -> TEMPERATURE_OF_CUP) + (Cup -> HEAT_OF_CUP)
  influences = (HEAT_OF_COFFEE -> TEMPERATURE_OF_COFFEE) + (HEAT_OF_CUP -> TEMPERATURE_OF_CUP)
}

fact {
  (some t: ThermalThing | t.touches not in (Cup + Coffee))
    implies (no greaterThan and no HeatFlow)
}

fact {
  all t: ThermalThing |
    (t.touches in (Cup + Coffee)) iff
    ((greaterThan = (HEAT_OF_COFFEE -> HEAT_OF_CUP))
      or (greaterThan = (HEAT_OF_CUP -> HEAT_OF_COFFEE))
      or (greaterThan != ((HEAT_OF_COFFEE -> HEAT_OF_CUP) + (HEAT_OF_CUP -> HEAT_OF_COFFEE))))
}

fact {
  (some t: ThermalThing |
    (t.touches in (Cup + Coffee)) and
    (greaterThan != ((HEAT_OF_COFFEE -> HEAT_OF_CUP) + (HEAT_OF_CUP -> HEAT_OF_COFFEE))))
  implies
    ((increases != ((HeatFlow -> HEAT_OF_COFFEE) + (HeatFlow -> HEAT_OF_CUP)))
      and (decreases != ((HeatFlow -> HEAT_OF_COFFEE) + (HeatFlow -> HEAT_OF_CUP))))
}

fact {
  (some t: ThermalThing |
    (t.touches in (Cup + Coffee)) and
    (greaterThan = (HEAT_OF_CUP -> HEAT_OF_COFFEE)))
  implies
    (HEAT_OF_COFFEE.state = INCREASING
      and TEMPERATURE_OF_COFFEE.state = INCREASING
      and HEAT_OF_CUP.state = DECREASING
      and TEMPERATURE_OF_CUP.state = DECREASING
      and increases = (HeatFlow -> HEAT_OF_COFFEE)
      and decreases = (HeatFlow -> HEAT_OF_CUP))
}

fact {
  (some t: ThermalThing |
    (t.touches in (Cup + Coffee)) and
    (greaterThan = (HEAT_OF_COFFEE -> HEAT_OF_CUP)))
  implies
    (HEAT_OF_COFFEE.state = DECREASING
      and TEMPERATURE_OF_COFFEE.state = DECREASING
      and HEAT_OF_CUP.state = INCREASING
      and TEMPERATURE_OF_CUP.state = INCREASING
      and increases = (HeatFlow -> HEAT_OF_CUP)
      and decreases = (HeatFlow -> HEAT_OF_COFFEE))
}