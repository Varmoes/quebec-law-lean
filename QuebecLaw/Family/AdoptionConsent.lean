namespace QuebecLaw.Family

inductive Article551EstablishedFiliation where
  | neitherParent
  | oneParent (thatParentConsented : Bool)
  | bothParents (firstParentConsented secondParentConsented : Bool)
  deriving Repr, DecidableEq

/-- Ordinary parental consent route. Articles 552 and 553 supply separate
rules where a parent cannot give the consent. -/
def article551ParentalConsentSufficient : Article551EstablishedFiliation → Bool
  | .neitherParent => false
  | .oneParent consented => consented
  | .bothParents first second => first && second

inductive AdoptionParentConsentAvailability where
  | available
  | deceased
  | unableToExpressWill
  | deprivedOfParentalAuthority
  deriving Repr, DecidableEq

def AdoptionParentConsentAvailability.unavailable (status : AdoptionParentConsentAvailability) :
    Bool :=
  status != .available

/-- Applies when filiation is established with both parents and one parent's
status makes consent from that parent unavailable. -/
def article552OtherParentConsentSufficient
    (bothParentalBondsEstablished : Bool)
    (nonConsentingParent consentingParent : AdoptionParentConsentAvailability)
    (otherParentConsentedSeparatelyForEachFiliationBond : Bool) : Bool :=
  bothParentalBondsEstablished && nonConsentingParent.unavailable &&
    !consentingParent.unavailable && otherParentConsentedSeparatelyForEachFiliationBond

def article553TutorConsentRequired
    (firstParent secondParent : AdoptionParentConsentAvailability) (childHasTutor : Bool) :
    Bool :=
  firstParent.unavailable && secondParent.unavailable && childHasTutor

def article553TutorConsentRequirementMet
    (firstParent secondParent : AdoptionParentConsentAvailability)
    (childHasTutor tutorConsentedSeparatelyForEachFiliationBond : Bool) : Bool :=
  !article553TutorConsentRequired firstParent secondParent childHasTutor ||
    tutorConsentedSeparatelyForEachFiliationBond

def article554MinorParentMayConsentPersonallyWithoutAuthorization (applicantIsMinorParent : Bool) :
    Bool :=
  applicantIsMinorParent

inductive Article555SpouseStatus where
  | marriedOrCivilUnion
  | deFacto (completedYearsOfCohabitation : Nat)
  deriving Repr, DecidableEq

def Article555SpouseStatus.qualifies : Article555SpouseStatus → Bool
  | .marriedOrCivilUnion => true
  | .deFacto years => decide (3 ≤ years)

inductive Article555SpecialConsentBeneficiary where
  | ascendantOfChild
  | collateralRelative (degree : Nat)
  | spouseOfAscendant (status : Article555SpouseStatus)
  | spouseOfCollateralRelative (degree : Nat) (status : Article555SpouseStatus)
  | spouseOfParent (status : Article555SpouseStatus)
  | other
  deriving Repr, DecidableEq

def Article555SpecialConsentBeneficiary.qualifies : Article555SpecialConsentBeneficiary → Bool
  | .ascendantOfChild => true
  | .collateralRelative degree => decide (1 ≤ degree ∧ degree ≤ 3)
  | .spouseOfAscendant status | .spouseOfParent status => status.qualifies
  | .spouseOfCollateralRelative degree status =>
    decide (1 ≤ degree ∧ degree ≤ 3) && status.qualifies
  | .other => false

inductive Article555AdoptionConsentKind where
  | general
  | special (beneficiary : Article555SpecialConsentBeneficiary)
  deriving Repr, DecidableEq

/-- Concerns the form of consent and permissible beneficiary, with other
adoption and consent conditions assessed separately. -/
def article555ConsentKindAllowed : Article555AdoptionConsentKind → Bool
  | .general => true
  | .special beneficiary => beneficiary.qualifies

/-- Before placement, effective consent delegates parental authority by law to
the person to whom the child is entrusted. -/
def article556AuthorityDelegatedByConsent
    (effectiveConsent childEntrustedToPerson placementOrderMade : Bool) : Bool :=
  effectiveConsent && childEntrustedToPerson && !placementOrderMade

end QuebecLaw.Family
