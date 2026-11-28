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

abstract sig ThermalThing extends Thing {}

one sig Substance, Cup extends ThermalThing {}

one sig Coffee extends Substance {}

sig ThermalProperty extends Property {}

sig HEAT in ThermalProperty {
  greaterThan: lone HEAT
}

sig TEMPERATURE in ThermalProperty {}

one sig TEMPERATURE_OF_COFFEE in TEMPERATURE {}
one sig TEMPERATURE_OF_CUP in TEMPERATURE {}

one sig HEAT_OF_COFFEE in HEAT {}
one sig HEAT_OF_CUP in HEAT {}

lone sig HeatFlow extends Process {}

fact {
  all t: Thing | t in ThermalThing
  all p: Property | p in ThermalProperty
  Process = HeatFlow

  HEAT & TEMPERATURE = none
  TEMPERATURE_OF_COFFEE != TEMPERATURE_OF_CUP
  HEAT_OF_COFFEE != HEAT_OF_CUP

  no iden & touches
  touches = ~touches

  hasProperty =
    (Coffee -> (TEMPERATURE_OF_COFFEE + HEAT_OF_COFFEE)) +
    (Cup -> (TEMPERATURE_OF_CUP + HEAT_OF_CUP))

  influences =
    (HEAT_OF_COFFEE -> TEMPERATURE_OF_COFFEE) +
    (HEAT_OF_CUP -> TEMPERATURE_OF_CUP)

  no iden & greaterThan
  greaterThan != ~greaterThan

  all t: ThermalThing |
    no (t.touches & (Cup + Coffee)) implies
      (no greaterThan and no HeatFlow)

  all t: ThermalThing |
    (some (t.touches & (Cup + Coffee))) iff
      (greaterThan = (HEAT_OF_COFFEE -> HEAT_OF_CUP) or
       greaterThan = (HEAT_OF_CUP -> HEAT_OF_COFFEE) or
       greaterThan !=
         ((HEAT_OF_COFFEE -> HEAT_OF_CUP) +
          (HEAT_OF_CUP -> HEAT_OF_COFFEE)))

  all t: ThermalThing |
    ((some (t.touches & (Cup + Coffee))) and
     (greaterThan !=
       ((HEAT_OF_COFFEE -> HEAT_OF_CUP) +
        (HEAT_OF_CUP -> HEAT_OF_COFFEE)))) implies
      (increases != (HeatFlow -> (HEAT_OF_COFFEE + HEAT_OF_CUP)) and
       decreases != (HeatFlow -> (HEAT_OF_COFFEE + HEAT_OF_CUP)))

  all t: ThermalThing |
    ((some (t.touches & (Cup + Coffee))) and
     (greaterThan = (HEAT_OF_CUP -> HEAT_OF_COFFEE))) implies
      (state =
         ((HEAT_OF_COFFEE -> INCREASING) +
          (TEMPERATURE_OF_COFFEE -> INCREASING) +
          (HEAT_OF_CUP -> DECREASING) +
          (TEMPERATURE_OF_CUP -> DECREASING)) and
       increases = (HeatFlow -> HEAT_OF_COFFEE) and
       decreases = (HeatFlow -> HEAT_OF_CUP))

  all t: ThermalThing |
    ((some (t.touches & (Cup + Coffee))) and
     (greaterThan = (HEAT_OF_COFFEE -> HEAT_OF_CUP))) implies
      (state =
         ((HEAT_OF_COFFEE -> DECREASING) +
          (TEMPERATURE_OF_COFFEE -> DECREASING) +
          (HEAT_OF_CUP -> INCREASING) +
          (TEMPERATURE_OF_CUP -> INCREASING)) and
       decreases = (HeatFlow -> HEAT_OF_COFFEE) and
       increases = (HeatFlow -> HEAT_OF_CUP))
}