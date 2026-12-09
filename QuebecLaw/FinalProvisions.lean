namespace QuebecLaw.FinalProvisions

inductive PredecessorCivilLegislation where
  | civilCodeOfLowerCanadaAsAmended
  | familyReformAct1980SectionOneAsAmended
  | civilCodeAmendmentAct1987
  deriving DecidableEq, Repr

/-- The 1980 replacement covers section 1, not the whole statute. The 1865
reference identifies the enactment adopting the Civil Code of Lower Canada. -/
def replacedCivilLegislation : List PredecessorCivilLegislation :=
  [.civilCodeOfLowerCanadaAsAmended, .familyReformAct1980SectionOneAsAmended,
    .civilCodeAmendmentAct1987]

structure CivilCodeCommencement where
  proposedDay : Nat
  fixedByGovernment : Bool
  conformsToCivilCodeReformImplementationLegislation : Bool

/-- The schedule supplies the authority and condition for commencement. The
date itself must come from the government act and implementing legislation. -/
def effectiveCommencementDay (facts : CivilCodeCommencement) : Option Nat :=
  if facts.fixedByGovernment && facts.conformsToCivilCodeReformImplementationLegislation then
    some facts.proposedDay
  else
    none

end QuebecLaw.FinalProvisions
