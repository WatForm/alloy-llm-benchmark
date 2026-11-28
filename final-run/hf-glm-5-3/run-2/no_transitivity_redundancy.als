sig N {
	suivant : set N
}

fact {
	// suivant is acyclic over N
	all n : N | n not in n.^suivant
	// suivant is acyclic
	no ^suivant & iden
	// no N can reach a N in one step and reach that same node in more than one step
	all n : N | no n.suivant & n.suivant.^suivant
}