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

sig ThermalThing extends Thing {}
one sig Substance extends ThermalThing {}
one sig Cup extends ThermalThing {}
one sig Coffee extends Substance {}

sig ThermalProperty extends Property {}
sig HEAT extends ThermalProperty {
  greaterThan: lone HEAT
}
sig TEMPERATURE extends ThermalProperty {}

one sig TEMPERATURE_OF_COFFEE, TEMPERATURE_OF_CUP extends TEMPERATURE {}
one sig HEAT_OF_COFFEE, HEAT_OF_CUP extends HEAT {}

sig Process {
  increases: one HEAT,
  decreases: one HEAT
}
one sig HeatFlow extends Process {}

fact {
  Thing = ThermalThing
  ThermalThing = Substance + Cup
  Property = ThermalProperty
  Process = HeatFlow

  Thing.touches = ~Thing.touches
  no (iden & Thing.touches)

  no (iden & HEAT.greaterThan)
  HEAT.greaterThan != ~HEAT.greaterThan

  Thing.hasProperty =
    (Coffee -> (TEMPERATURE_OF_COFFEE + HEAT_OF_COFFEE)) +
    (Cup -> (TEMPERATURE_OF_CUP + HEAT_OF_CUP))

  Property.influences =
    (HEAT_OF_COFFEE -> TEMPERATURE_OF_COFFEE) +
    (HEAT_OF_CUP -> TEMPERATURE_OF_CUP)

  all t: ThermalThing |
    not (t.touches in Cup + Coffee) implies
      (no HEAT.greaterThan and no HeatFlow)

  all t: ThermalThing |
    (t.touches in Cup + Coffee) iff
      (HEAT.greaterThan = (HEAT_OF_COFFEE -> HEAT_OF_CUP) or
       HEAT.greaterThan = (HEAT_OF_CUP -> HEAT_OF_COFFEE) or
       HEAT.greaterThan !=
         ((HEAT_OF_COFFEE -> HEAT_OF_CUP) +
          (HEAT_OF_CUP -> HEAT_OF_COFFEE)))

  all t: ThermalThing |
    (t.touches in Cup + Coffee and
     HEAT.greaterThan !=
       ((HEAT_OF_COFFEE -> HEAT_OF_CUP) +
        (HEAT_OF_CUP -> HEAT_OF_COFFEE))) implies
      (Process.increases !=
         (HeatFlow -> (HEAT_OF_COFFEE + HEAT_OF_CUP)) and
       Process.decreases !=
         (HeatFlow -> (HEAT_OF_COFFEE + HEAT_OF_CUP)))

  all t: ThermalThing |
    (t.touches in Cup + Coffee and
     HEAT.greaterThan = (HEAT_OF_CUP -> HEAT_OF_COFFEE)) implies
      (((HEAT_OF_COFFEE + TEMPERATURE_OF_COFFEE) -> INCREASING) +
       ((HEAT_OF_CUP + TEMPERATURE_OF_CUP) -> DECREASING)
         in Property.state and
       Process.increases = (HeatFlow -> HEAT_OF_COFFEE) and
       Process.decreases = (HeatFlow -> HEAT_OF_CUP))

  all t: ThermalThing |
    (t.touches in Cup + Coffee and
     HEAT.greaterThan = (HEAT_OF_COFFEE -> HEAT_OF_CUP)) implies
      (((HEAT_OF_COFFEE + TEMPERATURE_OF_COFFEE) -> DECREASING) +
       ((HEAT_OF_CUP + TEMPERATURE_OF_CUP) -> INCREASING)
         in Property.state and
       Process.decreases = (HeatFlow -> HEAT_OF_COFFEE) and
       Process.increases = (HeatFlow -> HEAT_OF_CUP))
}