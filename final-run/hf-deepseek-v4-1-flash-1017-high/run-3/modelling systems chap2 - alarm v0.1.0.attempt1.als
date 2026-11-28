sig Condition {}

sig Sensor {
  raise_alarm_on: set Condition
}

sig Qualification {
  conditions: some Condition
}

fact distinctQualificationConditions {
  all disj q1, q2: Qualification |
    q1.conditions != q2.conditions
}

sig Expert {
  qualifications: some Qualification
}

sig State {
  called_experts: set Expert,
  onsite_experts: set Expert,
  current_alarms: set Condition
}

fact solveAllAlarms {
  all s: State |
    s.current_alarms in (s.onsite_experts + s.called_experts).qualifications.conditions
}

fact noExpertInBothExpertSets {
  all s: State |
    no (s.called_experts & s.onsite_experts)
}

fact allCalledExpertsAreNecessary {
  all s: State |
    all e: s.called_experts |
      not (s.current_alarms in (s.onsite_experts + (s.called_experts - e)).qualifications.conditions)
}