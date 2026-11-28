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

sig Process { increases: Heat, decreases: Heat }
one sig HeatFlow extends Process {}

pred greaterThan[hv1, hv2: Heat] {}

fact {
  all t1, t2: ThermalThing | t1 != t2 implies no t1.touches = t2.touches

  all t: ThermalThing | (some t.touches implies t.touches in Cup + Coffee)

  no hv: Heat | greaterThan[hv, hv]

  Coffee.hasProperty = TEMPERATURE_OF_COFFEE + HEAT_OF_COFFEE
  Cup.hasProperty = TEMPERATURE_OF_CUP + HEAT_OF_CUP
  HEAT_OF_COFFEE.influences = TEMPERATURE_OF_COFFEE
  HEAT_OF_CUP.influences = TEMPERATURE_OF_CUP

  all hv1, hv2: Heat | hv1 != hv2 implies no greaterThan[hv1, hv1]

  no hv: Heat | greaterThan[HEAT_OF_COFFEE, HEAT_OF_CUP] or greaterThan[HEAT_OF_CUP, HEAT_OF_COFFEE]
}

fact {
  all t: ThermalThing | 
  (t.touches in Cup + Coffee implies 
    (greaterThan[HEAT_OF_COFFEE, HEAT_OF_CUP] or greaterThan[HEAT_OF_CUP, HEAT_OF_COFFEE] or
    (greaterThan != greaterThan[HEAT_OF_COFFEE, HEAT_OF_CUP] and 
     greaterThan != greaterThan[HEAT_OF_CUP, HEAT_OF_COFFEE])))
}

fact {
  all t: ThermalThing | 
  (t.touches in Cup + Coffee and 
    greaterThan[HEAT_OF_COFFEE, HEAT_OF_CUP] implies 
    (HEAT_OF_COFFEE.state = INCREASING and TEMPERATURE_OF_COFFEE.state = INCREASING and
    HEAT_OF_CUP.state = DECREASING and TEMPERATURE_OF_CUP.state = DECREASING))

  all t: ThermalThing | 
  (t.touches in Cup + Coffee and 
    greaterThan[HEAT_OF_CUP, HEAT_OF_COFFEE] implies 
    (HEAT_OF_COFFEE.state = DECREASING and TEMPERATURE_OF_COFFEE.state = DECREASING and
    HEAT_OF_CUP.state = INCREASING and TEMPERATURE_OF_CUP.state = INCREASING))
}

fact {
  HeatFlow.increases = HEAT_OF_COFFEE
  HeatFlow.decreases = HEAT_OF_CUP
}