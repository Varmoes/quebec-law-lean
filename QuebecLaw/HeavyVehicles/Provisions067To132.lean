namespace QuebecLaw.HeavyVehicles.Provisions067To132

/-- P-30.3, s. 87. Both archived editions mark this amendment not in force.
Returns the reference affected in Highway Safety Code s. 295(5). -/
def highwaySafety295Reference (section87CommencementVerified : Bool) : Nat :=
  if section87CommencementVerified then 51913 else 413

/-- P-30.3, s. 97. Both archived editions mark this amendment not in force.
This predicate concerns repeal by this amendment alone. -/
def highwaySafetySectionRepealedBy97 (sectionNumber : Nat)
    (section97CommencementVerified : Prop) : Prop :=
  section97CommencementVerified ∧ (sectionNumber = 413 ∨ sectionNumber = 414)

/-- P-30.3, s. 109(1). The archive integration notice expressly excludes the
deletion. Models only the consequence of independently verifying its application. -/
def highwaySafety510Section413ReferencePresent
    (referencePresentBefore verifiedDeletionApplies : Bool) : Bool :=
  referencePresentBefore && !verifiedDeletionApplies

end QuebecLaw.HeavyVehicles.Provisions067To132
