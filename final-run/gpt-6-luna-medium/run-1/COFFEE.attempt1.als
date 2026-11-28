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

abstract sig ThermalThing extends Thing {}

one sig Substance, Cup extends ThermalThing {}

one sig Coffee extends Substance {}

sig ThermalProperty extends Property {}

sig HEAT, TEMPERATURE in ThermalProperty {}

one sig TEMPERATURE_OF_COFFEE, TEMPERATURE_OF_CUP extends TEMPERATURE {}

one sig HEAT_OF_COFFEE, HEAT_OF_CUP extends HEAT {}

abstract sig Process {
  increases: one HEAT,
  decreases: one HEAT
}

one sig HeatFlow extends Process {}

sig HEAT in ThermalProperty {
  greaterThan: lone HEAT
}

fact {
  all t: Thing | t in ThermalThing
  all p: Property | p in ThermalProperty
  HEAT & TEMPERATURE = none

  Substance != Cup

  no iden & touches
  touches = ~touches

  hasProperty =
    Coffee -> (TEMPERATURE_OF_COFFEE + HEAT_OF_COFFEE) +
    Cup -> (TEMPERATURE_OF_CUP + HEAT_OF_CUP)

  influences =
    HEAT_OF_COFFEE -> TEMPERATURE_OF_COFFEE +
    HEAT_OF_CUP -> TEMPERATURE_OF_CUP

  no iden & greaterThan
  greaterThan != ~greaterThan

  all t: ThermalThing |
    (not (t.touches in Cup + Coffee)) implies
      (no greaterThan and no HeatFlow)

  all t: ThermalThing |
    (t.touches in Cup + Coffee) iff
      (greaterThan = (HEAT_OF_COFFEE -> HEAT_OF_CUP) or
       greaterThan = (HEAT_OF_CUP -> HEAT_OF_COFFEE) or
       greaterThan !=
         ((HEAT_OF_COFFEE -> HEAT_OF_CUP) +
          (HEAT_OF_CUP -> HEAT_OF_COFFEE)))

  all t: ThermalThing |
    ((t.touches in Cup + Coffee) and
     (greaterThan !=
       ((HEAT_OF_COFFEE -> HEAT_OF_CUP) +
        (HEAT_OF_CUP -> HEAT_OF_COFFEE)))) implies
      (increases !=
         (HeatFlow -> (HEAT_OF_COFFEE + HEAT_OF_CUP)) and
       decreases !=
         (HeatFlow -> (HEAT_OF_COFFEE + HEAT_OF_CUP)))

  all t: ThermalThing |
    ((t.touches in Cup + Coffee) and
     (greaterThan = (HEAT_OF_CUP -> HEAT_OF_COFFEE))) implies
      (state =
         ((HEAT_OF_COFFEE -> INCREASING) +
          (TEMPERATURE_OF_COFFEE -> INCREASING) +
          (HEAT_OF_CUP -> DECREASING) +
          (TEMPERATURE_OF_CUP -> DECREASING)) and
       increases = (HeatFlow -> HEAT_OF_COFFEE) and
       decreases = (HeatFlow -> HEAT_OF_CUP))

  all t: ThermalThing |
    ((t.touches in Cup + Coffee) and
     (greaterThan = (HEAT_OF_COFFEE -> HEAT_OF_CUP))) implies
      (state =
         ((HEAT_OF_COFFEE -> DECREASING) +
          (TEMPERATURE_OF_COFFEE -> DECREASING) +
          (HEAT_OF_CUP -> INCREASING) +
          (TEMPERATURE_OF_CUP -> INCREASING)) and
       decreases = (HeatFlow -> HEAT_OF_COFFEE) and
       increases = (HeatFlow -> HEAT_OF_CUP))
}