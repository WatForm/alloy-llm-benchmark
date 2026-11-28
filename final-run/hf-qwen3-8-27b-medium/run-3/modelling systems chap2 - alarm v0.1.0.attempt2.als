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
    all s: State, c: Condition | c in s.current_alarms =>
        c in s.onsite_experts.qualifications.conditions or c in s.called_experts.qualifications.conditions
}

fact noOverlap {
    all s: State | s.called_experts & s.onsite_experts = none
}

fact noUnnecessaryCalledExpert {
    all s: State, e: Expert | e in s.called_experts =>
        some c: Condition | c in s.current_alarms and not (c in s.onsite_experts.qualifications.conditions) and not (c in (s.called_experts - e).qualifications.conditions)
}