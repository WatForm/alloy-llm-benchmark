abstract sig Thing {}

abstract sig ThermalThing extends Thing {}

one sig Substance extends ThermalThing {}

one sig Cup extends ThermalThing {}

one sig Coffee extends Substance {}

abstract sig Property {}

sig ThermalProperty extends Property {}

sig HEAT, TEMPERATURE in ThermalProperty {}

one sig TEMPERATURE_OF_COFFEE extends TEMPERATURE {}

one sig TEMPERATURE_OF_CUP extends TEMPERATURE {}

one sig HEAT_OF_COFFEE extends HEAT {}

one sig HEAT_OF_CUP extends HEAT {}

abstract sig QuallitativeState {}

one sig INCREASING, DECREASING, NOCHANGE extends QuallitativeState {}

abstract sig Process {
  increases: one HEAT,
  decreases: one HEAT
}

one sig HeatFlow extends Process {}

sig ThingRelations {
  touches: one Thing,
  hasProperty: set Property
}

sig PropertyRelations {
  influences: set Property,
  state: one QuallitativeState
}

fact Model {
  Thing = ThermalThing
  ThermalThing = Substance + Cup
  Property = ThermalProperty
  disj[HEAT, TEMPERATURE]

  all t: Thing | t in ThingRelations
  all p: Property | p in PropertyRelations

  all t: ThingRelations | t.touches != t
  all t1, t2: ThingRelations |
    t1.touches = t2 implies t2.touches = t1

  ThingRelations.hasProperty =
    (Coffee -> TEMPERATURE_OF_COFFEE) +
    (Coffee -> HEAT_OF_COFFEE) +
    (Cup -> TEMPERATURE_OF_CUP) +
    (Cup -> HEAT_OF_CUP)

  PropertyRelations.influences =
    (HEAT_OF_COFFEE -> TEMPERATURE_OF_COFFEE) +
    (HEAT_OF_CUP -> TEMPERATURE_OF_CUP)

  all p: Process |
    one p.increases and one p.decreases

  all h: HEAT | lone h.greaterThan
  no iden & greaterThan
  greaterThan != ~greaterThan

  all t: ThermalThing |
    (t.touches not in Cup + Coffee) implies
      (no greaterThan and no HeatFlow)

  all t: ThermalThing |
    (t.touches in Cup + Coffee) iff
      (greaterThan = (HEAT_OF_COFFEE -> HEAT_OF_CUP) or
       greaterThan = (HEAT_OF_CUP -> HEAT_OF_COFFEE) or
       greaterThan !=
         ((HEAT_OF_COFFEE -> HEAT_OF_CUP) +
          (HEAT_OF_CUP -> HEAT_OF_COFFEE)))

  all t: ThermalThing |
    (t.touches in Cup + Coffee and
     greaterThan !=
       ((HEAT_OF_COFFEE -> HEAT_OF_CUP) +
        (HEAT_OF_CUP -> HEAT_OF_COFFEE)))
    implies
      (increases !=
         ((HeatFlow -> HEAT_OF_COFFEE) +
          (HeatFlow -> HEAT_OF_CUP)) and
       decreases !=
         ((HeatFlow -> HEAT_OF_COFFEE) +
          (HeatFlow -> HEAT_OF_CUP)))

  all t: ThermalThing |
    (t.touches in Cup + Coffee and
     greaterThan = (HEAT_OF_CUP -> HEAT_OF_COFFEE))
    implies
      (PropertyRelations.state =
         (HEAT_OF_COFFEE -> INCREASING) +
         (TEMPERATURE_OF_COFFEE -> INCREASING) +
         (HEAT_OF_CUP -> DECREASING) +
         (TEMPERATURE_OF_CUP -> DECREASING) and
       increases = HeatFlow -> HEAT_OF_COFFEE and
       decreases = HeatFlow -> HEAT_OF_CUP)

  all t: ThermalThing |
    (t.touches in Cup + Coffee and
     greaterThan = (HEAT_OF_COFFEE -> HEAT_OF_CUP))
    implies
      (PropertyRelations.state =
         (HEAT_OF_COFFEE -> DECREASING) +
         (TEMPERATURE_OF_COFFEE -> DECREASING) +
         (HEAT_OF_CUP -> INCREASING) +
         (TEMPERATURE_OF_CUP -> INCREASING) and
       decreases = HeatFlow -> HEAT_OF_COFFEE and
       increases = HeatFlow -> HEAT_OF_CUP)
}