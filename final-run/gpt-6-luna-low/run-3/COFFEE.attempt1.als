sig Thing {}
sig Property {}
sig QuallitativeState {}
sig Process {}

sig ThermalThing in Thing {}
sig ThermalProperty in Property {}

sig Substance in ThermalThing {}
sig Cup in ThermalThing {}
sig Coffee in Substance {}

sig HEAT, TEMPERATURE in ThermalProperty {}

one sig TEMPERATURE_OF_COFFEE extends TEMPERATURE {}
one sig TEMPERATURE_OF_CUP extends TEMPERATURE {}
one sig HEAT_OF_COFFEE extends HEAT {}
one sig HEAT_OF_CUP extends HEAT {}

one sig INCREASING, DECREASING, NOCHANGE extends QuallitativeState {}

one sig HeatFlow extends Process {}

one sig touches in Thing -> one Thing {}
one sig hasProperty in Thing -> Property {}
one sig influences in Property -> Property {}
one sig state in Property -> one QuallitativeState {}
one sig increases in Process -> one HEAT {}
one sig decreases in Process -> one HEAT {}
one sig greaterThan in HEAT -> lone HEAT {}

fact {
  Thing = ThermalThing
  Property = ThermalProperty
  Substance = Coffee
  ThermalThing = Substance + Cup
  no HEAT & TEMPERATURE

  all t: Thing | t->t not in touches
  touches = ~touches

  hasProperty = Coffee->(TEMPERATURE_OF_COFFEE + HEAT_OF_COFFEE)
              + Cup->(TEMPERATURE_OF_CUP + HEAT_OF_CUP)

  influences = HEAT_OF_COFFEE->TEMPERATURE_OF_COFFEE
             + HEAT_OF_CUP->TEMPERATURE_OF_CUP

  all h: HEAT | h->h not in greaterThan
  greaterThan != ~greaterThan

  all t: ThermalThing |
    t.touches not in Cup + Coffee implies {
      no greaterThan
      no HeatFlow
    }

  all t: ThermalThing |
    (t.touches in Cup + Coffee) iff
      (greaterThan = HEAT_OF_COFFEE->HEAT_OF_CUP
       or greaterThan = HEAT_OF_CUP->HEAT_OF_COFFEE
       or greaterThan != (HEAT_OF_COFFEE->HEAT_OF_CUP
                          + HEAT_OF_CUP->HEAT_OF_COFFEE))

  all t: ThermalThing |
    (t.touches in Cup + Coffee and
     greaterThan != (HEAT_OF_COFFEE->HEAT_OF_CUP
                     + HEAT_OF_CUP->HEAT_OF_COFFEE))
    implies {
      increases != HeatFlow->(HEAT_OF_COFFEE + HEAT_OF_CUP)
      decreases != HeatFlow->(HEAT_OF_COFFEE + HEAT_OF_CUP)
    }

  all t: ThermalThing |
    (t.touches in Cup + Coffee and
     greaterThan = HEAT_OF_CUP->HEAT_OF_COFFEE)
    implies {
      state = HEAT_OF_COFFEE->INCREASING
            + TEMPERATURE_OF_COFFEE->INCREASING
            + HEAT_OF_CUP->DECREASING
            + TEMPERATURE_OF_CUP->DECREASING
      increases = HeatFlow->HEAT_OF_COFFEE
      decreases = HeatFlow->HEAT_OF_CUP
    }

  all t: ThermalThing |
    (t.touches in Cup + Coffee and
     greaterThan = HEAT_OF_COFFEE->HEAT_OF_CUP)
    implies {
      state = HEAT_OF_COFFEE->DECREASING
            + TEMPERATURE_OF_COFFEE->DECREASING
            + HEAT_OF_CUP->INCREASING
            + TEMPERATURE_OF_CUP->INCREASING
      decreases = HeatFlow->HEAT_OF_COFFEE
      increases = HeatFlow->HEAT_OF_CUP
    }
}