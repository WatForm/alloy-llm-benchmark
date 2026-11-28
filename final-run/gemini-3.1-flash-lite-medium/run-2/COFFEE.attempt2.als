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

sig ThermalThing extends Thing {}
one sig Coffee extends ThermalThing {}
one sig Cup extends ThermalThing {}

sig ThermalProperty extends Property {}
sig HEAT, TEMPERATURE in ThermalProperty {}

one sig TEMPERATURE_OF_COFFEE, TEMPERATURE_OF_CUP {}
one sig HEAT_OF_COFFEE, HEAT_OF_CUP {}

sig HeatFlow extends Process {}

fact {
  TEMPERATURE_OF_COFFEE in TEMPERATURE
  TEMPERATURE_OF_CUP in TEMPERATURE
  HEAT_OF_COFFEE in HEAT
  HEAT_OF_CUP in HEAT
  
  all t: Thing | t in ThermalThing
  all t: ThermalThing | t in (Coffee + Cup)
  all p: Property | p in ThermalProperty
  
  no (HEAT & TEMPERATURE)
  no (Thing & Property)
  no (Thing & QuallitativeState)
  no (Thing & Process)
  no (Property & QuallitativeState)
  no (Property & Process)
  no (QuallitativeState & Process)

  all t: Thing | t.touches != t
  all t1, t2: Thing | t1 in t2.touches <=> t2 in t1.touches

  hasProperty = Coffee -> (TEMPERATURE_OF_COFFEE + HEAT_OF_COFFEE) + Cup -> (TEMPERATURE_OF_CUP + HEAT_OF_CUP)
  influences = HEAT_OF_COFFEE -> TEMPERATURE_OF_COFFEE + HEAT_OF_CUP -> TEMPERATURE_OF_CUP

  greaterThan: HEAT -> lone HEAT
  all h: HEAT | h not in h.greaterThan
  all h1, h2: HEAT | h1 -> h2 in greaterThan <=> h2 -> h1 not in greaterThan

  Process = HeatFlow
  
  (all t: ThermalThing | t.touches not in (Cup + Coffee)) => (no greaterThan and no Process)

  all t: ThermalThing | (t.touches in (Cup + Coffee)) <=> (
    (greaterThan = HEAT_OF_COFFEE -> HEAT_OF_CUP) or
    (greaterThan = HEAT_OF_CUP -> HEAT_OF_COFFEE) or
    (greaterThan != (HEAT_OF_COFFEE -> HEAT_OF_CUP + HEAT_OF_CUP -> HEAT_OF_COFFEE))
  )

  all t: ThermalThing | (t.touches in (Cup + Coffee) and greaterThan != (HEAT_OF_COFFEE -> HEAT_OF_CUP + HEAT_OF_CUP -> HEAT_OF_COFFEE)) => (
    increases != (HeatFlow -> (HEAT_OF_COFFEE + HEAT_OF_CUP)) and
    decreases != (HeatFlow -> (HEAT_OF_COFFEE + HEAT_OF_CUP))
  )

  all t: ThermalThing | (t.touches in (Cup + Coffee) and greaterThan = HEAT_OF_CUP -> HEAT_OF_COFFEE) => (
    state = (HEAT_OF_COFFEE -> INCREASING + TEMPERATURE_OF_COFFEE -> INCREASING + HEAT_OF_CUP -> DECREASING + TEMPERATURE_OF_CUP -> DECREASING) and
    increases = HeatFlow -> HEAT_OF_COFFEE and
    decreases = HeatFlow -> HEAT_OF_CUP
  )

  all t: ThermalThing | (t.touches in (Cup + Coffee) and greaterThan = HEAT_OF_COFFEE -> HEAT_OF_CUP) => (
    state = (HEAT_OF_COFFEE -> DECREASING + TEMPERATURE_OF_COFFEE -> DECREASING + HEAT_OF_CUP -> INCREASING + TEMPERATURE_OF_CUP -> INCREASING) and
    decreases = HeatFlow -> HEAT_OF_COFFEE and
    increases = HeatFlow -> HEAT_OF_CUP
  )
}