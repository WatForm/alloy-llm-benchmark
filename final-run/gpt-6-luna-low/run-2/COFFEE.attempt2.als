sig Thing {
  touches: one Thing,
  hasProperty: set Property
}

sig Property {
  influences: set Property,
  state: one QuallitativeState
}

sig QuallitativeState {}

sig Process {
  increases: one HEAT,
  decreases: one HEAT
}

sig ThermalThing extends Thing {}

sig ThermalProperty extends Property {
  greaterThan: set ThermalProperty
}

sig HEAT, TEMPERATURE extends ThermalProperty {}

one sig INCREASING, DECREASING, NOCHANGE extends QuallitativeState {}

one sig Substance extends ThermalThing {}
one sig Cup extends ThermalThing {}
one sig Coffee extends Substance {}

one sig TEMPERATURE_OF_COFFEE extends TEMPERATURE {}
one sig TEMPERATURE_OF_CUP extends TEMPERATURE {}
one sig HEAT_OF_COFFEE extends HEAT {}
one sig HEAT_OF_CUP extends HEAT {}

one sig HeatFlow extends Process {}

fact Model {
  Thing = ThermalThing
  ThermalThing = Substance + Cup
  Substance = Coffee
  Process = HeatFlow

  QuallitativeState = INCREASING + DECREASING + NOCHANGE

  no HEAT & TEMPERATURE

  all h: HEAT | lone h.greaterThan
  greaterThan in HEAT -> HEAT
  no iden & greaterThan
  greaterThan != ~greaterThan

  touches = ~touches
  no iden & touches

  hasProperty =
    Coffee -> (TEMPERATURE_OF_COFFEE + HEAT_OF_COFFEE)
    + Cup -> (TEMPERATURE_OF_CUP + HEAT_OF_CUP)

  influences =
    HEAT_OF_COFFEE -> TEMPERATURE_OF_COFFEE
    + HEAT_OF_CUP -> TEMPERATURE_OF_CUP

  (some t: ThermalThing | t.touches not in Cup + Coffee)
    implies (no greaterThan and no HeatFlow)

  all t: ThermalThing |
    ((t.touches in Cup + Coffee) iff
      (greaterThan = HEAT_OF_COFFEE -> HEAT_OF_CUP
       or greaterThan = HEAT_OF_CUP -> HEAT_OF_COFFEE
       or greaterThan !=
         (HEAT_OF_COFFEE -> HEAT_OF_CUP
          + HEAT_OF_CUP -> HEAT_OF_COFFEE)))

  all t: ThermalThing |
    ((t.touches in Cup + Coffee)
     and greaterThan !=
       (HEAT_OF_COFFEE -> HEAT_OF_CUP
        + HEAT_OF_CUP -> HEAT_OF_COFFEE))
    implies
      (increases != HeatFlow -> (HEAT_OF_COFFEE + HEAT_OF_CUP)
       and decreases != HeatFlow -> (HEAT_OF_COFFEE + HEAT_OF_CUP))

  all t: ThermalThing |
    ((t.touches in Cup + Coffee)
     and greaterThan = HEAT_OF_CUP -> HEAT_OF_COFFEE)
    implies
      (HEAT_OF_COFFEE.state = INCREASING
       and TEMPERATURE_OF_COFFEE.state = INCREASING
       and HEAT_OF_CUP.state = DECREASING
       and TEMPERATURE_OF_CUP.state = DECREASING
       and increases = HeatFlow -> HEAT_OF_COFFEE
       and decreases = HeatFlow -> HEAT_OF_CUP)

  all t: ThermalThing |
    ((t.touches in Cup + Coffee)
     and greaterThan = HEAT_OF_COFFEE -> HEAT_OF_CUP)
    implies
      (HEAT_OF_COFFEE.state = DECREASING
       and TEMPERATURE_OF_COFFEE.state = DECREASING
       and HEAT_OF_CUP.state = INCREASING
       and TEMPERATURE_OF_CUP.state = INCREASING
       and decreases = HeatFlow -> HEAT_OF_COFFEE
       and increases = HeatFlow -> HEAT_OF_CUP)
}