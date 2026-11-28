sig Phone {
  requests: set Phone,
  connects: lone Phone,
  forward: lone Phone
}

fact {
  connects in {src, dst: Phone |
    dst in src.requests.*forward and no dst.forward
  }

  all p: Phone | lone connects.p
}