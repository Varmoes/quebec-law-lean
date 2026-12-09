namespace QuebecLaw.Evidence

inductive Article2843TestimonyContent where
  | factsPersonallyKnown
  | expertOpinion
  | other
  deriving Repr, DecidableEq

def Article2843TestimonyContent.meetsProofRequirements (content : Article2843TestimonyContent)
    (depositionInProceeding partiesConsentedToAlternative lawProvidesAlternative : Bool) :
    Bool :=
  content != .other && (depositionInProceeding || partiesConsentedToAlternative ||
    lawProvidesAlternative)

/-- A child who does not understand the oath may, on the other findings, testify unsworn. -/
def article2844ChildMayTestifyUnsworn (judgeFindsDoesNotUnderstandOath
    judgeFindsMatureEnoughToRelateKnownFacts understandsDutyOfTruth : Bool) : Bool :=
  judgeFindsDoesNotUnderstandOath && judgeFindsMatureEnoughToRelateKnownFacts &&
    understandsDutyOfTruth

/-- One witness can suffice except that a judgment cannot rest solely on the child's unsworn testimony. -/
def article2844SoleWitnessNotBarredAsBasisForJudgment
    (unswornChildTestimonyUnderThisRule : Bool) : Bool :=
  !unswornChildTestimonyUnderThisRule

def article2845ProbativeForceAssessedByCourt : Bool :=
  true

inductive Article2846PresumptionSource where
  | law
  | court
  deriving Repr, DecidableEq

/-- The inference is classified as one from an established fact to an unknown fact. -/
def Article2846PresumptionSource.meetsDefinition (_source : Article2846PresumptionSource)
    (inferenceFromKnownToUnknownFact : Bool) : Bool :=
  inferenceFromKnownToUnknownFact

inductive Article2847LegalPresumptionKind where
  | presumedFact
  | deemedFact
  deriving Repr, DecidableEq

/-- The underlying fact is one to which the law specially attaches the presumption. -/
def article2847ExemptFromFurtherProof (underlyingFactEstablished : Bool)
    (presumption : Option Article2847LegalPresumptionKind) : Bool :=
  underlyingFactEstablished && presumption.isSome

def Article2847LegalPresumptionKind.rebuttable (kind : Article2847LegalPresumptionKind) : Bool :=
  match kind with
  | .presumedFact => true
  | .deemedFact => false

structure Article2848OrdinaryResJudicataFacts where
  concernsObjectOfJudgment : Bool
  sameCause : Bool
  samePartiesInSameQualities : Bool
  sameThingAppliedFor : Bool
  deriving Repr

def Article2848OrdinaryResJudicataFacts.absolutePresumptionApplies
    (facts : Article2848OrdinaryResJudicataFacts) : Bool :=
  facts.concernsObjectOfJudgment && facts.sameCause &&
    facts.samePartiesInSameQualities && facts.sameThingAppliedFor

inductive Article2848ClassActionRole where
  | party
  | member (optedOut : Bool)
  | other
  deriving Repr, DecidableEq

/-- Applies to a judgment disposing of the class action. -/
def Article2848ClassActionRole.boundByJudgment (role : Article2848ClassActionRole) : Bool :=
  match role with
  | .party => true
  | .member optedOut => !optedOut
  | .other => false

/-- The court's discretion only extends to presumptions that meet all three criteria. -/
def article2849WithinCourtDiscretion (serious precise concordant : Bool) : Bool :=
  serious && precise && concordant

def article2850MeetsAdmissionDefinition (acknowledgesFact mayHaveLegalConsequencesAgainstMaker :
    Bool) : Bool :=
  acknowledgesFact && mayHaveLegalConsequencesAgainstMaker

inductive Article2851AdmissionForm where
  | express
  | impliedOtherThanSilenceAlone
  | silenceAlone (caseProvidedByLaw : Bool)
  deriving Repr, DecidableEq

def Article2851AdmissionForm.allowed (form : Article2851AdmissionForm) : Bool :=
  match form with
  | .express | .impliedOtherThanSilenceAlone => true
  | .silenceAlone provided => provided

inductive Article2852AdmissionEffect where
  | proofAgainstParty
  | probativeForceForCourtToAssess
  deriving Repr, DecidableEq

def article2852AdmissionEffect (partyOrAuthorizedMandatary madeInProceedingInvoked : Bool) :
    Article2852AdmissionEffect :=
  if partyOrAuthorizedMandatary && madeInProceedingInvoked then .proofAgainstParty
  else .probativeForceForCourtToAssess

/-- A qualifying judicial admission can be revoked only on proof of factual error. -/
def article2852JudicialAdmissionMayBeRevoked (errorOfFactProved : Bool) : Bool :=
  errorOfFactProved

structure Article2853AdmissionDivisionFacts where
  containsFactsForeignToIssue : Bool
  objectedPartImplausible : Bool
  objectedPartContradictedByIndicationsOfBadFaith : Bool
  objectedPartContradictedByOtherEvidence : Bool
  admittedFactsUnrelatedToEachOther : Bool
  deriving Repr

def Article2853AdmissionDivisionFacts.divisionAllowed (facts : Article2853AdmissionDivisionFacts) :
    Bool :=
  facts.containsFactsForeignToIssue || facts.objectedPartImplausible ||
    facts.objectedPartContradictedByIndicationsOfBadFaith ||
    facts.objectedPartContradictedByOtherEvidence || facts.admittedFactsUnrelatedToEachOther

inductive Article2853_1Expression where
  | expressSympathyOrRegret
  | impliedSympathyOrRegret
  | other
  deriving Repr, DecidableEq

def Article2853_1Expression.isApology (expression : Article2853_1Expression) : Bool :=
  expression != .other

inductive Article2853_1ApologyUse where
  | asAdmission
  | asEvidence
  | inDeterminingFaultOrLiability
  | toInterruptPrescription
  | toCancelOrReduceApplicableInsurance
  deriving Repr, DecidableEq

/-- All listed effects are barred for a classified apology. -/
def article2853_1ApologyUseBarred (classifiedApology : Bool) (_use : Article2853_1ApologyUse) :
    Bool :=
  classifiedApology

inductive Article2854RealEvidenceForm where
  | object
  | sensoryRepresentationOfObjectFactOrPlace
  | outsideModelledForms
  deriving Repr, DecidableEq

def Article2854RealEvidenceForm.mayEnableDirectFindings (form : Article2854RealEvidenceForm) :
    Bool :=
  form != .outsideModelledForms

inductive Article2855RealEvidenceClass where
  | ordinary
  | technologyDocument (section5ThirdParagraphApplies : Bool)
  deriving Repr

/-- Validates only the statutory authenticity requirement, not overall admissibility or weight. -/
def Article2855RealEvidenceClass.authenticityRequirementMet
    (evidence : Article2855RealEvidenceClass) (authenticityEstablishedBySeparateProof : Bool) :
    Bool :=
  match evidence with
  | .ordinary => authenticityEstablishedBySeparateProof
  | .technologyDocument specialCase => !specialCase || authenticityEstablishedBySeparateProof

/-- Reasonableness is assessed by the court; the inference must arise from the real evidence. -/
def article2856CourtMayDrawInference (reasonablenessFoundFromRealEvidence : Bool) : Bool :=
  reasonablenessFoundFromRealEvidence

end QuebecLaw.Evidence
