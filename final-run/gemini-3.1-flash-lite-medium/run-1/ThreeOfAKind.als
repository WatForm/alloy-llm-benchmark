abstract sig Suit {}
sig Card {
  suit: one Suit
}
one sig hand {
  content: set Card,
  suit: one Suit
}
{
  #content = 3
  all c: content | c.suit = suit
}