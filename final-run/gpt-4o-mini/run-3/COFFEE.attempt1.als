sig Thing {}

sig Property extends ThermalProperty {}

sig QuallitativeState {}

sig Process {}

sig ThermalThing extends Thing {
    touches: one Thing,
    hasProperty: set Property
}

sig ThermalProperty extends Property {
    state: one QuallitativeState
}

sig HEAT extends ThermalProperty {}

sig TEMPERATURE extends ThermalProperty {}

one sig Substance extends ThermalThing {}

one sig Cup extends ThermalThing {}

one sig Coffee extends Substance {}

seq HEAT_OF_COFFEE, HEAT_OF_CUP: HEAT

seq TEMPERATURE_OF_COFFEE, TEMPERATURE_OF_CUP: TEMPERATURE 

fact {
    // Disjoint sets
    no ThermalThing - (Cup + Coffee)

    // Constraints for HEAT and TEMPERATURE
    HEAT_OF_COFFEE != HEAT_OF_CUP
    TEMPERATURE_OF_COFFEE != TEMPERATURE_OF_CUP

    // Complete hasProperty relations
    Coffee.hasProperty = TEMPERATURE_OF_COFFEE + HEAT_OF_COFFEE
    Cup.hasProperty = TEMPERATURE_OF_CUP + HEAT_OF_CUP

    // Complete influences relations
    HEAT_OF_COFFEE.influences = TEMPERATURE_OF_COFFEE
    HEAT_OF_CUP.influences = TEMPERATURE_OF_CUP

    // greaterThan constraints
    all h: HEAT | 
        lone h.greaterThan 
    // with the restriction on self-links
    no h.greaterThan.h
    // and differing from its converse
    all h1, h2: HEAT | 
        h1.greaterThan = h2.greaterThan implies h1 = h2
}

fact {
    // touches relation
    no ThermalThing.touches.Self
    // Symmetric property of touches
    all t: ThermalThing | 
        t.touches = Cup or t.touches = Coffee implies 
        Cup.touches = t or Coffee.touches = t
}

fact {
    // Conditions for greaterThan links
    one t: ThermalThing | 
        t.touches != Cup and t.touches != Coffee implies 
        no greaterThan and no HeatFlow
}

fact {
    // Constraints for touches and greaterThan conditions
    all t: ThermalThing | 
        t.touches = Cup or t.touches = Coffee iff 
        (greaterThan consists exactly of {(HEAT_OF_COFFEE, HEAT_OF_CUP)} or 
        greaterThan consists exactly of {(HEAT_OF_CUP, HEAT_OF_COFFEE)} or 
        greaterThan != {(HEAT_OF_COFFEE, HEAT_OF_CUP) + (HEAT_OF_CUP, HEAT_OF_COFFEE)})
}

fact {
    // Increases and decreases relations
    all t: ThermalThing | 
        t.touches = Cup or t.touches = Coffee and 
        greaterThan != {(HEAT_OF_COFFEE, HEAT_OF_CUP) + (HEAT_OF_CUP, HEAT_OF_COFFEE)} implies 
        increases != {HeatFlow, HEAT_OF_COFFEE} and 
        decreases != {HeatFlow, HEAT_OF_CUP}
}

fact {
    // State assignments and transitions
    all t: ThermalThing | 
        t.touches = Cup or t.touches = Coffee and 
        greaterThan consists exactly of {(HEAT_OF_CUP, HEAT_OF_COFFEE)} implies 
        state[HEAT_OF_COFFEE] = INCREASING and 
        state[TEMPERATURE_OF_COFFEE] = INCREASING and 
        state[HEAT_OF_CUP] = DECREASING and 
        state[TEMPERATURE_OF_CUP] = DECREASING 
        implies 
        increases = {HeatFlow, HEAT_OF_COFFEE} and 
        decreases = {HeatFlow, HEAT_OF_CUP}
}

fact {
    all t: ThermalThing | 
        t.touches = Cup or t.touches = Coffee and 
        greaterThan consists exactly of {(HEAT_OF_COFFEE, HEAT_OF_CUP)} implies 
        state[HEAT_OF_COFFEE] = DECREASING and 
        state[TEMPERATURE_OF_COFFEE] = DECREASING and 
        state[HEAT_OF_CUP] = INCREASING and 
        state[TEMPERATURE_OF_CUP] = INCREASING 
        implies 
        decreases = {HeatFlow, HEAT_OF_COFFEE} and 
        increases = {HeatFlow, HEAT_OF_CUP}
}