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
one sig HeatFlow extends Process {}

abstract sig ThermalThing extends Thing {}
one sig Coffee, Cup extends ThermalThing {}

abstract sig ThermalProperty extends Property {}
abstract sig HEAT extends ThermalProperty {
  greaterThan: lone HEAT
}
abstract sig TEMPERATURE extends ThermalProperty {}
one sig TEMPERATURE_OF_COFFEE, TEMPERATURE_OF_CUP extends TEMPERATURE {}
one sig HEAT_OF_COFFEE, HEAT_OF_CUP extends HEAT {}

fact {
  all t: Thing | t in ThermalThing
  all p: Property | p in ThermalProperty
  no (Thing & Property) && no (Thing & QuallitativeState) && no (Thing & Process)
  no (Property & QuallitativeState) && no (Property & Process)
  no (QuallitativeState & Process)
  
  all t: Thing | no (iden & touches)
  all t1, t2: Thing | t1->t2 in touches <=> t2->t1 in touches
  
  all h: HEAT | no (iden & greaterThan)
  greaterThan != ~greaterThan
  
  hasProperty = Coffee->(TEMPERATURE_OF_COFFEE + HEAT_OF_COFFEE) + Cup->(TEMPERATURE_OF_CUP + HEAT_OF_CUP)
  influences = HEAT_OF_COFFEE->TEMPERATURE_OF_COFFEE + HEAT_OF_CUP->TEMPERATURE_OF_CUP
  
  all t: ThermalThing | (all target: t.touches | target not in (Cup + Coffee)) => (no greaterThan && no HeatFlow)
  
  all t: ThermalThing | (some target: t.touches | target in (Cup + Coffee)) <=> (
    (greaterThan = HEAT_OF_COFFEE->HEAT_OF_CUP) ||
    (greaterThan = HEAT_OF_CUP->HEAT_OF_COFFEE) ||
    (greaterThan != (HEAT_OF_COFFEE->HEAT_OF_CUP + HEAT_OF_CUP->HEAT_OF_COFFEE))
  )
  
  all t: ThermalThing | (some target: t.touches | target in (Cup + Coffee)) && (greaterThan != (HEAT_OF_COFFEE->HEAT_OF_CUP + HEAT_OF_CUP->HEAT_OF_COFFEE)) => (
    (increases != (HeatFlow->HEAT_OF_COFFEE + HeatFlow->HEAT_OF_CUP)) && 
    (decreases != (HeatFlow->HEAT_OF_COFFEE + HeatFlow->HEAT_OF_CUP))
  )
  
  greaterThan = HEAT_OF_CUP->HEAT_OF_COFFEE => (
    state = HEAT_OF_COFFEE->INCREASING + TEMPERATURE_OF_COFFEE->INCREASING + HEAT_OF_CUP->DECREASING + TEMPERATURE_OF_CUP->DECREASING &&
    increases = HeatFlow->HEAT_OF_COFFEE &&
    decreases = HeatFlow->HEAT_OF_CUP
  )
  
  greaterThan = HEAT_OF_COFFEE->HEAT_OF_CUP => (
    state = HEAT_OF_COFFEE->DECREASING + TEMPERATURE_OF_COFFEE->DECREASING + HEAT_OF_CUP->INCREASING + TEMPERATURE_OF_CUP->INCREASING &&
    decreases = HeatFlow->HEAT_OF_COFFEE &&
    increases = HeatFlow->HEAT_OF_CUP
  )
}