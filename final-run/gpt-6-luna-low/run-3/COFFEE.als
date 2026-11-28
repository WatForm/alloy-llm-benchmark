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

sig ThermalThing in Thing {}
sig ThermalProperty in Property {}

one sig Substance in ThermalThing {}
one sig Cup in ThermalThing {}
one sig Coffee in Substance {}

sig HEAT in ThermalProperty {}
sig TEMPERATURE in ThermalProperty {}

one sig TEMPERATURE_OF_COFFEE in TEMPERATURE {}
one sig TEMPERATURE_OF_CUP in TEMPERATURE {}
one sig HEAT_OF_COFFEE in HEAT {}
one sig HEAT_OF_CUP in HEAT {}

one sig INCREASING, DECREASING, NOCHANGE extends QuallitativeState {}

lone sig HeatFlow extends Process {}

fact {
  Thing = ThermalThing
  Property = ThermalProperty
  Substance = Coffee
  ThermalThing = Substance + Cup
  Process = HeatFlow

  QuallitativeState = INCREASING + DECREASING + NOCHANGE
  no HEAT & TEMPERATURE

  touches = ~touches
  no iden & touches

  hasProperty =
    Coffee->(TEMPERATURE_OF_COFFEE + HEAT_OF_COFFEE) +
    Cup->(TEMPERATURE_OF_CUP + HEAT_OF_CUP)

  influences =
    HEAT_OF_COFFEE->TEMPERATURE_OF_COFFEE +
    HEAT_OF_CUP->TEMPERATURE_OF_CUP

  no iden & greaterThan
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
       or greaterThan !=
         (HEAT_OF_COFFEE->HEAT_OF_CUP +
          HEAT_OF_CUP->HEAT_OF_COFFEE))

  all t: ThermalThing |
    (t.touches in Cup + Coffee and
     greaterThan !=
       (HEAT_OF_COFFEE->HEAT_OF_CUP +
        HEAT_OF_CUP->HEAT_OF_COFFEE))
    implies {
      increases != HeatFlow->(HEAT_OF_COFFEE + HEAT_OF_CUP)
      decreases != HeatFlow->(HEAT_OF_COFFEE + HEAT_OF_CUP)
    }

  all t: ThermalThing |
    (t.touches in Cup + Coffee and
     greaterThan = HEAT_OF_CUP->HEAT_OF_COFFEE)
    implies {
      state =
        HEAT_OF_COFFEE->INCREASING +
        TEMPERATURE_OF_COFFEE->INCREASING +
        HEAT_OF_CUP->DECREASING +
        TEMPERATURE_OF_CUP->DECREASING
      increases = HeatFlow->HEAT_OF_COFFEE
      decreases = HeatFlow->HEAT_OF_CUP
    }

  all t: ThermalThing |
    (t.touches in Cup + Coffee and
     greaterThan = HEAT_OF_COFFEE->HEAT_OF_CUP)
    implies {
      state =
        HEAT_OF_COFFEE->DECREASING +
        TEMPERATURE_OF_COFFEE->DECREASING +
        HEAT_OF_CUP->INCREASING +
        TEMPERATURE_OF_CUP->INCREASING
      decreases = HeatFlow->HEAT_OF_COFFEE
      increases = HeatFlow->HEAT_OF_CUP
    }
}