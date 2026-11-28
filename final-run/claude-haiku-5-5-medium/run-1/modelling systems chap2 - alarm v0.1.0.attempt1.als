```alloy
sig Condition {}

sig Sensor {
    raise_alarm_on: set Condition
}

sig Qualification {
    conditions: set Condition
}

sig Expert {
    qualifications: some Qualification
}

sig State {
    called_experts: set Expert,
    onsite_experts: set Expert,
    current_alarms: set Condition
}

fact QualificationConditionsNonEmpty {
    all q: Qualification | some q.conditions
}

fact DistinctQualificationConditions {
    all disj q1, q2: Qualification | q1.conditions != q2.conditions
}

fact StateCanSolveAllAlarms {
    all s: State | s.current_alarms in (s.called_experts + s.onsite_experts).qualifications.conditions
}

fact CalledAndOnsiteDisjoint {
    all s: State | no s.called_experts & s.onsite_experts
}

fact CalledExpertsNecessary {
    all s: State, e: s.called_experts |
        s.current_alarms not in ((s.called_experts - e) + s.onsite_experts).qualifications.conditions
}
```