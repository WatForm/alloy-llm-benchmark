sig QuallitativeState {}

one sig INCREASING extends QuallitativeState {}
one sig DECREASING extends QuallitativeState {}
one sig NOCHANGE extends QuallitativeState {}

sig Property {
    influences: Property,
    state: QuallitativeState
}

sig ThermalProperty extends Property {}

sig HEAT extends ThermalProperty {
    greaterThan: HEAT
}

one sig HEAT_OF_COFFEE extends HEAT {}
one sig HEAT_OF_CUP extends HEAT {}

sig TEMPERATURE extends ThermalProperty {}

one sig TEMPERATURE_OF_COFFEE extends TEMPERATURE {}
one sig TEMPERATURE_OF_CUP extends TEMPERATURE {}

sig Thing {
    touches: Thing,
    hasProperty: Property
}

sig ThermalThing extends Thing {}

sig Substance extends ThermalThing {}

one sig Coffee extends Substance {}
one sig Cup extends ThermalThing {}

sig Process {
    increases: HEAT,
    decreases: HEAT
}

one sig HeatFlow extends Process {}

fact {
    QuallitativeState = INCREASING + DECREASING + NOCHANGE
    Thing = ThermalThing
    ThermalThing = Coffee + Cup
    Substance = Coffee
    Property = ThermalProperty
    Process = HeatFlow
    HEAT & TEMPERATURE = none
}

fact {
    all t: Thing | #t.touches = 1
    touches & iden = none
    touches = touches~
}

fact {
    all p: Property | #p.state = 1
}

fact {
    all p: Process | #p.increases = 1 && #p.decreases = 1
}

fact {
    all h: HEAT | #h.greaterThan <= 1
    greaterThan & iden = none
    greaterThan != greaterThan~
}

fact {
    hasProperty = (Coffee -> TEMPERATURE_OF_COFFEE) + (Coffee -> HEAT_OF_COFFEE) + (Cup -> TEMPERATURE_OF_CUP) + (Cup -> HEAT_OF_CUP)
}

fact {
    influences = (HEAT_OF_COFFEE -> TEMPERATURE_OF_COFFEE) + (HEAT_OF_CUP -> TEMPERATURE_OF_CUP)
}

fact {
    all t: ThermalThing | (t.touches != Cup && t.touches != Coffee) => greaterThan = none
}

fact {
    all t: ThermalThing | t.touches in (Cup + Coffee) <=> (greaterThan = (HEAT_OF_COFFEE -> HEAT_OF_CUP) || greaterThan = (HEAT_OF_CUP -> HEAT_OF_COFFEE) || greaterThan != ((HEAT_OF_COFFEE -> HEAT_OF_CUP) + (HEAT_OF_CUP -> HEAT_OF_COFFEE)))
}

fact {
    all t: ThermalThing | (t.touches in (Cup + Coffee) && greaterThan != ((HEAT_OF_COFFEE -> HEAT_OF_CUP) + (HEAT_OF_CUP -> HEAT_OF_COFFEE))) => (increases != ((HeatFlow -> HEAT_OF_COFFEE) + (HeatFlow -> HEAT_OF_CUP)) && decreases != ((HeatFlow -> HEAT_OF_COFFEE) + (HeatFlow -> HEAT_OF_CUP)))
}

fact {
    all t: ThermalThing | (t.touches in (Cup + Coffee) && greaterThan = (HEAT_OF_CUP -> HEAT_OF_COFFEE)) => (state = ((HEAT_OF_COFFEE -> INCREASING) + (TEMPERATURE_OF_COFFEE -> INCREASING) + (HEAT_OF_CUP -> DECREASING) + (TEMPERATURE_OF_CUP -> DECREASING)) && increases = (HeatFlow -> HEAT_OF_COFFEE) && decreases = (HeatFlow -> HEAT_OF_CUP))
}

fact {
    all t: ThermalThing | (t.touches in (Cup + Coffee) && greaterThan = (HEAT_OF_COFFEE -> HEAT_OF_CUP)) => (state = ((HEAT_OF_COFFEE -> DECREASING) + (TEMPERATURE_OF_COFFEE -> DECREASING) + (HEAT_OF_CUP -> INCREASING) + (TEMPERATURE_OF_CUP -> INCREASING)) && decreases = (HeatFlow -> HEAT_OF_COFFEE) && increases = (HeatFlow -> HEAT_OF_CUP))
}