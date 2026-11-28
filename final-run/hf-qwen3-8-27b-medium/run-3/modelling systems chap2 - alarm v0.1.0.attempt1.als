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

fact uniqueness {
    all q1, q2: Qualification | q1 != q2 => q1.conditions != q2.conditions
}

fact solveAllAlarms {
    all s: State | s.current_alarms <= (s.called_experts + s.onsite_experts).qualifications.conditions
}

fact noOverlap {
    all s: State | s.called_experts & s.onsite_experts = none
}

fact noUnnecessaryCalledExpert {
    all s: State, e: Expert | e in s.called_experts =>
        s.current_alarms - (s.onsite_experts + (s.called_experts - e)).qualifications.conditions != none
}