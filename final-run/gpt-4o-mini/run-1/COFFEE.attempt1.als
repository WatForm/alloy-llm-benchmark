signature Thing {}

signature Property {}

signature QuallitativeState {
    INCREASING: this,
    DECREASING: this,
    NOCHANGE: this
}

signature Process {}

signature ThermalThing extends Thing {}

one sig Substance extends ThermalThing {}

one sig Cup extends ThermalThing {}

one sig Coffee extends Substance {}

abstract sig ThermalProperty extends Property {}

sig HEAT extends ThermalProperty {}
sig TEMPERATURE extends ThermalProperty {
    TEMPERATURE_OF_COFFEE: this,
    TEMPERATURE_OF_CUP: this
}

sig HEAT extends ThermalProperty {
    HEAT_OF_COFFEE: this,
    HEAT_OF_CUP: this
}

rel touches: Thing -- Thing {
    no self
    symmetric
}

rel hasProperty: Thing -- Property {}

rel influences: Property -- Property {}

one sig HeatFlow extends Process {}

rel increases: Process -- HEAT {}

rel decreases: Process -- HEAT {}

rel greaterThan: HEAT -- HEAT {
    no self
}

pred ZeroThermalThingTouch {
    all t: ThermalThing | t.touches in Cup + Coffee implies no (greaterThan)
}

pred TouchesCondition {
    all t: ThermalThing | t.touches in Cup + Coffee iff (greaterThan = (HEAT_OF_COFFEE->HEAT_OF_CUP) or greaterThan = (HEAT_OF_CUP->HEAT_OF_COFFEE) or greaterThan != (HEAT_OF_COFFEE->HEAT_OF_CUP) + (HEAT_OF_CUP->HEAT_OF_COFFEE))
}

pred RelationDifferences {
    all t: ThermalThing | t.touches in Cup + Coffee and greaterThan != (HEAT_OF_COFFEE->HEAT_OF_CUP) + (HEAT_OF_CUP->HEAT_OF_COFFEE) implies
    (increases != (HeatFlow -> HEAT_OF_COFFEE) and decreases != (HeatFlow -> HEAT_OF_CUP))
}

pred StateRelation {
    all t: ThermalThing | t.touches in Cup + Coffee and greaterThan = (HEAT_OF_CUP->HEAT_OF_COFFEE) implies
    (state[HEAT_OF_COFFEE] = QuallitativeState.INCREASING and state[TEMPERATURE_OF_COFFEE] = QuallitativeState.INCREASING and state[HEAT_OF_CUP] = QuallitativeState.DECREASING and state[TEMPERATURE_OF_CUP] = QuallitativeState.DECREASING and increases = (HeatFlow -> HEAT_OF_COFFEE) and decreases = (HeatFlow -> HEAT_OF_CUP))
}

pred StateInverseRelation {
    all t: ThermalThing | t.touches in Cup + Coffee and greaterThan = (HEAT_OF_COFFEE->HEAT_OF_CUP) implies
    (state[HEAT_OF_COFFEE] = QuallitativeState.DECREASING and state[TEMPERATURE_OF_COFFEE] = QuallitativeState.DECREASING and state[HEAT_OF_CUP] = QuallitativeState.INCREASING and state[TEMPERATURE_OF_CUP] = QuallitativeState.INCREASING and decreases = (HeatFlow -> HEAT_OF_COFFEE) and increases = (HeatFlow -> HEAT_OF_CUP))
}