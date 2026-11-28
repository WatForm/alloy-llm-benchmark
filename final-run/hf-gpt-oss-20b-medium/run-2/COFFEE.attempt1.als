sig Thing {
    touches: one Thing
    hasProperty: set Property
}

sig Property {
    state: one QuallitativeState
    influences: set Property
}

sig ThermalThing extends Thing {}
sig ThermalProperty extends Property {}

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

sig HeatFlow extends Process {}

sig QuallitativeState {}
one sig INCREASING extends QuallitativeState {}
one sig DECREASING extends QuallitativeState {}
one sig NOCHANGE extends QuallitativeState {}

fact ThermalThingsExistOnly2 {
    #ThermalThing = 2
    Cup in ThermalThing
    Coffee in ThermalThing
    Cup != Coffee
    all t: ThermalThing | t = Cup or t = Coffee
}

fact SubstanceCount {
    #Substance = 1
}

fact CoffeeIsOnlySubstance {
    Coffee in Substance
    all s: Substance | s = Coffee
}

fact CupCount {
    #Cup = 1
}

fact HeatFlowCount {
    #HeatFlow = 1
}

fact TouchSelfNone {
    all t: Thing | t.touches != t
}

fact TouchSymmetry {
    all t: Thing | t.touches.touches = t
}

fact CupTouchesCoffee {
    Cup.touches = Coffee
    Coffee.touches = Cup
}

fact CompleteHasProperty {
    all t: Thing | 
        (t = Cup => t.hasProperty = TEMPERATURE_OF_CUP + HEAT_OF_CUP) &&
        (t = Coffee => t.hasProperty = TEMPERATURE_OF_COFFEE + HEAT_OF_COFFEE)
}

fact CompleteInfluences {
    all p: Property |
        (p = HEAT_OF_COFFEE => p.influences = TEMPERATURE_OF_COFFEE) &&
        (p = HEAT_OF_CUP => p.influences = TEMPERATURE_OF_CUP)
}

fact GreaterThanConstraints {
    all h: HEAT | h !in h.greaterThan
    all h: HEAT | #(h.greaterThan) <= 1
    all a,b: HEAT | a in b.greaterThan implies b !in a.greaterThan
    let gt = { (a,b) | b in a.greaterThan | } in
    gt != { (a,b) | a in b.greaterThan | }
}

fact ProcessIncreasesDecreases {
    all p: Process | #(p.increases) = 1
    all p: Process | #(p.decreases) = 1
}

fact GreaterThanCaseAssignments {
    let gt = { (a,b) | b in a.greaterThan | } in
    gt = {HEAT_OF_COFFEE -> HEAT_OF_CUP} implies (
        HEAT_OF_COFFEE.state = INCREASING
        && TEMPERATURE_OF_COFFEE.state = INCREASING
        && HEAT_OF_CUP.state = DECREASING
        && TEMPERATURE_OF_CUP.state = DECREASING
        && HeatFlow.increases = HEAT_OF_COFFEE
        && HeatFlow.decreases = HEAT_OF_CUP
    )
    gt = {HEAT_OF_CUP -> HEAT_OF_COFFEE} implies (
        HEAT_OF_COFFEE.state = DECREASING
        && TEMPERATURE_OF_COFFEE.state = DECREASING
        && HEAT_OF_CUP.state = INCREASING
        && TEMPERATURE_OF_CUP.state = INCREASING
        && HeatFlow.increases = HEAT_OF_CUP
        && HeatFlow.decreases = HEAT_OF_COFFEE
    )
}

fact InequalityIncreasesDecreases {
    let gt = { (a,b) | b in a.greaterThan | } in
    gt != {HEAT_OF_COFFEE -> HEAT_OF_CUP} &&
    gt != {HEAT_OF_CUP -> HEAT_OF_COFFEE} &&
    gt != ({HEAT_OF_COFFEE -> HEAT_OF_CUP} + {HEAT_OF_CUP -> HEAT_OF_COFFEE}) implies
        not ( (HeatFlow.increases = HEAT_OF_COFFEE && HeatFlow.decreases = HEAT_OF_CUP) ||
              (HeatFlow.increases = HEAT_OF_CUP && HeatFlow.decreases = HEAT_OF_COFFEE) )
}