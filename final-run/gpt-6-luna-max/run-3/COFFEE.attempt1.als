abstract sig QuallitativeState {}
one sig INCREASING, DECREASING, NOCHANGE extends QuallitativeState {}

abstract sig Property {
  influences: set Property,
  state: one QuallitativeState
}
sig ThermalProperty extends Property {}
sig HEAT extends ThermalProperty {
  greaterThan: lone HEAT
}
sig TEMPERATURE extends ThermalProperty {}
one sig TEMPERATURE_OF_COFFEE, TEMPERATURE_OF_CUP extends TEMPERATURE {}
one sig HEAT_OF_COFFEE, HEAT_OF_CUP extends HEAT {}

abstract sig Thing {
  touches: one Thing,
  hasProperty: set Property
}
abstract sig ThermalThing extends Thing {}
one sig Substance, Cup extends ThermalThing {}
one sig Coffee extends Substance {}

abstract sig Process {
  increases: one HEAT,
  decreases: one HEAT
}
lone sig HeatFlow extends Process {}

fact {
  (no (iden & touches))
  and (touches = ~touches)
  and (no (iden & greaterThan))
  and (greaterThan != ~greaterThan)
  and (
    hasProperty =
      ((Coffee -> (TEMPERATURE_OF_COFFEE + HEAT_OF_COFFEE)) +
       (Cup -> (TEMPERATURE_OF_CUP + HEAT_OF_CUP)))
  )
  and (
    influences =
      ((HEAT_OF_COFFEE -> TEMPERATURE_OF_COFFEE) +
       (HEAT_OF_CUP -> TEMPERATURE_OF_CUP))
  )
  and (
    (some t: ThermalThing |
      not (t.touches in (Cup + Coffee)))
    =>
    (no greaterThan and no HeatFlow)
  )
  and (
    all t: ThermalThing |
      ((t.touches in (Cup + Coffee)) <=>
        ((greaterThan = (HEAT_OF_COFFEE -> HEAT_OF_CUP)) or
         (greaterThan = (HEAT_OF_CUP -> HEAT_OF_COFFEE)) or
         (greaterThan !=
           ((HEAT_OF_COFFEE -> HEAT_OF_CUP) +
            (HEAT_OF_CUP -> HEAT_OF_COFFEE)))))
  )
  and (
    all t: ThermalThing |
      (((t.touches in (Cup + Coffee)) and
        (greaterThan !=
          ((HEAT_OF_COFFEE -> HEAT_OF_CUP) +
           (HEAT_OF_CUP -> HEAT_OF_COFFEE)))))
      =>
      ((increases != (HeatFlow -> (HEAT_OF_COFFEE + HEAT_OF_CUP))) and
       (decreases != (HeatFlow -> (HEAT_OF_COFFEE + HEAT_OF_CUP))))
  )
  and (
    all t: ThermalThing |
      (((t.touches in (Cup + Coffee)) and
        (greaterThan = (HEAT_OF_CUP -> HEAT_OF_COFFEE))))
      =>
      ((state =
          ((HEAT_OF_COFFEE -> INCREASING) +
           (TEMPERATURE_OF_COFFEE -> INCREASING) +
           (HEAT_OF_CUP -> DECREASING) +
           (TEMPERATURE_OF_CUP -> DECREASING))) and
       (increases = (HeatFlow -> HEAT_OF_COFFEE)) and
       (decreases = (HeatFlow -> HEAT_OF_CUP)))
  )
  and (
    all t: ThermalThing |
      (((t.touches in (Cup + Coffee)) and
        (greaterThan = (HEAT_OF_COFFEE -> HEAT_OF_CUP))))
      =>
      ((state =
          ((HEAT_OF_COFFEE -> DECREASING) +
           (TEMPERATURE_OF_COFFEE -> DECREASING) +
           (HEAT_OF_CUP -> INCREASING) +
           (TEMPERATURE_OF_CUP -> INCREASING))) and
       (decreases = (HeatFlow -> HEAT_OF_COFFEE)) and
       (increases = (HeatFlow -> HEAT_OF_CUP)))
  )
}