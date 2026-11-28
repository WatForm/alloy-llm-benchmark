abstract sig QuallitativeState {}
one sig INCREASING, DECREASING, NOCHANGE extends QuallitativeState {}
fact QuallitativeStateExactly {
  QuallitativeState = INCREASING + DECREASING + NOCHANGE
}

abstract sig Property {
  influences: set Property,
  state: one QuallitativeState
}
abstract sig ThermalProperty extends Property {}
sig HEAT extends ThermalProperty {
  greaterThan: lone HEAT
}
sig TEMPERATURE extends ThermalProperty {}
fact PropertyIsThermal {
  Property = ThermalProperty
}
fact HeatTemperatureDisjoint {
  no (HEAT & TEMPERATURE)
}

abstract sig Thing {
  touches: one Thing,
  hasProperty: set Property
}
abstract sig ThermalThing extends Thing {}
one sig Substance extends ThermalThing {}
one sig Cup extends ThermalThing {}
one sig Coffee extends Substance {}
fact ThingIsThermal {
  Thing = ThermalThing
}

abstract sig Process {
  increases: one HEAT,
  decreases: one HEAT
}
lone sig HeatFlow extends Process {}
fact ProcessOnlyHeatFlow {
  Process = HeatFlow
}

one sig HEAT_OF_COFFEE, HEAT_OF_CUP extends HEAT {}
one sig TEMPERATURE_OF_COFFEE, TEMPERATURE_OF_CUP extends TEMPERATURE {}

fact HasProperty {
  hasProperty =
    (Coffee -> TEMPERATURE_OF_COFFEE) +
    (Coffee -> HEAT_OF_COFFEE) +
    (Cup -> TEMPERATURE_OF_CUP) +
    (Cup -> HEAT_OF_CUP)
}

fact Influences {
  influences =
    (HEAT_OF_COFFEE -> TEMPERATURE_OF_COFFEE) +
    (HEAT_OF_CUP -> TEMPERATURE_OF_CUP)
}

fact TouchesProperties {
  no (iden & touches)
  touches = ~touches
}

fact GreaterThanProperties {
  no (iden & greaterThan)
  greaterThan != ~greaterThan
}

fact IfTouchesNeither {
  (some t: ThermalThing | !(t.touches in Cup + Coffee)) =>
    ((no greaterThan) && (no HeatFlow))
}

fact TouchesTargetIff {
  all t: ThermalThing |
    (t.touches in Cup + Coffee) <=>
    (
      greaterThan = (HEAT_OF_COFFEE -> HEAT_OF_CUP)
      || greaterThan = (HEAT_OF_CUP -> HEAT_OF_COFFEE)
      || greaterThan != ((HEAT_OF_COFFEE -> HEAT_OF_CUP) + (HEAT_OF_CUP -> HEAT_OF_COFFEE))
    )
}

fact DiffBothIncreasesDecreases {
  all t: ThermalThing |
    (
      (t.touches in Cup + Coffee) &&
      greaterThan != ((HEAT_OF_COFFEE -> HEAT_OF_CUP) + (HEAT_OF_CUP -> HEAT_OF_COFFEE))
    ) =>
    (
      increases != ((HeatFlow -> HEAT_OF_COFFEE) + (HeatFlow -> HEAT_OF_CUP))
      &&
      decreases != ((HeatFlow -> HEAT_OF_COFFEE) + (HeatFlow -> HEAT_OF_CUP))
    )
}

fact CupToCoffeeCase {
  (some t: ThermalThing |
    (t.touches in Cup + Coffee) &&
    greaterThan = (HEAT_OF_CUP -> HEAT_OF_COFFEE)
  ) =>
  (
    ((HEAT_OF_COFFEE -> INCREASING) in state)
    && ((TEMPERATURE_OF_COFFEE -> INCREASING) in state)
    && ((HEAT_OF_CUP -> DECREASING) in state)
    && ((TEMPERATURE_OF_CUP -> DECREASING) in state)
    && increases = (HeatFlow -> HEAT_OF_COFFEE)
    && decreases = (HeatFlow -> HEAT_OF_CUP)
  )
}

fact CoffeeToCupCase {
  (some t: ThermalThing |
    (t.touches in Cup + Coffee) &&
    greaterThan = (HEAT_OF_COFFEE -> HEAT_OF_CUP)
  ) =>
  (
    ((HEAT_OF_COFFEE -> DECREASING) in state)
    && ((TEMPERATURE_OF_COFFEE -> DECREASING) in state)
    && ((HEAT_OF_CUP -> INCREASING) in state)
    && ((TEMPERATURE_OF_CUP -> INCREASING) in state)
    && decreases = (HeatFlow -> HEAT_OF_COFFEE)
    && increases = (HeatFlow -> HEAT_OF_CUP)
  )
}