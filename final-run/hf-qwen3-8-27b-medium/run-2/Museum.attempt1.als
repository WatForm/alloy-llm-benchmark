sig Picture {}
sig Client {}
sig Museum {}

rel loaned: Client -> Picture
rel desires: Client -> Picture
rel permanent: Museum -> Picture
rel onDisplay: Museum -> Picture

fact at_least_one_picture: #Picture >= 1
fact at_least_one_client: #Client >= 1
fact exactly_one_museum: #Museum = 1
fact every_picture_displayed_or_loaned: Picture = onDisplay[Museum] + loaned[Client]
fact permanent_implies_onDisplay: permanent => onDisplay
fact no_picture_both_onDisplay_and_loaned: onDisplay[Museum] & loaned[Client] = none
fact desires_not_equal_permanent: all c: Client | c.desires != permanent[Museum]
fact no_picture_both_desired_and_loaned: all c: Client | c.desires & c.loaned = none
fact desired_implies_loaned_by_some: desires[Client] <= loaned[Client]
fact distinct_clients_no_shared_loaned: all c1, c2: Client | c1 != c2 => c1.loaned & c2.loaned = none