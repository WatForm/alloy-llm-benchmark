sig Condition {}

sig Sensor {
  raise_alarm_on : set Condition
}

sig Qualification {
  conditions : set Condition
}

sig Expert {
  qualifications : set Qualification
}

sig State {
  called_experts : set Expert,
  onsite_experts : set Expert,
  current_alarms : set Condition
}

fact QualificationConditionsNonEmpty {
  all q : Qualification | some q.conditions
}

fact UniqueQualificationConditions {
  all disj q1, q2 : Qualification | q1.conditions != q2.conditions
}

fact ExpertQualificationsNonEmpty {
  all e : Expert | some e.qualifications
}

fact AllStatesSolveAlarms {
  all s : State |
    s.current_alarms in
      (s.called_experts + s.onsite_experts).qualifications.conditions
}

fact NoExpertInBothSets {
  all s : State | no (s.called_experts & s.onsite_experts)
}

fact CalledExpertsNecessary {
  all s : State, e : s.called_experts |
    some s.current_alarms -
      (s.called_experts + s.onsite_experts - e).qualifications.conditions
}