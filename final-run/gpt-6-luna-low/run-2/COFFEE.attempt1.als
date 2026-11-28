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
sig ThermalProperty extends Property {}
sig HEAT, TEMPERATURE extends ThermalProperty {}

one sig INCREASING, DECREASING, NOCHANGE extends QuallitativeState {}

one sig Substance extends ThermalThing {}
one sig Cup extends ThermalThing {}
one sig Coffee extends Substance {}

one sig TEMPERATURE_OF_COFFEE extends TEMPERATURE {}
one sig TEMPERATURE_OF_CUP extends TEMPERATURE {}
one sig HEAT_OF_COFFEE extends HEAT {}
one sig HEAT_OF_CUP extends HEAT {}

sig HeatFlow extends Process {}

fact Model {
  Thing = ThermalThing
  ThermalThing = Substance + Cup
  Process = HeatFlow

  QuallitativeState = INCREASING + DECREASING + NOCHANGE

  HEAT in ThermalProperty
  TEMPERATURE in ThermalProperty
  no HEAT & TEMPERATURE

  touches = ~touches
  no iden & touches

  hasProperty = Coffee -> (TEMPERATURE_OF_COFFEE + HEAT_OF_COFFEE)
              + Cup -> (TEMPERATURE_OF_CUP + HEAT_OF_CUP)

  influences = HEAT_OF_COFFEE -> TEMPERATURE_OF_COFFEE
             + HEAT_OF_CUP -> TEMPERATURE_OF_CUP

  no iden & greaterThan
  greaterThan != ~greaterThan

  (some t: ThermalThing | t.touches not in Cup + Coffee)
    implies (no greaterThan and no HeatFlow)

  all t: ThermalThing |
    ((t.touches in Cup + Coffee) implies
      (greaterThan = HEAT_OF_COFFEE -> HEAT_OF_CUP
       or greaterThan = HEAT_OF_CUP -> HEAT_OF_COFFEE
       or greaterThan != (HEAT_OF_COFFEE -> HEAT_OF_CUP
                          + HEAT_OF_CUP -> HEAT_OF_COFFEE)))
    and
    (((t.touches in Cup + Coffee) and
      greaterThan != (HEAT_OF_COFFEE -> HEAT_OF_CUP
                      + HEAT_OF_CUP -> HEAT_OF_COFFEE))
      implies
        (increases != HeatFlow -> (HEAT_OF_COFFEE + HEAT_OF_CUP)
         and decreases != HeatFlow -> (HEAT_OF_COFFEE + HEAT_OF_CUP)))
    and
    (((t.touches in Cup + Coffee) and
      greaterThan = HEAT_OF_CUP -> HEAT_OF_COFFEE)
      implies
        (state = HEAT_OF_COFFEE -> INCREASING
                    + TEMPERATURE_OF_COFFEE -> INCREASING
                    + HEAT_OF_CUP -> DECREASING
                    + TEMPERATURE_OF_CUP -> DECREASING
         and increases = HeatFlow -> HEAT_OF_COFFEE
         and decreases = HeatFlow -> HEAT_OF_CUP))
    and
    (((t.touches in Cup + Coffee) and
      greaterThan = HEAT_OF_COFFEE -> HEAT_OF_CUP)
      implies
        (state = HEAT_OF_COFFEE -> DECREASING
                    + TEMPERATURE_OF_COFFEE -> DECREASING
                    + HEAT_OF_CUP -> INCREASING
                    + TEMPERATURE_OF_CUP -> INCREASING
         and decreases = HeatFlow -> HEAT_OF_COFFEE
         and increases = HeatFlow -> HEAT_OF_CUP))
}

sig HEAT {
  greaterThan: lone HEAT
}