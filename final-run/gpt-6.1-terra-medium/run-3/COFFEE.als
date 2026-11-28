sig Thing {
  touches: one Thing,
  hasProperty: set Property
}

sig Property {
  influences: set Property,
  state: one QuallitativeState
}

abstract sig QuallitativeState {}
one sig INCREASING, DECREASING, NOCHANGE extends QuallitativeState {}

sig Process {
  increases: one HEAT,
  decreases: one HEAT
}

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

one sig HeatFlow extends Process {}

fact {
  Thing = ThermalThing
  Substance = Coffee
  Property = ThermalProperty
  Process = HeatFlow

  no (iden & touches)
  touches = ~touches

  no (iden & greaterThan)
  greaterThan != ~greaterThan

  hasProperty =
    (Coffee -> TEMPERATURE_OF_COFFEE) +
    (Coffee -> HEAT_OF_COFFEE) +
    (Cup -> TEMPERATURE_OF_CUP) +
    (Cup -> HEAT_OF_CUP)

  influences =
    (HEAT_OF_COFFEE -> TEMPERATURE_OF_COFFEE) +
    (HEAT_OF_CUP -> TEMPERATURE_OF_CUP)

  all t: ThermalThing | {
    no (t.touches & (Cup + Coffee)) implies {
      no greaterThan
      no HeatFlow
    }

    some (t.touches & (Cup + Coffee)) iff (
      greaterThan = (HEAT_OF_COFFEE -> HEAT_OF_CUP) or
      greaterThan = (HEAT_OF_CUP -> HEAT_OF_COFFEE) or
      greaterThan != (
        (HEAT_OF_COFFEE -> HEAT_OF_CUP) +
        (HEAT_OF_CUP -> HEAT_OF_COFFEE)
      )
    )

    (some (t.touches & (Cup + Coffee)) and
      greaterThan != (
        (HEAT_OF_COFFEE -> HEAT_OF_CUP) +
        (HEAT_OF_CUP -> HEAT_OF_COFFEE)
      )) implies {
      increases != (HeatFlow -> (HEAT_OF_COFFEE + HEAT_OF_CUP))
      decreases != (HeatFlow -> (HEAT_OF_COFFEE + HEAT_OF_CUP))
    }

    (some (t.touches & (Cup + Coffee)) and
      greaterThan = (HEAT_OF_CUP -> HEAT_OF_COFFEE)) implies {
      state =
        ((HEAT_OF_COFFEE + TEMPERATURE_OF_COFFEE) -> INCREASING) +
        ((HEAT_OF_CUP + TEMPERATURE_OF_CUP) -> DECREASING)
      increases = (HeatFlow -> HEAT_OF_COFFEE)
      decreases = (HeatFlow -> HEAT_OF_CUP)
    }

    (some (t.touches & (Cup + Coffee)) and
      greaterThan = (HEAT_OF_COFFEE -> HEAT_OF_CUP)) implies {
      state =
        ((HEAT_OF_COFFEE + TEMPERATURE_OF_COFFEE) -> DECREASING) +
        ((HEAT_OF_CUP + TEMPERATURE_OF_CUP) -> INCREASING)
      decreases = (HeatFlow -> HEAT_OF_COFFEE)
      increases = (HeatFlow -> HEAT_OF_CUP)
    }
  }
}