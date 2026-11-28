abstract sig Thing {}
abstract sig Property {}
sig QuallitativeState {}
one sig INCREASING extends QuallitativeState {}
one sig DECREASING extends QuallitativeState {}
one sig NOCHANGE extends QuallitativeState {}
abstract sig Process {}

sig ThermalThing extends Thing {}
one sig Cup extends ThermalThing {}
one sig Substance extends ThermalThing {}
one sig Coffee extends Substance {}

sig ThermalProperty extends Property {}
sig HEAT extends ThermalProperty {}
sig TEMPERATURE extends ThermalProperty {}
one sig HEAT_OF_COFFEE extends HEAT {}
one sig HEAT_OF_CUP extends HEAT {}
one sig TEMPERATURE_OF_COFFEE extends TEMPERATURE {}
one sig TEMPERATURE_OF_CUP extends TEMPERATURE {}

one sig HeatFlow extends Process {}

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

fact { QuallitativeState = INCREASING + DECREASING + NOCHANGE }
fact { Thing = ThermalThing }
fact { ThermalThing = Cup + Coffee }
fact { Substance = Coffee }
fact { Property = ThermalProperty }
fact { HEAT & TEMPERATURE = none }
fact { Process = HeatFlow }

fact { all t: Thing | #t.touches = 1 }
fact { all p: Property | #p.state = 1 }
fact { all p: Process | #p.increases = 1 }
fact { all p: Process | #p.decreases = 1 }
fact { all h: HEAT | #h.greaterThan <= 1 }

fact { no greaterThan & iden }
fact { greaterThan != ~greaterThan }
fact { no touches & iden }
fact { touches = ~touches }

fact {
    hasProperty = (Coffee -> (TEMPERATURE_OF_COFFEE + HEAT_OF_COFFEE))
                + (Cup -> (TEMPERATURE_OF_CUP + HEAT_OF_CUP))
}

fact {
    influences = (HEAT_OF_COFFEE -> TEMPERATURE_OF_COFFEE)
               + (HEAT_OF_CUP -> TEMPERATURE_OF_CUP)
}

fact {
    all t: ThermalThing |
        (t.touches != Cup and t.touches != Coffee)
        implies (greaterThan = none and HeatFlow = none)
}

fact {
    all t: ThermalThing |
        (t.touches = Cup or t.touches = Coffee)
        iff
        (greaterThan = (HEAT_OF_COFFEE -> HEAT_OF_CUP)
         or greaterThan = (HEAT_OF_CUP -> HEAT_OF_COFFEE)
         or greaterThan != (HEAT_OF_COFFEE -> HEAT_OF_CUP) + (HEAT_OF_CUP -> HEAT_OF_COFFEE))
}

fact {
    (exists t: ThermalThing | t.touches = Cup or t.touches = Coffee)
    and greaterThan != (HEAT_OF_COFFEE -> HEAT_OF_CUP) + (HEAT_OF_CUP -> HEAT_OF_COFFEE)
    implies
    (
        increases != (HeatFlow -> HEAT_OF_COFFEE) + (HeatFlow -> HEAT_OF_CUP)
        and decreases != (HeatFlow -> HEAT_OF_COFFEE) + (HeatFlow -> HEAT_OF_CUP)
    )
}

fact {
    (exists t: ThermalThing | t.touches = Cup or t.touches = Coffee)
    and greaterThan = (HEAT_OF_CUP -> HEAT_OF_COFFEE)
    implies
    (
        state = (HEAT_OF_COFFEE -> INCREASING) + (TEMPERATURE_OF_COFFEE -> INCREASING)
              + (HEAT_OF_CUP -> DECREASING) + (TEMPERATURE_OF_CUP -> DECREASING)
        and increases = (HeatFlow -> HEAT_OF_COFFEE)
        and decreases = (HeatFlow -> HEAT_OF_CUP)
    )
}

fact {
    (exists t: ThermalThing | t.touches = Cup or t.touches = Coffee)
    and greaterThan = (HEAT_OF_COFFEE -> HEAT_OF_CUP)
    implies
    (
        state = (HEAT_OF_COFFEE -> DECREASING) + (TEMPERATURE_OF_COFFEE -> DECREASING)
              + (HEAT_OF_CUP -> INCREASING) + (TEMPERATURE_OF_CUP -> INCREASING)
        and decreases = (HeatFlow -> HEAT_OF_COFFEE)
        and increases = (HeatFlow -> HEAT_OF_CUP)
    )
}