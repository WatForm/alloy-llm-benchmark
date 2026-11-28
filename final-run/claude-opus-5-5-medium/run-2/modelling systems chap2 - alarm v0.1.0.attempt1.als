sig Condition {}

sig Sensor {
  raise_alarm_on: set Condition
}

sig Qualification {
  conditions: some Condition
}

sig Expert {
  qualifications: some Qualification
}

sig State {
  called_experts: set Expert,
  onsite_experts: set Expert,
  current_alarms: set Condition
}

fact UniqueQualifications {
  all disj q1, q2: Qualification | q1.conditions != q2.conditions
}

pred solvesAll[s: State, experts: set Expert] {
  s.current_alarms in experts.qualifications.conditions
}

fact AllStatesSolveAlarms {
  all s: State | solvesAll[s, s.onsite_experts + s.called_experts]
}

fact NoOverlap {
  all s: State | no (s.called_experts & s.onsite_experts)
}

fact NoUnnecessaryCalled {
  all s: State, e: s.called_experts |
    not solvesAll[s, (s.onsite_experts + s.called_experts) - e]
}