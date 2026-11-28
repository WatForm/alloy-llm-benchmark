sig N {
   suivant: N
}

fact acyclic {
   no v: N | v in v.^suivant
}

fact noDuplicateReach {
   no a,b,c: N | b in a.suivant &&
                  c in a.suivant &&
                  c != b &&
                  b in c.*suivant
}