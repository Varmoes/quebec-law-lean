namespace QuebecLaw.Successions

def article748_creditorLegacyPresumedCompensation : Prop := False

def article749_ordinaryTestateRepresentation
    (legacyToAllIntestateDescendantsOrCollaterals claimantWouldRepresentOnIntestacy
      expresslyExcluded excludedByEffectOfWill : Prop) : Prop :=
  legacyToAllIntestateDescendantsOrCollaterals ∧ claimantWouldRepresentOnIntestacy ∧
    ¬ expresslyExcluded ∧ ¬ excludedByEffectOfWill

def article749_particularTitleRepresentationAuthorized
    (testatorProvidedForRepresentation : Prop) : Prop :=
  testatorProvidedForRepresentation

def article750_legacyLapses
    (legateeFailedToSurvive representationAvailable refuses unworthy
      diedBeforeConditionFulfilled conditionPurelyPersonal : Prop) : Prop :=
  (legateeFailedToSurvive ∧ ¬ representationAvailable) ∨ refuses ∨ unworthy ∨
    (diedBeforeConditionFulfilled ∧ conditionPurelyPersonal)

def article751_legacyLapsesForLoss
    (propertyTotallyPerished duringTestatorsLifetime beforeOpeningOfSuspensivelyConditionalLegacy :
      Prop) : Prop :=
  propertyTotallyPerished ∧
    (duringTestatorsLifetime ∨ beforeOpeningOfSuspensivelyConditionalLegacy)

inductive LegacyLossInsuranceTime where
  | atTestatorsDeath | atOpeningOfLegacy | afterOpeningOfLegacy

def article751_insuranceIndemnitySubstitutes (_time : LegacyLossInsuranceTime)
    (insurableLossOfBequeathedProperty indemnityExists : Prop) : Prop :=
  insurableLossOfBequeathedProperty ∧ indemnityExists

def article752_chargeLegacyLapses (primaryLegacyLapses causeDependsOnLegatee
    successorTakingObjectCanExecuteCharge : Prop) : Prop :=
  primaryLegacyLapses ∧ causeDependsOnLegatee ∧ ¬ successorTakingObjectCanExecuteCharge

inductive RemuneratedTestamentaryOffice where
  | liquidator | tutorToMinorChild | administratorOfPropertyOfOthers

def article753_remunerativeLegacyLapses (_office : RemuneratedTestamentaryOffice)
    (legacyAsRemuneration acceptsOffice : Prop) : Prop :=
  legacyAsRemuneration ∧ ¬ acceptsOffice

def article754_remunerativeLegacyResolved (_office : RemuneratedTestamentaryOffice)
    (legacyAsRemuneration holderCeasedToHoldOffice : Prop) : Prop :=
  legacyAsRemuneration ∧ holderCeasedToHoldOffice

/-- The denominator is the legally established reference duration for the full remuneration. -/
def article754_proportionalRemuneration
    (legacyValue serviceDuration referenceDuration remuneration : Nat) : Prop :=
  0 < referenceDuration ∧ remuneration * referenceDuration = legacyValue * serviceDuration

def article755_particularLegacyAccretes
    (legateesByParticularTitle propertyJointlyBequeathed lapseAsToOneLegatee : Prop) : Prop :=
  legateesByParticularTitle ∧ propertyJointlyBequeathed ∧ lapseAsToOneLegatee

inductive CobequestShareAssignment where
  | unassigned | equalAliquot | other

def article756_jointLegacyPresumption (particularTitle singleProvision
    wholePropertyBequeathedSeparatelyToSeveralBySameAct : Prop)
    (shares : CobequestShareAssignment) : Prop :=
  particularTitle ∧
    ((singleProvision ∧
      match shares with
      | .unassigned | .equalAliquot => True
      | .other => False) ∨ wholePropertyBequeathedSeparatelyToSeveralBySameAct)

def article757_conditionDeemedUnwritten
    (impossible contraryToPublicOrder restrictsSurvivingSpouseOnNewUnion : Prop) : Prop :=
  impossible ∨ contraryToPublicOrder ∨ restrictsSurvivingSpouseOnNewUnion

inductive TestamentaryContestPenalty where
  | penalClause | disinheritanceAsPenalClause | other

def article758_clauseDeemedUnwritten (intendedToPreventHeirOrParticularLegateeChallengingValidity :
    Prop) : TestamentaryContestPenalty → Prop
  | .penalClause | .disinheritanceAsPenalClause =>
    intendedToPreventHeirOrParticularLegateeChallengingValidity
  | .other => False

inductive ReceivingNotaryRelationship where
  | receivingNotary | notarysSpouse | notarysFirstDegreeRelative | other

def article759_legacyWithoutEffect : ReceivingNotaryRelationship → Prop
  | .receivingNotary | .notarysSpouse | .notarysFirstDegreeRelative => True
  | .other => False

def article759_otherProvisionsUnaffected (legacyAffectedUnderArticle otherProvisionsUnaffected : Prop) :
    Prop :=
  legacyAffectedUnderArticle → otherProvisionsUnaffected

end QuebecLaw.Successions
