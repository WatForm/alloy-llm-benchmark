sig Condition {} 
sig Sensor { raise_alarm_on: set Condition } 
sig Qualification { conditions: set Condition } 
fact { 
  all q1, q2: Qualification | q1 != q2 => q1.conditions != q2.conditions 
} 
sig Expert { qualifications: set Qualification } 
sig State { 
  called_experts: set Expert, 
  onsite_experts: set Expert, 
  current_alarms: set Condition 
} 
fact { 
  all s: State | 
    (s.current_alarms in (s.onsite_experts.qualifications.conditions) or s.current_alarms in (s.called_experts.qualifications.conditions)) 
} 
fact { 
  all s: State | 
    no (s.called_experts & s.onsite_experts) 
} 
fact { 
  all s: State, ce: Expert | 
    ce in s.called_experts => 
    (s.current_alarms in (s.onsite_experts.qualifications.conditions) or s.current_alarms in s.called_experts.qualifications.conditions) 
}