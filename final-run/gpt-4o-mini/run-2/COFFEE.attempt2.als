sig Thing { touches: set Thing, hasProperty: set Property }
sig Property { influences: set Property, state: QuallitativeState }
enum QuallitativeState { INCREASING, DECREASING, NOCHANGE }
sig ThermalThing extends Thing {}
one sig Substance, Cup extends ThermalThing {}
one sig Coffee extends Substance {}

sig ThermalProperty extends Property {}
subset Heat extends ThermalProperty {}
subset Temperature extends ThermalProperty {}
one sig TEMPERATURE_OF_COFFEE, TEMPERATURE_OF_CUP extends Temperature {}
one sig HEAT_OF_COFFEE, HEAT_OF_CUP extends Heat {}

sig Process { increases: HEAT, decreases: HEAT }
one sig HeatFlow extends Process {}

pred greaterThan[hv1, hv2: HEAT] {}

fact {
  // Disjoint sets
  all t1, t2: ThermalThing | t1 != t2 implies no t1.touches = t2.touches

  // Touches relation
  all t: ThermalThing | t.touches in Cup + Coffee
  no hv: HEAT | greaterThan[hv, hv]

  // Influences relation
  Coffee.hasProperty = TEMPERATURE_OF_COFFEE + HEAT_OF_COFFEE
  Cup.hasProperty = TEMPERATURE_OF_CUP + HEAT_OF_CUP
  HEAT_OF_COFFEE.influences = TEMPERATURE_OF_COFFEE
  HEAT_OF_CUP.influences = TEMPERATURE_OF_CUP

  // GreaterThan relation
  all hv1, hv2: HEAT | hv1 != hv2 implies no greaterThan[hv1, hv1]

  // Heat Flow
  HeatFlow.increases = HEAT_OF_COFFEE
  HeatFlow.decreases = HEAT_OF_CUP

  // State relation
  HEAT_OF_COFFEE.state = INCREASING
  TEMPERATURE_OF_COFFEE.state = INCREASING
  HEAT_OF_CUP.state = DECREASING
  TEMPERATURE_OF_CUP.state = DECREASING
}

pred ThermalThingTouchCondition[t: ThermalThing] {
  t.touches in Cup + Coffee implies 
    (greaterThan[HEAT_OF_COFFEE, HEAT_OF_CUP] or greaterThan[HEAT_OF_CUP, HEAT_OF_COFFEE] or 
    (greaterThan != greaterThan[HEAT_OF_COFFEE, HEAT_OF_CUP] and 
     greaterThan != greaterThan[HEAT_OF_CUP, HEAT_OF_COFFEE]))
}

fact {
  // Ensure conditions based on touches
  all t: ThermalThing | ThermalThingTouchCondition[t]
}

run {}