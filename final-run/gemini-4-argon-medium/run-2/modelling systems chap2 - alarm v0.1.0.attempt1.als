💭
 Let's translate the entities and facts directly.
Signatures: Condition, Sensor, Qualification, Expert, State.
Relations:
- Sensor.raise_alarm_on: set Condition
- Qualification.conditions: some Condition
- Expert.qualifications: some Qualification
- State.called_experts: set Expert
- State.onsite_experts: set Expert
- State.current_alarms: set Condition
Facts:
- Disjoint qualification conditions: `all disj q1, q2: Qualification | q1.conditions != q2.conditions`
- All states can solve all alarms: `all s: State | s.current_alarms in (s.onsite_experts + s.called_experts).qualifications.conditions`
- No expert in both called and onsite: `all s: State | no s.called_experts & s.onsite_experts`
- No called expert is unnecessary: `all s: State, e: s.called_experts | not (s.current_alarms in (s.onsite_experts + (s.called_experts - e)).qualifications.conditions)`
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

fact {
  all disj q1, q2: Qualification | q1.conditions != q2.conditions
  
  all s: State | s.current_alarms in (s.onsite_experts + s.called_experts).qualifications.conditions
  
  all s: State | no s.called_experts & s.onsite_experts
  
  all s: State, e: s.called_experts | not (s.current_alarms in (s.onsite_experts + (s.called_experts - e)).qualifications.conditions)
}