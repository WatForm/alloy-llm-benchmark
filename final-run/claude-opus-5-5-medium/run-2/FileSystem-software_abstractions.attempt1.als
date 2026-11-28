abstract sig Object {}

sig Directory extends Object {
	contents : set Object
}

sig File extends Object {}

sig Alias in File {
	to : one Object
}

one sig Root in Directory {}

fact {
	no Root & Directory.contents
}

fact {
	Object - Root in Root.^contents
}

fact {
	no o : Object | o in o.^contents
}

fact {
	all o : Object | lone contents.o
}

fact {
	no o : Object | o in o.^to
}