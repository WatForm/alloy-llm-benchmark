sig Target {}

sig Addr extends Target {}

sig Name extends Target {}

sig Alias {}

sig Group {}

sig Book {
  addr: Name -> Target
}

fact {
  // All Addr and Name are Target
  Addr in Target
  Name in Target
  
  // Addr and Name are disjoint
  Addr & Name = none
  
  // Addr and Name together cover all Targets
  Addr + Name = Target

  // Alias and Group partition Name
  Alias in Name 
  Group in Name 

  // Each Book's addr relation
  all b: Book | 
    // No Name can reach itself through addr
    no n: Name | n in b.addr.n

  // Each Alias maps to at most one Target for every Book
  all b: Book, a: Alias | lone t: Target | a in b.addr.t 
}