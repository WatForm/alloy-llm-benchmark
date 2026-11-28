abstract sig Thing {
  touches: one Thing,
  hasProperty: set Property
}

abstract sig Property {
  influences: set Property,
  state: one QuallitativeState
}

abstract sig QuallitativeState {}
one sig INCREASING, DECREASING, NOCHANGE extends QuallitativeState {}

abstract sig ThermalThing extends Thing {}
one sig Substance, Cup extends ThermalThing {}
one sig Coffee extends Substance {}

sig ThermalProperty extends Property {}
sig HEAT, TEMPERATURE extends ThermalProperty {
}
one sig TEMPERATURE_OF_COFFEE, TEMPERATURE_OF_CUP extends TEMPERATURE {}
one sig HEAT_OF_COFFEE, HEAT_OF_CUP extends HEAT {}

abstract sig Process {
  increases: one HEAT,
  decreases: one HEAT
}
lone sig HeatFlow extends Process {}

fact {
  HEAT <: greaterThan in HEAT -> lone HEAT
}