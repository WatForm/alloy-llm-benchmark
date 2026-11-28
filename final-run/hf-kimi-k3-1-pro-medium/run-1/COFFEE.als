abstract sig Thing {
    touches: one Thing,
    hasProperty: set Property
}

abstract sig Property {
    influences: set Property,
    state: one QuallitativeState
}

enum QuallitativeState {
    INCREASING,
    DECREASING,
    NOCHANGE
}

abstract sig Process {
    increases: one HEAT,
    decreases: one HEAT
}

abstract sig ThermalThing extends Thing {}

one sig Substance extends ThermalThing {}
one sig Cup extends ThermalThing {}
one sig Coffee in Substance {}

sig ThermalProperty extends Property {}

sig HEAT in ThermalProperty {
    greaterThan: lone HEAT
}

sig TEMPERATURE in ThermalProperty {}

one sig TEMPERATURE_OF_COFFEE, TEMPERATURE_OF_CUP in TEMPERATURE {}
one sig HEAT_OF_COFFEE, HEAT_OF_CUP in HEAT {}

one sig HeatFlow extends Process {}

fact {
    disj[HEAT, TEMPERATURE]
    disj[TEMPERATURE_OF_COFFEE, TEMPERATURE_OF_CUP]
    disj[HEAT_OF_COFFEE, HEAT_OF_CUP]

    no (touches & iden)
    touches = ~touches

    no (greaterThan & iden)
    greaterThan != ~greaterThan

    hasProperty =
        Coffee -> TEMPERATURE_OF_COFFEE +
        Coffee -> HEAT_OF_COFFEE +
        Cup -> TEMPERATURE_OF_CUP +
        Cup -> HEAT_OF_CUP

    influences =
        HEAT_OF_COFFEE -> TEMPERATURE_OF_COFFEE +
        HEAT_OF_CUP -> TEMPERATURE_OF_CUP

    (some t: ThermalThing | t.touches not in (Cup + Coffee)) implies {
        no greaterThan
        no HeatFlow
    }

    all t: ThermalThing |
        (t.touches in (Cup + Coffee)) iff (
            greaterThan = HEAT_OF_COFFEE -> HEAT_OF_CUP
            or greaterThan = HEAT_OF_CUP -> HEAT_OF_COFFEE
            or greaterThan != (
                HEAT_OF_COFFEE -> HEAT_OF_CUP +
                HEAT_OF_CUP -> HEAT_OF_COFFEE
            )
        )

    ((some t: ThermalThing | t.touches in (Cup + Coffee))
        and greaterThan != (
            HEAT_OF_COFFEE -> HEAT_OF_CUP +
            HEAT_OF_CUP -> HEAT_OF_COFFEE
        )) implies {
            increases != (
                HeatFlow -> HEAT_OF_COFFEE +
                HeatFlow -> HEAT_OF_CUP
            )
            decreases != (
                HeatFlow -> HEAT_OF_COFFEE +
                HeatFlow -> HEAT_OF_CUP
            )
        }

    ((some t: ThermalThing | t.touches in (Cup + Coffee))
        and greaterThan = HEAT_OF_CUP -> HEAT_OF_COFFEE) implies {
            state =
                HEAT_OF_COFFEE -> INCREASING +
                TEMPERATURE_OF_COFFEE -> INCREASING +
                HEAT_OF_CUP -> DECREASING +
                TEMPERATURE_OF_CUP -> DECREASING
            increases = HeatFlow -> HEAT_OF_COFFEE
            decreases = HeatFlow -> HEAT_OF_CUP
        }

    ((some t: ThermalThing | t.touches in (Cup + Coffee))
        and greaterThan = HEAT_OF_COFFEE -> HEAT_OF_CUP) implies {
            state =
                HEAT_OF_COFFEE -> DECREASING +
                TEMPERATURE_OF_COFFEE -> DECREASING +
                HEAT_OF_CUP -> INCREASING +
                TEMPERATURE_OF_CUP -> INCREASING
            decreases = HeatFlow -> HEAT_OF_COFFEE
            increases = HeatFlow -> HEAT_OF_CUP
        }
}