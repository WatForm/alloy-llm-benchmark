sig Condition {}

sig Sensor {
    raise_alarm_on: set Condition
}

sig Qualification {
    conditions: set Condition
}

fact qualificationNonEmpty {
    all q: Qualification | some q.conditions
}

sig Expert {
    qualifications: set Qualification
}

fact expertQualificationsNonEmpty {
    all e: Expert | some e.qualifications
}

sig State {
    called_experts: set Expert,
    onsite_experts: set Expert,
    current_alarms: set Condition
}

fact distinctQualifications {
    all q1, q2: Qualification |
        q1 != q2 implies q1.conditions != q2.conditions
}

fact solvesAllAlarms {
    all s: State |
        all c: s.current_alarms |
            some e: s.called_experts + s.onsite_experts |
                some q: e.qualifications |
                    c in q.conditions
}

fact disjointCalledOnsite {
    all s: State |
        no (s.called_experts & s.onsite_experts)
}

fact minimalCalledExperts {
    all s: State |
        all e: s.called_experts |
            some c: s.current_alarms |
                no e2: ((s.called_experts - e) + s.onsite_experts) |
                    some q: e2.qualifications |
                        c in q.conditions
}