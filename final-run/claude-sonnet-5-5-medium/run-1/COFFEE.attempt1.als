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
fact { Thing = ThermalThing }

sig Substance in ThermalThing {}
sig Cup in ThermalThing {}
sig Coffee in ThermalThing {}

fact {
  one Substance
  one Cup
  one Coffee
  Coffee = Substance
  no Substance & Cup
}

sig ThermalProperty in Property {}
fact { Property = ThermalProperty }

sig HEAT in ThermalProperty {
  greaterThan: lone HEAT
}
sig TEMPERATURE in ThermalProperty {}
fact { no HEAT & TEMPERATURE }

one sig TEMPERATURE_OF_COFFEE, TEMPERATURE_OF_CUP in TEMPERATURE {}
one sig HEAT_OF_COFFEE, HEAT_OF_CUP in HEAT {}
fact {
  TEMPERATURE_OF_COFFEE != TEMPERATURE_OF_CUP
  HEAT_OF_COFFEE != HEAT_OF_CUP
}

one sig HeatFlow extends Process {}

fact {
  no iden & greaterThan
  greaterThan != ~greaterThan
  no iden & touches
  touches = ~touches
}

fact {
  hasProperty = Coffee->(TEMPERATURE_OF_COFFEE + HEAT_OF_COFFEE) + Cup->(TEMPERATURE_OF_CUP + HEAT_OF_CUP)
  influences = HEAT_OF_COFFEE->TEMPERATURE_OF_COFFEE + HEAT_OF_CUP->TEMPERATURE_OF_CUP
}

fact {
  (some t: ThermalThing | no t.touches & (Cup + Coffee)) implies (no greaterThan and no HeatFlow)
}

fact {
  all t: ThermalThing |
    (t.touches in (Cup + Coffee)) iff
    (greaterThan = HEAT_OF_COFFEE->HEAT_OF_CUP
     or greaterThan = HEAT_OF_CUP->HEAT_OF_COFFEE
     or greaterThan != (HEAT_OF_COFFEE->HEAT_OF_CUP + HEAT_OF_CUP->HEAT_OF_COFFEE))
}

fact {
  all t: ThermalThing |
    (t.touches in (Cup + Coffee) and greaterThan != (HEAT_OF_COFFEE->HEAT_OF_CUP + HEAT_OF_CUP->HEAT_OF_COFFEE)) implies
      (increases != HeatFlow->(HEAT_OF_COFFEE + HEAT_OF_CUP) and decreases != HeatFlow->(HEAT_OF_COFFEE + HEAT_OF_CUP))
}

fact {
  all t: ThermalThing |
    (t.touches in (Cup + Coffee) and greaterThan = HEAT_OF_CUP->HEAT_OF_COFFEE) implies
      (state = (HEAT_OF_COFFEE + TEMPERATURE_OF_COFFEE)->INCREASING + (HEAT_OF_CUP + TEMPERATURE_OF_CUP)->DECREASING
       and increases = HeatFlow->HEAT_OF_COFFEE
       and decreases = HeatFlow->HEAT_OF_CUP)
}

fact {
  all t: ThermalThing |
    (t.touches in (Cup + Coffee) and greaterThan = HEAT_OF_COFFEE->HEAT_OF_CUP) implies
      (state = (HEAT_OF_COFFEE + TEMPERATURE_OF_COFFEE)->DECREASING + (HEAT_OF_CUP + TEMPERATURE_OF_CUP)->INCREASING
       and decreases = HeatFlow->HEAT_OF_COFFEE
       and increases = HeatFlow->HEAT_OF_CUP)
}