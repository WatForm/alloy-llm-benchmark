sig N {
	suivant : set N
}

fact {
	all n : N | n not in n.^suivant
}

fact {
	no iden & ^suivant
}

fact {
	no n, m : N | m in n.suivant and m in n.suivant.^suivant
}