sig Thing { touches: Thing, hasProperty: set Property }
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

pred greaterThan[hv, hv2: HEAT] {}

fact {
  // Disjoint sets
  all t1, t2: ThermalThing | t1 != t2 implies no t1.touches = t2

  // Touches relation
  all t: ThermalThing | some t.touches implies t.touches in Cup + Coffee
  no hv: HEAT | greaterThan[hv, hv]

  // Influences relation
  Coffee.hasProperty = TEMPERATURE_OF_COFFEE + HEAT_OF_COFFEE
  Cup.hasProperty = TEMPERATURE_OF_CUP + HEAT_OF_CUP
  HEAT_OF_COFFEE.influences = TEMPERATURE_OF_COFFEE
  HEAT_OF_CUP.influences = TEMPERATURE_OF_CUP

  // GreaterThan relation
  all hv1, hv2: HEAT | hv1 != hv2 implies no greaterThan[hv1, hv1]
  no greaterThan[hv, hv]

  // Heat Flow
  HeatFlow.increases = HEAT_OF_COFFEE
  HeatFlow.decreases = HEAT_OF_CUP

  // State relation
  state[HEAT_OF_COFFEE] = state[TEMPERATURE_OF_COFFEE]
  state[HEAT_OF_CUP] = state[TEMPERATURE_OF_CUP]
}

run {}