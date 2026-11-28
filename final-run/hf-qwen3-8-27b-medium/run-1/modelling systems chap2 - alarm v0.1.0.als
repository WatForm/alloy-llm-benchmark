sig Condition {}

sig Sensor {
    raise_alarm_on: set Condition
}

sig Qualification {
    conditions: set Condition
}

sig Expert {
    qualifications: set Qualification
}

sig State {
    called_experts: set Expert,
    onsite_experts: set Expert,
    current_alarms: set Condition
}

fact nonEmptyConditions {
    all q: Qualification | q.conditions != none
}

fact distinctQualConditions {
    all q1, q2: Qualification | q1 != q2 => q1.conditions != q2.conditions
}

fact nonEmptyQualifications {
    all e: Expert | e.qualifications != none
}

fact solveAllAlarms {
    all s: State |
        s.current_alarms - s.onsite_experts.qualifications.conditions - s.called_experts.qualifications.conditions = none
}

fact noOverlapExperts {
    all s: State |
        s.called_experts & s.onsite_experts = none
}

fact calledExpertNecessary {
    all s: State, e: Expert |
        e in s.called_experts =>
            s.current_alarms - s.onsite_experts.qualifications.conditions - (s.called_experts - e).qualifications.conditions != none
}