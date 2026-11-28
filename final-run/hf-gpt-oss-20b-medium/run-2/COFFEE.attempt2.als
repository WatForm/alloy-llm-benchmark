sig Thing {
    touches: one Thing
    hasProperty: set Property
}
sig Property {
    influences: set Property
    state: one QuallitativeState
}
sig QuallitativeState {}
sig Process {}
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
    all t: Thing | t.touches != t
}
fact TouchesCupCoffee {
    Cup.touches = Coffee
    Coffee.touches = Cup
}
fact OnlyTwoThermalThings {
    #ThermalThing = 2
    Cup in ThermalThing
    Coffee in ThermalThing
    Cup != Coffee
    all t: ThermalThing | t = Cup or t = Coffee
}
fact OnlyOneSubstance {
    #Substance = 1
}
fact CoffeeIsOnlySubstance {
    Coffee in Substance
    all s: Substance | s = Coffee
}
fact CupAndCoffeeCount {
    #Cup = 1
    #Coffee = 1
}
fact GreaterThanProperties {
    all h: HEAT | h !in h.greaterThan
    all h: HEAT | #(h.greaterThan) <= 1
    all a, b: HEAT | a in b.greaterThan implies b !in a.greaterThan
}
fact ProcessIncreasesDecreases {
    all p: Process | p.increases in HEAT
    all p: Process | p.decreases in HEAT
}
fact CompleteHasProperty {
    Cup.hasProperty = TEMPERATURE_OF_CUP + HEAT_OF_CUP
    Coffee.hasProperty = TEMPERATURE_OF_COFFEE + HEAT_OF_COFFEE
}
fact CompleteInfluences {
    HEAT_OF_COFFEE.influences = TEMPERATURE_OF_COFFEE
    HEAT_OF_CUP.influences = TEMPERATURE_OF_CUP
}
fact GreaterThanRelation {
    let gt = { a, b | b in a.greaterThan } |
    gt != { a, b | a in b.greaterThan }
}
fact TouchCondition {
    let gt = { a, b | b in a.greaterThan } |
    all t: ThermalThing | (t.touches = Cup or t.touches = Coffee) iff
        (gt = {HEAT_OF_COFFEE -> HEAT_OF_CUP} or
         gt = {HEAT_OF_CUP -> HEAT_OF_COFFEE} or
         gt != ({HEAT_OF_COFFEE -> HEAT_OF_CUP} + {HEAT_OF_CUP -> HEAT_OF_COFFEE}))
}
fact TouchAndGreaterThanImpact {
    let gt = { a, b | b in a.greaterThan } |
    all t: ThermalThing |
        (t.touches = Cup or t.touches = Coffee) and
        (gt != ({HEAT_OF_COFFEE -> HEAT_OF_CUP} + {HEAT_OF_CUP -> HEAT_OF_COFFEE})) implies
        (HeatFlow.increases != HEAT_OF_COFFEE or HeatFlow.increases != HEAT_OF_CUP or
         HeatFlow.decreases != HEAT_OF_COFFEE or HeatFlow.decreases != HEAT_OF_CUP)
}
fact StateAssignments1 {
    let gt = { a, b | b in a.greaterThan } |
    gt = {HEAT_OF_COFFEE -> HEAT_OF_CUP} implies
        (HEAT_OF_COFFEE.state = INCREASING and
         TEMPERATURE_OF_COFFEE.state = INCREASING and
         HEAT_OF_CUP.state = DECREASING and
         TEMPERATURE_OF_CUP.state = DECREASING and
         HeatFlow.increases = HEAT_OF_COFFEE and
         HeatFlow.decreases = HEAT_OF_CUP)
}
fact StateAssignments2 {
    let gt = { a, b | b in a.greaterThan } |
    gt = {HEAT_OF_CUP -> HEAT_OF_COFFEE} implies
        (HEAT_OF_COFFEE.state = DECREASING and
         TEMPERATURE_OF_COFFEE.state = DECREASING and
         HEAT_OF_CUP.state = INCREASING and
         TEMPERATURE_OF_CUP.state = INCREASING and
         HeatFlow.increases = HEAT_OF_CUP and
         HeatFlow.decreases = HEAT_OF_COFFEE)
}