sig Phone {
	requests: set Phone,
	connects: lone Phone,
	forward: lone Phone
}

fact {
	all source, target: Phone |
		source->target in connects implies
			some destination: Phone |
				source->destination in requests and
				target in destination.*forward and
				no target.forward
}

fact {
	all p: Phone | lone connects.p
}