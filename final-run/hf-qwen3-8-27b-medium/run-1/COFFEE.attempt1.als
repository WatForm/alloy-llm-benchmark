abstract sig Thing {}
abstract sig Property {}
sig QuallitativeState {
    INCREASING, DECREASING, NOCHANGE
}
abstract sig Process {}

sig ThermalThing extends Thing {}
one Cup extends ThermalThing {}
one Coffee extends ThermalThing {}
sig Substance extends ThermalThing {}

sig ThermalProperty extends Property {}
sig HEAT extends ThermalProperty {
    HEAT_OF_COFFEE, HEAT_OF_CUP
}
sig TEMPERATURE extends ThermalProperty {
    TEMPERATURE_OF_COFFEE, TEMPERATURE_OF_CUP
}

one HeatFlow extends Process {}

sig touches: Thing -> Thing {}
sig hasProperty: Thing -> Property {}
sig influences: Property -> Property {}
sig state: Property -> QuallitativeState {}
sig increases: Process -> HEAT {}
sig decreases: Process -> HEAT {}
sig greaterThan: HEAT -> HEAT {}

fact {
    Thing & Property = none
    Thing & QuallitativeState = none
    Thing & Process = none
    Property & QuallitativeState = none
    Property & Process = none
    QuallitativeState & Process = none
}

fact {
    QuallitativeState = INCREASING + DECREASING + NOCHANGE
}

fact {
    Thing = ThermalThing
}

fact {
    ThermalThing = Cup + Coffee
}

fact {
    Substance = Coffee
}

fact {
    Property = ThermalProperty
}

fact {
    HEAT & TEMPERATURE = none
}

fact {
    Process = HeatFlow
}

fact {
    all t: Thing | #t.touches = 1
}

fact {
    all p: Property | #p.state = 1
}

fact {
    all p: Process | #p.increases = 1
}

fact {
    all p: Process | #p.decreases = 1
}

fact {
    all h: HEAT | #h.greaterThan <= 1
}

fact {
    no greaterThan & iden
}

fact {
    greaterThan != ~greaterThan
}

fact {
    no touches & iden
}

fact {
    touches = ~touches
}

fact {
    hasProperty = (Coffee -> (TEMPERATURE_OF_COFFEE + HEAT_OF_COFFEE)) + (