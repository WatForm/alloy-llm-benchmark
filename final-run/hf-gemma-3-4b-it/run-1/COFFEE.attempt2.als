```alloy
sig Thing {
  touches : set Thing
  hasProperty : set Property
}

sig Property {
  influences : set Property
  state : QualitativeState
}

sig QualitativeState {
  INCREASING
  DECREASING
  NOCHANGE
}

sig Process {
  increases : Heat
  decreases : Heat
}

sig Heat {
  greaterThan : set Heat
}

sig Substance {
  Coffee : Heat
}

sig Cup extends Thing {
  TEMPERATURE_OF_CUP : Temperature
  HEAT_OF_CUP : Heat
}

sig Coffee extends Substance {
  TEMPERATURE_OF_COFFEE : Temperature
  HEAT_OF_COFFEE : Heat
}

sig Temperature {
  TEMPERATURE_OF_COFFEE
  TEMPERATURE_OF_CUP
}

sig HeatProperty extends Property {
  HEAT
  TEMPERATURE
}

sig HeatFlow extends Process {
  HEAT_OF_COFFEE
  HEAT_OF_CUP
}

sig ThermalThing extends Thing {
  touches : set Cup | set Coffee
}

sig ThermalProperty extends Property {
  HEAT
  TEMPERATURE
}

refl touches : Thing -> set Thing
refl hasProperty : Thing -> set Property
refl influences : Property -> set Property
refl state : QualitativeState
refl increases : Process -> Heat
refl decreases : Process -> Heat
refl greaterThan : Heat -> set Heat

const Coffee : Substance such that Coffee.Coffee = HeatFlow.HEAT_OF_COFFEE

const CupInstance : Cup such that CupInstance.HEAT_OF_CUP = HeatFlow.HEAT_OF_CUP

const CoffeeInstance : Coffee such that CoffeeInstance.TEMPERATURE_OF_COFFEE = HeatFlow.TEMPERATURE_OF_COFFEE

const CupTemperature : Temperature such that CupInstance.TEMPERATURE_OF_CUP = HeatFlow.TEMPERATURE_OF_CUP

const CoffeeHeat : Heat such that CoffeeInstance.HEAT_OF_COFFEE = HeatFlow.HEAT_OF_COFFEE

init
  all extends Thing
  all extends Property
  all extends Process
  all extends Heat
  all extends Substance
  all extends Cup
  all extends Coffee
  all extends Temperature
  all extends HeatProperty
  all extends HeatFlow

init
  CupInstance.touches = {}
  CoffeeInstance.touches = {}

init
  HeatFlow.increases = {}
  HeatFlow.decreases = {}

assert
  all Thing where t != null implies t.touches = t.touches

assert
  all Property where p != null implies p.influences = p.influences

assert
  all QualitativeState where q != null implies q = INCREASING | DECREASING | NOCHANGE

assert
  all Process where p != null implies p.increases = p.increases

assert
  all Heat where h != null implies h.greaterThan = h.greaterThan

assert
  all Substance where s != null implies s.Coffee = s.Coffee

assert
  all Cup extends Thing where c != null implies c.HEAT_OF_CUP = HeatFlow.HEAT_OF_CUP
  and c.TEMPERATURE_OF_CUP = HeatFlow.TEMPERATURE_OF_CUP

assert
  all Coffee extends Substance where co != null implies co.HEAT_OF_COFFEE = HeatFlow.HEAT_OF_COFFEE
  and co.TEMPERATURE_OF_COFFEE = HeatFlow.TEMPERATURE_OF_COFFEE
```