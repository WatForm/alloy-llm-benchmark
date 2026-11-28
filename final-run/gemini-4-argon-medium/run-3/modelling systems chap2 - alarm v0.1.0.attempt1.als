úm
```
sig Condition {}

sig Sensor {
    raise_alarm_on: set Condition
}

sig Qualification {
    conditions: some Condition
}

fact {
    all disj q1, q2: Qualification | q1.conditions != q2.conditions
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
    all s: State | {
        s.current_alarms in (s.onsite_experts + s.called_experts).qualifications.conditions
        no s.called_experts & s.onsite_experts
        all e: s.called_experts | !(s.current_alarms in (s.onsite_experts + (s.called_experts - e)).qualifications.conditions)
    }
}
```!]
 Let's remove the markdown block! The prompt says: "Do not wrap the code in ```alloy or any other markers."sig Condition {}

sig Sensor {
    raise_alarm_on: set Condition
}

sig Qualification {
    conditions: some Condition
}

fact {
    all disj q1, q2: Qualification | q1.conditions != q2.conditions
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
    all s: State | {
        s.current_alarms in (s.onsite_experts + s.called_experts).qualifications.conditions
        no s.called_experts & s.onsite_experts
        all e: s.called_experts | !(s.current_alarms in (s.onsite_experts + (s.called_experts - e)).qualifications.conditions)
    }
}