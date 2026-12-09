namespace QuebecLaw.DisclosureOfWrongdoings

/-- Section 21. The duty covers information received in office, including identities
of people seeking information about disclosure or reprisals protection. -/
def ethicsAndIntegrityConfidentialityComplied
    (exercisingEthicsAndIntegrityFunctions keptInformationConfidential
      necessaryMeasuresTaken : Prop) : Prop :=
  exercisingEthicsAndIntegrityFunctions →
    keptInformationConfidential ∧ necessaryMeasuresTaken

def inquiryIdentityProtected (contactedEthicsAndIntegrityOfficial
    seeksDisclosureOrReprisalProtectionInformation : Prop) : Prop :=
  contactedEthicsAndIntegrityOfficial ∧ seeksDisclosureOrReprisalProtectionInformation

/-- Sections 26 and 26.1. Each provider makes the statutory assessment for its route. -/
inductive DisclosureLegalAdviceProvider where
  | publicProtector
  | ethicsCommissioner
  deriving DecidableEq, Repr

structure DisclosureLegalAdviceFacts where
  chaptersIIThroughIII_1Apply : Prop
  chapterIII_2Applies : Prop
  disclosureInvolvesPublicProtector : Prop
  makingDisclosure : Prop
  wishingToMakeDisclosure : Prop
  cooperatingInAuditOrInvestigationBasedOnDisclosure : Prop
  providerConsidersSpecialSituationWarrantsLegalAssistance : Prop

def DisclosureLegalAdviceFacts.eligible (facts : DisclosureLegalAdviceFacts)
    (provider : DisclosureLegalAdviceProvider) : Prop :=
  (facts.makingDisclosure ∨ facts.wishingToMakeDisclosure ∨
    facts.cooperatingInAuditOrInvestigationBasedOnDisclosure) ∧
  facts.providerConsidersSpecialSituationWarrantsLegalAssistance ∧
  match provider with
  | .publicProtector => facts.chaptersIIThroughIII_1Apply
  | .ethicsCommissioner => facts.chapterIII_2Applies ∧ facts.disclosureInvolvesPublicProtector

def disclosureAdviceProvisionComplies (eligible adviceAccessProvided
    mannerAndDurationDeterminedByProviderForCase : Prop) : Prop :=
  eligible → adviceAccessProvided ∧ mannerAndDurationDeterminedByProviderForCase

/-- Section 26.2 applies to the functions assigned by this Act. -/
def disclosureFunctionsExercisedInPrivate (publicProtectorActFunction exercisedInPrivate : Prop) :
    Prop :=
  publicProtectorActFunction → exercisedInPrivate

/-- Sections 27–29. The proceedings bar and the review or injunction restrictions have
distinct conditions. -/
inductive ProtectedDisclosureRole where
  | publicProtector
  | deputyPublicProtector
  | publicProtectorPublicServant
  | publicProtectorEmployee
  | ethicsAndIntegrityOfficer
  deriving DecidableEq, Repr

def disclosureOfficialProceedingsBar (_role : ProtectedDisclosureRole)
    (goodFaithActOrOmission inExerciseOfFunctions : Prop) : Prop :=
  goodFaithActOrOmission ∧ inExerciseOfFunctions

inductive DisclosureOfficialRecourse where
  | civilProcedureJudicialReview
  | injunction
  deriving DecidableEq, Repr

def disclosureRecourseBar (_role : ProtectedDisclosureRole) (_recourse : DisclosureOfficialRecourse)
    (inExerciseOfFunctions questionOfJurisdiction : Prop) : Prop :=
  inExerciseOfFunctions ∧ ¬ questionOfJurisdiction

/-- Section 29 models a ruling contrary to either underlying protection as sufficient,
following the English disjunction. The French conjunction is tracked for legal review. -/
def disclosureSummaryAnnulmentAllowed (courtOfAppealJudge application
    violatesSection27 violatesSection28 : Prop) : Prop :=
  courtOfAppealJudge ∧ application ∧ (violatesSection27 ∨ violatesSection28)

/-- Section 29.1 overrides contrary law as to compelled evidence and the specified access
and correction rights as to the protected information. -/
inductive ProtectedDisclosureInformationAction where
  | compelledDeposition
  | compelledDocumentProduction
  | accessAsOfRight
  | correctionAsOfRight
  deriving DecidableEq, Repr

def disclosureInformationActionBar (_role : ProtectedDisclosureRole)
    (_action : ProtectedDisclosureInformationAction)
    (informationObtainedInExerciseOfFunctions : Prop) : Prop :=
  informationObtainedInExerciseOfFunctions

end QuebecLaw.DisclosureOfWrongdoings
