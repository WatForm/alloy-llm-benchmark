sig Phone {
  requests: set Phone,
  connects: lone Phone,
  forward: lone Phone
}

fact ConnectsFollowRequestsAndForwards {
  connects in requests.*forward :> (Phone - forward.Phone)
}

fact NoSharedConnectionTarget {
  all p: Phone | lone connects.p
}