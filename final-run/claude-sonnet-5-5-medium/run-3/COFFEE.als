abstract sig Thing { touches: one Thing, hasProperty: set Property }
abstract sig Property { influences: set Property, state: one QuallitativeState }
abstract sig QuallitativeState {}
one sig INCREASING, DECREASING, NOCHANGE extends QuallitativeState {}
abstract sig Process { increases: one HEAT, decreases: one HEAT }

sig ThermalThing in Thing {}
fact { Thing in ThermalThing }
sig Substance in ThermalThing {}
one sig Cup extends Thing {}
one sig Coffee extends Thing {}
fact { one Substance and Substance = Coffee }
fact { Cup != Coffee }

sig ThermalProperty in Property {}
fact { Property in ThermalProperty }
sig HEAT in ThermalProperty { greaterThan: lone HEAT }
sig TEMPERATURE in ThermalProperty {}
fact { no HEAT & TEMPERATURE }
one sig TEMPERATURE_OF_COFFEE, TEMPERATURE_OF_CUP extends Property {}
one sig HEAT_OF_COFFEE, HEAT_OF_CUP extends Property {}
fact {
  TEMPERATURE_OF_COFFEE in TEMPERATURE
  TEMPERATURE_OF_CUP in TEMPERATURE
  HEAT_OF_COFFEE in HEAT
  HEAT_OF_CUP in HEAT
  TEMPERATURE_OF_COFFEE != TEMPERATURE_OF_CUP
  HEAT_OF_COFFEE != HEAT_OF_CUP
}

lone sig HeatFlow extends Process {}
fact { Process = HeatFlow }
fact { one HeatFlow }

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
  (some t: ThermalThing | t.touches not in (Cup + Coffee)) implies (no greaterThan and no HeatFlow)
}

fact {
  all t: ThermalThing | (t.touches in (Cup + Coffee)) iff
    (greaterThan = HEAT_OF_COFFEE->HEAT_OF_CUP or
     greaterThan = HEAT_OF_CUP->HEAT_OF_COFFEE or
     greaterThan != HEAT_OF_COFFEE->HEAT_OF_CUP + HEAT_OF_CUP->HEAT_OF_COFFEE)
}

fact {
  all t: ThermalThing | (t.touches in (Cup + Coffee) and greaterThan != HEAT_OF_COFFEE->HEAT_OF_CUP + HEAT_OF_CUP->HEAT_OF_COFFEE) implies
    (increases != HeatFlow->(HEAT_OF_COFFEE + HEAT_OF_CUP) and decreases != HeatFlow->(HEAT_OF_COFFEE + HEAT_OF_CUP))
}

fact {
  all t: ThermalThing | (t.touches in (Cup + Coffee) and greaterThan = HEAT_OF_CUP->HEAT_OF_COFFEE) implies
    (state = HEAT_OF_COFFEE->INCREASING + TEMPERATURE_OF_COFFEE->INCREASING + HEAT_OF_CUP->DECREASING + TEMPERATURE_OF_CUP->DECREASING
     and increases = HeatFlow->HEAT_OF_COFFEE and decreases = HeatFlow->HEAT_OF_CUP)
}

fact {
  all t: ThermalThing | (t.touches in (Cup + Coffee) and greaterThan = HEAT_OF_COFFEE->HEAT_OF_CUP) implies
    (state = HEAT_OF_COFFEE->DECREASING + TEMPERATURE_OF_COFFEE->DECREASING + HEAT_OF_CUP->INCREASING + TEMPERATURE_OF_CUP->INCREASING
     and decreases = HeatFlow->HEAT_OF_COFFEE and increases = HeatFlow->HEAT_OF_CUP)
}