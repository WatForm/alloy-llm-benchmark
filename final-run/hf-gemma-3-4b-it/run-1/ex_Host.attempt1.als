sig Host {
  }

sig Link {
  from : Host
  to : Host
}

var Host.id : {Host}
var Link.id : {Link}

fact Disjoint {
  all x, y : Host { x != y }
  all x, y : Link { x != y }
}

fact Link_Host_Mapping {
  all x, y : Link {
    x.from = y
  }
}

fact Link_Host_Mapping2 {
  all x, y : Link {
    x.to = y
  }
}

fact Reverse_Link {
  all x, y : Link {
    if x.from == y.to and x.to == y.from then
      x in Link
    else
      false
  }
}

fact Reverse_Link_Exists {
  all x : Link {
    x.reverse in Link
  }
}