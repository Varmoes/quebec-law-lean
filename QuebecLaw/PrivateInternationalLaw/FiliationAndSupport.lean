namespace QuebecLaw.PrivateInternationalLaw

structure FiliationBirthConnectingFactors (Law : Type) where
  childDomicileLaw : Law
  childNationalityLaw : Law
  parentDomicileLaws : List Law
  parentNationalityLaws : List Law
  deriving Repr

/-- Each factor is assessed at the time of birth. Repeated laws are allowed. -/
def FiliationBirthConnectingFactors.article3091CandidateLaws
    (facts : FiliationBirthConnectingFactors Law) : List Law :=
  [facts.childDomicileLaw, facts.childNationalityLaw] ++ facts.parentDomicileLaws ++
    facts.parentNationalityLaws

/-- The ordering records an external assessment of benefit to the child.
Equal ranks leave both candidates available. -/
def FiliationBirthConnectingFactors.article3091MostBeneficialLaws
    (facts : FiliationBirthConnectingFactors Law) (benefitRank : Law → Nat) : List Law :=
  let candidates := facts.article3091CandidateLaws
  candidates.filter fun candidate =>
    candidates.all fun other => decide (benefitRank other ≤ benefitRank candidate)

def article3091FiliationEffectsLaw (childDomicileLaw : Law) : Law :=
  childDomicileLaw

structure AdoptionApplicableLaws (Law : Type) where
  consentAndEligibility : Law
  effects : Law
  deriving Repr, DecidableEq

def article3092AdoptionApplicableLaws (childDomicileLaw adopterDomicileLaw : Law) :
    AdoptionApplicableLaws Law :=
  ⟨childDomicileLaw, adopterDomicileLaw⟩

def article3093CustodyLaw (childDomicileLaw : Law) : Law :=
  childDomicileLaw

/-- The fallback is triggered by inability to obtain support from the debtor under the primary law. -/
def article3094SupportLaw (creditorDomicileLaw debtorDomicileLaw : Law)
    (canObtainSupportFromDebtorUnderCreditorsDomicileLaw : Bool) : Law :=
  if canObtainSupportFromDebtorUnderCreditorsDomicileLaw then creditorDomicileLaw
  else debtorDomicileLaw

inductive SupportClaimantRelationship where
  | collateralRelation
  | connectedByMarriageOrCivilUnion
  | other
  deriving Repr, DecidableEq

/-- The relevant domicile law for the qualified relationship is supplied externally. -/
def article3095ClaimBarred (relationship : SupportClaimantRelationship)
    (debtorHasNoSupportObligationToPlaintiffUnderRelevantDomicileLaw : Bool) : Bool :=
  relationship != .other && debtorHasNoSupportObligationToPlaintiffUnderRelevantDomicileLaw

inductive SpousalSupportRelationshipEvent (Law : Type) where
  | divorce (applicableLaw : Law)
  | separationFromBedAndBoard (applicableLaw : Law)
  | civilUnionDissolution (applicableLaw : Law)
  | marriageOrCivilUnionAnnulment (applicableLaw : Law)
  | other
  deriving Repr, DecidableEq

def article3096SpousalSupportLaw : SpousalSupportRelationshipEvent Law → Option Law
  | .divorce applicableLaw
  | .separationFromBedAndBoard applicableLaw
  | .civilUnionDissolution applicableLaw
  | .marriageOrCivilUnionAnnulment applicableLaw => some applicableLaw
  | .other => none

end QuebecLaw.PrivateInternationalLaw
