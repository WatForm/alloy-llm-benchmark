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

fact Coverage {
  Thing = ThermalThing
  ThermalThing = Substance + Cup
  Property = ThermalProperty
  Process = HeatFlow
}

fact TouchesConstraints {
  touches = ~touches
  no (iden & touches)
}

fact GreaterThanConstraints {
  no (iden & greaterThan)
  greaterThan != ~greaterThan
}

fact CompleteHasProperty {
  hasProperty =
    (Coffee -> (TEMPERATURE_OF_COFFEE + HEAT_OF_COFFEE)) +
    (Cup -> (TEMPERATURE_OF_CUP + HEAT_OF_CUP))
}

fact CompleteInfluences {
  influences =
    (HEAT_OF_COFFEE -> TEMPERATURE_OF_COFFEE) +
    (HEAT_OF_CUP -> TEMPERATURE_OF_CUP)
}

fact TouchingAndGreaterThanConstraints {
  all t: ThermalThing |
    not (t.touches in Cup + Coffee) implies
      (no greaterThan and no HeatFlow)

  all t: ThermalThing |
    (t.touches in Cup + Coffee) iff
      (greaterThan = (HEAT_OF_COFFEE -> HEAT_OF_CUP) or
       greaterThan = (HEAT_OF_CUP -> HEAT_OF_COFFEE) or
       greaterThan !=
         ((HEAT_OF_COFFEE -> HEAT_OF_CUP) +
          (HEAT_OF_CUP -> HEAT_OF_COFFEE)))
}

fact ConditionalProcessConstraints {
  all t: ThermalThing |
    (t.touches in Cup + Coffee and
     greaterThan !=
       ((HEAT_OF_COFFEE -> HEAT_OF_CUP) +
        (HEAT_OF_CUP -> HEAT_OF_COFFEE))) implies
      (increases !=
         (HeatFlow -> (HEAT_OF_COFFEE + HEAT_OF_CUP)) and
       decreases !=
         (HeatFlow -> (HEAT_OF_COFFEE + HEAT_OF_CUP)))

  all t: ThermalThing |
    (t.touches in Cup + Coffee and
     greaterThan = (HEAT_OF_CUP -> HEAT_OF_COFFEE)) implies
      (((HEAT_OF_COFFEE + TEMPERATURE_OF_COFFEE) -> INCREASING) in state and
       ((HEAT_OF_CUP + TEMPERATURE_OF_CUP) -> DECREASING) in state and
       increases = (HeatFlow -> HEAT_OF_COFFEE) and
       decreases = (HeatFlow -> HEAT_OF_CUP))

  all t: ThermalThing |
    (t.touches in Cup + Coffee and
     greaterThan = (HEAT_OF_COFFEE -> HEAT_OF_CUP)) implies
      (((HEAT_OF_COFFEE + TEMPERATURE_OF_COFFEE) -> DECREASING) in state and
       ((HEAT_OF_CUP + TEMPERATURE_OF_CUP) -> INCREASING) in state and
       decreases = (HeatFlow -> HEAT_OF_COFFEE) and
       increases = (HeatFlow -> HEAT_OF_CUP))
}