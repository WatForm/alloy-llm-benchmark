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
sig Substance extends ThermalThing {}
one sig Cup extends ThermalThing {}
one sig Coffee extends Substance {}

sig ThermalProperty extends Property {}
sig HEAT extends ThermalProperty {
  greaterThan: lone HEAT
}
sig TEMPERATURE extends ThermalProperty {}

one sig TEMPERATURE_OF_COFFEE extends TEMPERATURE {}
one sig TEMPERATURE_OF_CUP extends TEMPERATURE {}
one sig HEAT_OF_COFFEE extends HEAT {}
one sig HEAT_OF_CUP extends HEAT {}

one sig INCREASING, DECREASING, NOCHANGE extends QuallitativeState {}

sig HeatFlow extends Process {}

fact {
  Thing = ThermalThing
  Property = ThermalProperty
  QuallitativeState = INCREASING + DECREASING + NOCHANGE
  Process = HeatFlow
  lone Process
  Substance = Coffee
  ThermalThing = Cup + Coffee

  no iden & touches
  touches = ~touches

  no iden & greaterThan
  greaterThan != ~greaterThan

  hasProperty = Coffee -> (TEMPERATURE_OF_COFFEE + HEAT_OF_COFFEE) + Cup -> (TEMPERATURE_OF_CUP + HEAT_OF_CUP)

  influences = HEAT_OF_COFFEE -> TEMPERATURE_OF_COFFEE + HEAT_OF_CUP -> TEMPERATURE_OF_CUP

  (some t: ThermalThing | t.touches not in (Cup + Coffee)) implies (no greaterThan and no HeatFlow)

  all t: ThermalThing |
    (t.touches in (Cup + Coffee)) iff
    (greaterThan = HEAT_OF_COFFEE -> HEAT_OF_CUP or
     greaterThan = HEAT_OF_CUP -> HEAT_OF_COFFEE or
     greaterThan != (HEAT_OF_COFFEE -> HEAT_OF_CUP + HEAT_OF_CUP -> HEAT_OF_COFFEE))

  ((some t: ThermalThing | t.touches in (Cup + Coffee)) and
   greaterThan != (HEAT_OF_COFFEE -> HEAT_OF_CUP + HEAT_OF_CUP -> HEAT_OF_COFFEE))
  implies {
    increases != HeatFlow -> (HEAT_OF_COFFEE + HEAT_OF_CUP)
    decreases != HeatFlow -> (HEAT_OF_COFFEE + HEAT_OF_CUP)
  }

  ((some t: ThermalThing | t.touches in (Cup + Coffee)) and
   greaterThan = HEAT_OF_CUP -> HEAT_OF_COFFEE)
  implies {
    HEAT_OF_COFFEE.state = INCREASING
    TEMPERATURE_OF_COFFEE.state = INCREASING
    HEAT_OF_CUP.state = DECREASING
    TEMPERATURE_OF_CUP.state = DECREASING
    increases = HeatFlow -> HEAT_OF_COFFEE
    decreases = HeatFlow -> HEAT_OF_CUP
  }

  ((some t: ThermalThing | t.touches in (Cup + Coffee)) and
   greaterThan = HEAT_OF_COFFEE -> HEAT_OF_CUP)
  implies {
    HEAT_OF_COFFEE.state = DECREASING
    TEMPERATURE_OF_COFFEE.state = DECREASING
    HEAT_OF_CUP.state = INCREASING
    TEMPERATURE_OF_CUP.state = INCREASING
    decreases = HeatFlow -> HEAT_OF_COFFEE
    increases = HeatFlow -> HEAT_OF_CUP
  }
}