abstract sig QuallitativeState {}
one sig INCREASING, DECREASING, NOCHANGE extends QuallitativeState {}

abstract sig Process {
    increases: one HEAT,
    decreases: one HEAT
}

one sig HeatFlow extends Process {}

abstract sig Property {
    influences: set Property,
    state: one QuallitativeState
}

abstract sig ThermalProperty extends Property {}
abstract sig HEAT extends ThermalProperty {
    greaterThan: lone HEAT
}
abstract sig TEMPERATURE extends ThermalProperty {}

one sig TEMPERATURE_OF_COFFEE, TEMPERATURE_OF_CUP extends TEMPERATURE {}
one sig HEAT_OF_COFFEE, HEAT_OF_CUP extends HEAT {}

abstract sig Thing {
    touches: one Thing,
    hasProperty: set Property
}

abstract sig ThermalThing extends Thing {}
one sig Coffee extends ThermalThing {}
one sig Cup extends ThermalThing {}

fact {
    Thing = Coffee + Cup
    Property = HEAT + TEMPERATURE
    Process = HeatFlow
    
    all h: HEAT | h.greaterThan != h
    all h1, h2: HEAT | h1.greaterThan = h2 => h2.greaterThan != h1
    
    all t: Thing | t.touches != t
    all t1, t2: Thing | t1.touches = t2 <=> t2.touches = t1
    
    hasProperty = Coffee->TEMPERATURE_OF_COFFEE + Coffee->HEAT_OF_COFFEE + Cup->TEMPERATURE_OF_CUP + Cup->HEAT_OF_CUP
    influences = HEAT_OF_COFFEE->TEMPERATURE_OF_COFFEE + HEAT_OF_CUP->TEMPERATURE_OF_CUP
    
    all t: Thing | (t.touches = Cup or t.touches = Coffee) <=> (
        (greaterThan = HEAT_OF_COFFEE->HEAT_OF_CUP) or
        (greaterThan = HEAT_OF_CUP->HEAT_OF_COFFEE) or
        (greaterThan != HEAT_OF_COFFEE->HEAT_OF_CUP + HEAT_OF_CUP->HEAT_OF_COFFEE)
    )
    
    all t: Thing | (t.touches = Cup or t.touches = Coffee and greaterThan != HEAT_OF_COFFEE->HEAT_OF_CUP + HEAT_OF_CUP->HEAT_OF_COFFEE) => (
        increases != HeatFlow->HEAT_OF_COFFEE + HeatFlow->HEAT_OF_CUP and
        decreases != HeatFlow->HEAT_OF_COFFEE + HeatFlow->HEAT_OF_CUP
    )
    
    greaterThan = HEAT_OF_CUP->HEAT_OF_COFFEE => (
        state = HEAT_OF_COFFEE->INCREASING + TEMPERATURE_OF_COFFEE->INCREASING + HEAT_OF_CUP->DECREASING + TEMPERATURE_OF_CUP->DECREASING and
        increases = HeatFlow->HEAT_OF_COFFEE and
        decreases = HeatFlow->HEAT_OF_CUP
    )
    
    greaterThan = HEAT_OF_COFFEE->HEAT_OF_CUP => (
        state = HEAT_OF_COFFEE->DECREASING + TEMPERATURE_OF_COFFEE->DECREASING + HEAT_OF_CUP->INCREASING + TEMPERATURE_OF_CUP->INCREASING and
        decreases = HeatFlow->HEAT_OF_COFFEE and
        increases = HeatFlow->HEAT_OF_CUP
    )
}