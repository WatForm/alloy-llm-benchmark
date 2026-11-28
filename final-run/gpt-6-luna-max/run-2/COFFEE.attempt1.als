abstract sig QuallitativeState {}
one sig INCREASING, DECREASING, NOCHANGE extends QuallitativeState {}

sig Property {
    influences: set Property,
    state: one QuallitativeState
}

sig ThermalProperty in Property {}
sig HEAT extends ThermalProperty {
    greaterThan: lone HEAT
}
sig TEMPERATURE extends ThermalProperty {}

one sig HEAT_OF_COFFEE, HEAT_OF_CUP extends HEAT {}
one sig TEMPERATURE_OF_COFFEE, TEMPERATURE_OF_CUP extends TEMPERATURE {}

sig Thing {
    touches: one Thing,
    hasProperty: set Property
}
sig ThermalThing in Thing {}
one sig Substance, Cup extends ThermalThing {}
one sig Coffee extends Substance {}

abstract sig Process {
    increases: one HEAT,
    decreases: one HEAT
}
lone sig HeatFlow extends Process {}

fact { no (Thing & Property) }
fact { no (Thing & QuallitativeState) }
fact { no (Thing & Process) }
fact { no (Property & QuallitativeState) }
fact { no (Property & Process) }
fact { no (QuallitativeState & Process) }

fact { Thing = ThermalThing }
fact { Property = ThermalProperty }
fact { ThermalThing = Substance + Cup }
fact { Substance = Coffee }
fact { Substance != Cup }
fact { no (HEAT & TEMPERATURE) }

fact { no (iden & touches) }
fact { touches = ~touches }
fact { no (iden & greaterThan) }
fact { greaterThan != ~greaterThan }

fact {
    hasProperty =
        (Coffee -> (TEMPERATURE_OF_COFFEE + HEAT_OF_COFFEE)) +
        (Cup -> (TEMPERATURE_OF_CUP + HEAT_OF_CUP))
}

fact {
    influences =
        (HEAT_OF_COFFEE -> TEMPERATURE_OF_COFFEE) +
        (HEAT_OF_CUP -> TEMPERATURE_OF_CUP)
}

fact {
    (some t: ThermalThing | no (t.touches & (Cup + Coffee)))
    implies
    (no greaterThan and no HeatFlow)
}

fact {
    all t: ThermalThing |
        (t.touches in (Cup + Coffee)) iff
        (
            (greaterThan = (HEAT_OF_COFFEE -> HEAT_OF_CUP)) or
            (greaterThan = (HEAT_OF_CUP -> HEAT_OF_COFFEE)) or
            (greaterThan !=
                ((HEAT_OF_COFFEE -> HEAT_OF_CUP) +
                 (HEAT_OF_CUP -> HEAT_OF_COFFEE)))
        )
}

fact {
    all t: ThermalThing |
        ((t.touches in (Cup + Coffee)) and
         (greaterThan !=
            ((HEAT_OF_COFFEE -> HEAT_OF_CUP) +
             (HEAT_OF_CUP -> HEAT_OF_COFFEE))))
        implies
        ((increases != (HeatFlow -> (HEAT_OF_COFFEE + HEAT_OF_CUP))) and
         (decreases != (HeatFlow -> (HEAT_OF_COFFEE + HEAT_OF_CUP))))
}

fact {
    all t: ThermalThing |
        ((t.touches in (Cup + Coffee)) and
         (greaterThan = (HEAT_OF_CUP -> HEAT_OF_COFFEE)))
        implies
        (
            (state =
                ((HEAT_OF_COFFEE -> INCREASING) +
                 (TEMPERATURE_OF_COFFEE -> INCREASING) +
                 (HEAT_OF_CUP -> DECREASING) +
                 (TEMPERATURE_OF_CUP -> DECREASING))) and
            (increases = (HeatFlow -> HEAT_OF_COFFEE)) and
            (decreases = (HeatFlow -> HEAT_OF_CUP))
        )
}

fact {
    all t: ThermalThing |
        ((t.touches in (Cup + Coffee)) and
         (greaterThan = (HEAT_OF_COFFEE -> HEAT_OF_CUP)))
        implies
        (
            (state =
                ((HEAT_OF_COFFEE -> DECREASING) +
                 (TEMPERATURE_OF_COFFEE -> DECREASING) +
                 (HEAT_OF_CUP -> INCREASING) +
                 (TEMPERATURE_OF_CUP -> INCREASING))) and
            (decreases = (HeatFlow -> HEAT_OF_COFFEE)) and
            (increases = (HeatFlow -> HEAT_OF_CUP))
        )
}