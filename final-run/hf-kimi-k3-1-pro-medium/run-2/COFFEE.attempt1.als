abstract sig Thing {
    touches: one Thing,
    hasProperty: set Property
}

abstract sig Property {
    influences: set Property,
    state: one QuallitativeState
}

abstract sig QuallitativeState {}

abstract sig Process {
    increases: one HEAT,
    decreases: one HEAT
}

sig ThermalThing extends Thing {}

one sig Substance extends ThermalThing {}
one sig Cup extends ThermalThing {}
one sig Coffee extends Substance {}

sig ThermalProperty extends Property {}

sig HEAT extends ThermalProperty {
    greaterThan: lone HEAT
}

sig TEMPERATURE extends ThermalProperty {}

one sig TEMPERATURE_OF_COFFEE extends TEMPERATURE {}
one sig TEMPERATURE_OF_CUP extends TEMPERATURE {}
one sig HEAT_OF_COFFEE extends HEAT {}
one sig HEAT_OF_CUP extends HEAT {}

one sig INCREASING extends QuallitativeState {}
one sig DECREASING extends QuallitativeState {}
one sig NOCHANGE extends QuallitativeState {}

one sig HeatFlow extends Process {}

fact {
    ThermalThing = Coffee + Cup
}

fact {
    hasProperty =
        Coffee -> (TEMPERATURE_OF_COFFEE + HEAT_OF_COFFEE) +
        Cup -> (TEMPERATURE_OF_CUP + HEAT_OF_CUP)

    influences =
        HEAT_OF_COFFEE -> TEMPERATURE_OF_COFFEE +
        HEAT_OF_CUP -> TEMPERATURE_OF_CUP
}

fact {
    no iden & touches
    touches = ~touches

    no iden & greaterThan
    greaterThan != ~greaterThan
}

fact {
    (some t: ThermalThing | no t.touches & (Cup + Coffee)) implies
        (no greaterThan and no HeatFlow)
}

fact {
    all t: ThermalThing |
        (t.touches in Cup + Coffee) iff (
            greaterThan = HEAT_OF_COFFEE -> HEAT_OF_CUP or
            greaterThan = HEAT_OF_CUP -> HEAT_OF_COFFEE or
            greaterThan != (
                HEAT_OF_COFFEE -> HEAT_OF_CUP +
                HEAT_OF_CUP -> HEAT_OF_COFFEE
            )
        )
}

fact {
    all t: ThermalThing |
        (t.touches in Cup + Coffee and
         greaterThan != (
             HEAT_OF_COFFEE -> HEAT_OF_CUP +
             HEAT_OF_CUP -> HEAT_OF_COFFEE
         )) implies (
            increases != HeatFlow -> (HEAT_OF_COFFEE + HEAT_OF_CUP) and
            decreases != HeatFlow -> (HEAT_OF_COFFEE + HEAT_OF_CUP)
        )
}

fact {
    all t: ThermalThing |
        (t.touches in Cup + Coffee and
         greaterThan = HEAT_OF_CUP -> HEAT_OF_COFFEE) implies (
            state =
                (HEAT_OF_COFFEE + TEMPERATURE_OF_COFFEE) -> INCREASING +
                (HEAT_OF_CUP + TEMPERATURE_OF_CUP) -> DECREASING and
            increases = HeatFlow -> HEAT_OF_COFFEE and
            decreases = HeatFlow -> HEAT_OF_CUP
        )
}

fact {
    all t: ThermalThing |
        (t.touches in Cup + Coffee and
         greaterThan = HEAT_OF_COFFEE -> HEAT_OF_CUP) implies (
            state =
                (HEAT_OF_COFFEE + TEMPERATURE_OF_COFFEE) -> DECREASING +
                (HEAT_OF_CUP + TEMPERATURE_OF_CUP) -> INCREASING and
            decreases = HeatFlow -> HEAT_OF_COFFEE and
            increases = HeatFlow -> HEAT_OF_CUP
        )
}