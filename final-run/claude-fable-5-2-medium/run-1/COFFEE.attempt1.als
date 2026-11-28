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

abstract sig Process {
  increases: one HEAT,
  decreases: one HEAT
}

lone sig HeatFlow extends Process {}

sig ThermalThing extends Thing {}
abstract one sig Substance extends ThermalThing {}
one sig Cup extends ThermalThing {}
one sig Coffee extends Substance {}

sig ThermalProperty extends Property {}
sig HEAT extends ThermalProperty {
  greaterThan: lone HEAT
}
sig TEMPERATURE extends ThermalProperty {}

one sig TEMPERATURE_OF_COFFEE, TEMPERATURE_OF_CUP extends TEMPERATURE {}
one sig HEAT_OF_COFFEE, HEAT_OF_CUP extends HEAT {}

fact GreaterThanConstraints {
  no iden & greaterThan
  greaterThan != ~greaterThan
}

fact TouchesConstraints {
  no iden & touches
  touches = ~touches
}

fact Structure {
  hasProperty = Coffee -> TEMPERATURE_OF_COFFEE + Coffee -> HEAT_OF_COFFEE
              + Cup -> TEMPERATURE_OF_CUP + Cup -> HEAT_OF_CUP
  influences = HEAT_OF_COFFEE -> TEMPERATURE_OF_COFFEE
             + HEAT_OF_CUP -> TEMPERATURE_OF_CUP
}

fact NoContact {
  all t: ThermalThing |
    (t.touches != Cup and t.touches != Coffee)
      implies (no greaterThan and no HeatFlow)
}

fact ContactIff {
  all t: ThermalThing |
    (t.touches = Cup or t.touches = Coffee) iff
      (greaterThan = HEAT_OF_COFFEE -> HEAT_OF_CUP
       or greaterThan = HEAT_OF_CUP -> HEAT_OF_COFFEE
       or greaterThan != (HEAT_OF_COFFEE -> HEAT_OF_CUP + HEAT_OF_CUP -> HEAT_OF_COFFEE))
}

fact NotBothDirections {
  all t: ThermalThing |
    ((t.touches = Cup or t.touches = Coffee)
      and greaterThan != (HEAT_OF_COFFEE -> HEAT_OF_CUP + HEAT_OF_CUP -> HEAT_OF_COFFEE))
    implies
      (increases != (HeatFlow -> HEAT_OF_COFFEE + HeatFlow -> HEAT_OF_CUP)
       and decreases != (HeatFlow -> HEAT_OF_COFFEE + HeatFlow -> HEAT_OF_CUP))
}

fact CupHotter {
  all t: ThermalThing |
    ((t.touches = Cup or t.touches = Coffee)
      and greaterThan = HEAT_OF_CUP -> HEAT_OF_COFFEE)
    implies
      (state = HEAT_OF_COFFEE -> INCREASING + TEMPERATURE_OF_COFFEE -> INCREASING
             + HEAT_OF_CUP -> DECREASING + TEMPERATURE_OF_CUP -> DECREASING
       and increases = HeatFlow -> HEAT_OF_COFFEE
       and decreases = HeatFlow -> HEAT_OF_CUP)
}

fact CoffeeHotter {
  all t: ThermalThing |
    ((t.touches = Cup or t.touches = Coffee)
      and greaterThan = HEAT_OF_COFFEE -> HEAT_OF_CUP)
    implies
      (state = HEAT_OF_COFFEE -> DECREASING + TEMPERATURE_OF_COFFEE -> DECREASING
             + HEAT_OF_CUP -> INCREASING + TEMPERATURE_OF_CUP -> INCREASING
       and decreases = HeatFlow -> HEAT_OF_COFFEE
       and increases = HeatFlow -> HEAT_OF_CUP)
}