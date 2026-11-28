abstract sig Thing {
    touches: one Thing,
    hasProperty: set Property
}

abstract sig Property {
    influences: set Property,
    state: one QuallitativeState
}

abstract sig QuallitativeState {}
one sig INCREASING, DECREASING, NOCHANGE extends QuallitativeState {}

sig ThermalThing extends Thing {}
one sig Substance, Cup extends ThermalThing {}
one sig Coffee extends Substance {}

sig ThermalProperty extends Property {}
sig HEAT extends ThermalProperty {
    greaterThan: lone HEAT
}
sig TEMPERATURE extends ThermalProperty {}
one sig TEMPERATURE_OF_COFFEE, TEMPERATURE_OF_CUP extends TEMPERATURE {}
one sig HEAT_OF_COFFEE, HEAT_OF_CUP extends HEAT {}

abstract sig Process {
    increases: one HEAT,
    decreases: one HEAT
}
one sig HeatFlow extends Process {}

fact {
    no (greaterThan & iden)
    greaterThan != ~greaterThan

    no (touches & iden)
    touches = ~touches

    hasProperty = (Coffee -> (TEMPERATURE_OF_COFFEE + HEAT_OF_COFFEE))
                + (Cup -> (TEMPERATURE_OF_CUP + HEAT_OF_CUP))

    influences = (HEAT_OF_COFFEE -> TEMPERATURE_OF_COFFEE)
               + (HEAT_OF_CUP -> TEMPERATURE_OF_CUP)
}

fact {
    (some t: ThermalThing | no (t.touches & (Cup + Coffee))) implies {
        no greaterThan
        no HeatFlow
    }

    let forward = HEAT_OF_COFFEE -> HEAT_OF_CUP,
        backward = HEAT_OF_CUP -> HEAT_OF_COFFEE |
        all t: ThermalThing | {
            (t.touches in (Cup + Coffee)) iff
                (greaterThan = forward or greaterThan = backward or
                 greaterThan != (forward + backward))

            (t.touches in (Cup + Coffee) and greaterThan != (forward + backward)) implies {
                increases != (HeatFlow -> (HEAT_OF_COFFEE + HEAT_OF_CUP))
                decreases != (HeatFlow -> (HEAT_OF_COFFEE + HEAT_OF_CUP))
            }

            (t.touches in (Cup + Coffee) and greaterThan = backward) implies {
                state = ((HEAT_OF_COFFEE + TEMPERATURE_OF_COFFEE) -> INCREASING)
                      + ((HEAT_OF_CUP + TEMPERATURE_OF_CUP) -> DECREASING)
                increases = (HeatFlow -> HEAT_OF_COFFEE)
                decreases = (HeatFlow -> HEAT_OF_CUP)
            }

            (t.touches in (Cup + Coffee) and greaterThan = forward) implies {
                state = ((HEAT_OF_COFFEE + TEMPERATURE_OF_COFFEE) -> DECREASING)
                      + ((HEAT_OF_CUP + TEMPERATURE_OF_CUP) -> INCREASING)
                decreases = (HeatFlow -> HEAT_OF_COFFEE)
                increases = (HeatFlow -> HEAT_OF_CUP)
            }
        }
}