sig ThermalThing {}

sig Thing in ThermalThing {
    touches: one Thing,
    hasProperty: set Property
}

sig ThermalProperty {}

sig Property in ThermalProperty {
    influences: set Property,
    state: one QuallitativeState
}

sig QuallitativeState {}

one sig INCREASING in QuallitativeState {}
one sig DECREASING in QuallitativeState {}
one sig NOCHANGE in QuallitativeState {}

sig Process {
    increases: one HEAT,
    decreases: one HEAT
}

sig HEAT in ThermalProperty {
    greaterThan: lone HEAT
}

sig TEMPERATURE in ThermalProperty {}

one sig TEMPERATURE_OF_COFFEE in TEMPERATURE {}
one sig TEMPERATURE_OF_CUP in TEMPERATURE {}
one sig HEAT_OF_COFFEE in HEAT {}
one sig HEAT_OF_CUP in HEAT {}

one sig Cup in Thing {}
one sig Coffee in Thing {}
sig Substance in ThermalThing {}
one sig HeatFlow in Process {}

fact {
    QuallitativeState = INCREASING + DECREASING + NOCHANGE
    ThermalThing = Cup + Coffee
    Substance = Coffee
    Process = HeatFlow
}

fact {
    no iden & touches
    touches = ~touches
}

fact {
    no iden & greaterThan
    greaterThan != ~greaterThan
}

fact {
    hasProperty = (Coffee -> TEMPERATURE_OF_COFFEE) + (Coffee -> HEAT_OF_COFFEE) + (Cup -> TEMPERATURE_OF_CUP) + (Cup -> HEAT_OF_CUP)
}

fact {
    influences = (HEAT_OF_COFFEE -> TEMPERATURE_OF_COFFEE) + (HEAT_OF_CUP -> TEMPERATURE_OF_CUP)
}

fact {
    (some t: Thing | t.touches not in (Cup + Coffee)) implies (no greaterThan and HeatFlow not in Process)
}

fact {
    all t: Thing |
        (t.touches in (Cup + Coffee)) iff
        (greaterThan = (HEAT_OF_COFFEE -> HEAT_OF_CUP) or
         greaterThan = (HEAT_OF_CUP -> HEAT_OF_COFFEE) or
         greaterThan != (HEAT_OF_COFFEE -> HEAT_OF_CUP) + (HEAT_OF_CUP -> HEAT_OF_COFFEE))
}

fact {
    all t: Thing |
        (t.touches in (Cup + Coffee) and greaterThan != (HEAT_OF_COFFEE -> HEAT_OF_CUP) + (HEAT_OF_CUP -> HEAT_OF_COFFEE))
        implies
        (increases != (HeatFlow -> HEAT_OF_COFFEE) + (HeatFlow -> HEAT_OF_CUP) and
         decreases != (HeatFlow -> HEAT_OF_COFFEE) + (HeatFlow -> HEAT_OF_CUP))
}

fact {
    all t: Thing |
        (t.touches in (Cup + Coffee) and greaterThan = (HEAT_OF_CUP -> HEAT_OF_COFFEE))
        implies
        (state = (HEAT_OF_COFFEE -> INCREASING) + (TEMPERATURE_OF_COFFEE -> INCREASING) + (HEAT_OF_CUP -> DECREASING) + (TEMPERATURE_OF_CUP -> DECREASING) and
         increases = (HeatFlow -> HEAT_OF_COFFEE) and
         decreases = (HeatFlow -> HEAT_OF_CUP))
}

fact {
    all t: Thing |
        (t.touches in (Cup + Coffee) and greaterThan = (HEAT_OF_COFFEE -> HEAT_OF_CUP))
        implies
        (state = (HEAT_OF_COFFEE -> DECREASING) + (TEMPERATURE_OF_COFFEE -> DECREASING) + (HEAT_OF_CUP -> INCREASING) + (TEMPERATURE_OF_CUP -> INCREASING) and
         decreases = (HeatFlow -> HEAT_OF_COFFEE) and
         increases = (HeatFlow -> HEAT_OF_CUP))
}