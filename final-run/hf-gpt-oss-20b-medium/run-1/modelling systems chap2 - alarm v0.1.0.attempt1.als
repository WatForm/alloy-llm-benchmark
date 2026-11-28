sig Condition {}
sig Sensor {}
sig Qualification {}
sig Expert {}
sig State {}

raise_alarm_on: Sensor -> Condition
conditions: Qualification -> Condition
qualifications: Expert -> Qualification
called_experts: State -> Expert
onsite_experts: State -> Expert
current_alarms: State -> Condition

fact qualificationNonEmpty {
    all q: Qualification | some q.conditions
}

fact expertQualificationsNonEmpty {
    all e: Expert | some e.qualifications
}

fact distinctQualifications {
    all q1, q2: Qualification |
        q1 != q2 implies q1.conditions != q2.conditions
}

fact solvesAllAlarms {
    all s: State |
        all c: s.current_alarms |
            some e: (s.called_experts + s.onsite_experts) |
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
                no e2: (s.called_experts - e) + s.onsite_experts |
                    some q: e2.qualifications |
                        c in q.conditions
}