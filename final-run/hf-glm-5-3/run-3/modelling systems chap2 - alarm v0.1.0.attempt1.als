sig Condition {}

sig Sensor {
  raise_alarm_on: set Condition
}

sig Qualification {
  conditions: set Condition
} {
  some conditions
  all q: Qualification - this | q.conditions != conditions
}

sig Expert {
  qualifications: set Qualification
} {
  some qualifications
}

sig State {
  called_experts: set Expert,
  onsite_experts: set Expert,
  current_alarms: set Condition
} {
  no called_experts & onsite_experts

  current_alarms in (onsite_experts + called_experts).qualifications.conditions

  all e: called_experts |
    current_alarms not in
      (onsite_experts + called_experts - e).qualifications.conditions
}