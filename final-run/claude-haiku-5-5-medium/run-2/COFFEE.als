abstract sig QuallitativeState {}
one sig INCREASING, DECREASING, NOCHANGE extends QuallitativeState {}

sig Thing {
  touches: one Thing,
  hasProperty: set Property
}

sig ThermalThing in Thing {}
one sig Cup in ThermalThing {}
one sig Substance in ThermalThing {}
one sig Coffee in Substance {}

sig Property {
  influences: set Property,
  state: one QuallitativeState
}

sig ThermalProperty in Property {}
sig HEAT in ThermalProperty {
  greaterThan: lone HEAT
}
sig TEMPERATURE in ThermalProperty {}
one sig TEMPERATURE_OF_COFFEE in TEMPERATURE {}
one sig TEMPERATURE_OF_CUP in TEMPERATURE {}
one sig HEAT_OF_COFFEE in HEAT {}
one sig HEAT_OF_CUP in HEAT {}

sig Process {
  increases: one HEAT,
  decreases: one HEAT
}
lone sig HeatFlow extends Process {}

fact Structure {
  Thing in ThermalThing
  ThermalThing = Cup + Substance
  Cup != Substance
  Property in ThermalProperty
  no HEAT & TEMPERATURE
  TEMPERATURE_OF_COFFEE != TEMPERATURE_OF_CUP
  HEAT_OF_COFFEE != HEAT_OF_CUP
  Process in HeatFlow
}

fact Touches {
  all t: Thing | t not in t.touches
  all t, u: Thing | u in t.touches implies t in u.touches
}

fact Properties {
  hasProperty = (Coffee -> (TEMPERATURE_OF_COFFEE + HEAT_OF_COFFEE)) + (Cup -> (TEMPERATURE_OF_CUP + HEAT_OF_CUP))
  influences = (HEAT_OF_COFFEE -> TEMPERATURE_OF_COFFEE) + (HEAT_OF_CUP -> TEMPERATURE_OF_CUP)
}

fact GreaterThan {
  all h: HEAT | h not in h.greaterThan
  greaterThan != ~greaterThan
}

fact Conditions {
  // If some ThermalThing touches neither Cup nor Coffee, then greaterThan is empty and HeatFlow is absent
  (some t: ThermalThing | t.touches not in (Cup + Coffee)) implies
    (no greaterThan and no HeatFlow)

  // A ThermalThing touches Cup or Coffee iff one of the greaterThan conditions holds
  all t: ThermalThing |
    (t.touches in (Cup + Coffee)) iff
      ((greaterThan = (HEAT_OF_COFFEE -> HEAT_OF_CUP))
       or (greaterThan = (HEAT_OF_CUP -> HEAT_OF_COFFEE))
       or (greaterThan != ((HEAT_OF_COFFEE -> HEAT_OF_CUP) + (HEAT_OF_CUP -> HEAT_OF_COFFEE))))

  // Generic greaterThan case: increases and decreases differ from the two-link relation
  ((some t: ThermalThing | t.touches in (Cup + Coffee)) and
   greaterThan != ((HEAT_OF_COFFEE -> HEAT_OF_CUP) + (HEAT_OF_CUP -> HEAT_OF_COFFEE)))
    implies
      (increases != (HeatFlow -> (HEAT_OF_COFFEE + HEAT_OF_CUP)) and
       decreases != (HeatFlow -> (HEAT_OF_COFFEE + HEAT_OF_CUP)))

  // greaterThan is exactly HEAT_OF_CUP -> HEAT_OF_COFFEE
  ((some t: ThermalThing | t.touches in (Cup + Coffee)) and
   greaterThan = (HEAT_OF_CUP -> HEAT_OF_COFFEE))
    implies
      (HEAT_OF_COFFEE.state = INCREASING and
       TEMPERATURE_OF_COFFEE.state = INCREASING and
       HEAT_OF_CUP.state = DECREASING and
       TEMPERATURE_OF_CUP.state = DECREASING and
       increases = (HeatFlow -> HEAT_OF_COFFEE) and
       decreases = (HeatFlow -> HEAT_OF_CUP))

  // greaterThan is exactly HEAT_OF_COFFEE -> HEAT_OF_CUP
  ((some t: ThermalThing | t.touches in (Cup + Coffee)) and
   greaterThan = (HEAT_OF_COFFEE -> HEAT_OF_CUP))
    implies
      (HEAT_OF_COFFEE.state = DECREASING and
       TEMPERATURE_OF_COFFEE.state = DECREASING and
       HEAT_OF_CUP.state = INCREASING and
       TEMPERATURE_OF_CUP.state = INCREASING and
       decreases = (HeatFlow -> HEAT_OF_COFFEE) and
       increases = (HeatFlow -> HEAT_OF_CUP))
}