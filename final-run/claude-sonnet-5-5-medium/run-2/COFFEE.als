abstract sig QuallitativeState {}
one sig INCREASING, DECREASING, NOCHANGE extends QuallitativeState {}

sig Thing {
  touches: one Thing,
  hasProperty: set Property
}

sig Property {
  influences: set Property,
  state: one QuallitativeState
}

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

one sig Substance in ThermalThing {}
one sig Cup extends Thing {}
one sig Coffee extends Thing {}
one sig HeatFlow extends Process {}

one sig TEMPERATURE_OF_COFFEE, TEMPERATURE_OF_CUP in TEMPERATURE {}
one sig HEAT_OF_COFFEE, HEAT_OF_CUP in HEAT {}

fact {
  disj[Thing, Property]
  disj[Thing, Process]
  disj[Thing, QuallitativeState]
  disj[Property, Process]
  disj[Property, QuallitativeState]
  disj[Process, QuallitativeState]
  ThermalThing = Thing
  ThermalProperty = Property
  Substance = Coffee
  disj[Substance, Cup]
  no HEAT & TEMPERATURE
  disj[TEMPERATURE_OF_COFFEE, TEMPERATURE_OF_CUP]
  disj[HEAT_OF_COFFEE, HEAT_OF_CUP]
  no iden & greaterThan
  greaterThan != ~greaterThan
  no iden & touches
  touches = ~touches
  hasProperty = Coffee->(TEMPERATURE_OF_COFFEE + HEAT_OF_COFFEE) + Cup->(TEMPERATURE_OF_CUP + HEAT_OF_CUP)
  influences = HEAT_OF_COFFEE->TEMPERATURE_OF_COFFEE + HEAT_OF_CUP->TEMPERATURE_OF_CUP
  (some t: ThermalThing | t.touches not in Cup + Coffee) implies (no greaterThan and no HeatFlow)
  all t: ThermalThing | (t.touches in Cup + Coffee) iff
    (greaterThan = HEAT_OF_COFFEE->HEAT_OF_CUP or greaterThan = HEAT_OF_CUP->HEAT_OF_COFFEE or greaterThan != HEAT_OF_COFFEE->HEAT_OF_CUP + HEAT_OF_CUP->HEAT_OF_COFFEE)
  (some t: ThermalThing | t.touches in Cup + Coffee) and greaterThan != HEAT_OF_COFFEE->HEAT_OF_CUP + HEAT_OF_CUP->HEAT_OF_COFFEE implies
    (increases != HeatFlow->(HEAT_OF_COFFEE + HEAT_OF_CUP) and decreases != HeatFlow->(HEAT_OF_COFFEE + HEAT_OF_CUP))
  (some t: ThermalThing | t.touches in Cup + Coffee) and greaterThan = HEAT_OF_CUP->HEAT_OF_COFFEE implies
    (state = HEAT_OF_COFFEE->INCREASING + TEMPERATURE_OF_COFFEE->INCREASING + HEAT_OF_CUP->DECREASING + TEMPERATURE_OF_CUP->DECREASING
     and increases = HeatFlow->HEAT_OF_COFFEE and decreases = HeatFlow->HEAT_OF_CUP)
  (some t: ThermalThing | t.touches in Cup + Coffee) and greaterThan = HEAT_OF_COFFEE->HEAT_OF_CUP implies
    (state = HEAT_OF_COFFEE->DECREASING + TEMPERATURE_OF_COFFEE->DECREASING + HEAT_OF_CUP->INCREASING + TEMPERATURE_OF_CUP->INCREASING
     and decreases = HeatFlow->HEAT_OF_COFFEE and increases = HeatFlow->HEAT_OF_CUP)
}