sig Phone {
  requests: set Phone,
  connects: lone Phone,
  forward: lone Phone
}

fact {
  all source, target: Phone |
    target in source.connects implies
      (some destination: source.requests |
        target in destination.*forward and no target.forward)

  all target: Phone | lone target.~connects
}