sig Thing {
    touches: one Thing
    hasProperty: set Property
}

sig Property {
    influences: set Property
    state: one QuallitativeState
}

sig QuallitativeState {}

sig Process {
    increases: one HEAT
    decreases: one HEAT
}

abstract sig ThermalThing extends Thing {}

abstract sig ThermalProperty extends Property {}

sig HEAT extends ThermalProperty {
    greaterThan: set HEAT
}

sig TEMPERATURE extends ThermalProperty {}

one sig HEAT_OF_COFFEE extends HEAT {}
one sig HEAT_OF_CUP extends HEAT {}

one sig TEMPERATURE_OF_COFFEE extends TEMPERATURE {}
one sig TEMPERATURE_OF_CUP extends TEMPERATURE {}

sig Cup extends ThermalThing {}

sig Substance extends ThermalThing {}

sig Coffee extends Substance {}

sig Process {
    increases: one HEAT
    decreases: one HEAT
}

one sig HeatFlow extends Process {}

one sig INCREASING extends QuallitativeState {}
one sig DECREASING extends QuallitativeState {}
one sig NOCHANGE extends QuallitativeState {}

fact TouchSymmetry {
    all t: Thing | t.touches.touches = t
}

fact TouchSelfNone {
    all t: Thing | t.touches != t
}

fact CupTouchesCoffee {
    Cup.touches = Coffee
    Coffee.touches = Cup
}

fact TwoThermalThingsOnly {
    #ThermalThing = 2
    Cup in ThermalThing
    Coffee in ThermalThing
    Cup != Coffee
    all