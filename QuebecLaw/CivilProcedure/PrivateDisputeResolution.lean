namespace QuebecLaw.CivilProcedure

inductive PrivateDisputeProcess where
  | negotiation
  | mediation
  | arbitration
  | other (fitsPartiesAndTheyConsiderAppropriate similarToMediationOrArbitration : Bool)
  deriving Repr, DecidableEq

def article1MayChoosePrivateProcess
    (mutualAgreement processAimsToPreventOrResolveDispute : Bool)
    (process : PrivateDisputeProcess) : Bool :=
  mutualAgreement && processAimsToPreventOrResolveDispute &&
    match process with
    | .negotiation | .mediation | .arbitration => true
    | .other appropriate _ => appropriate

/-- The statutory requirement concerns consideration, regardless of whether
the parties ultimately choose or undertake a private process. -/
def article1PreCourtConsiderationRequirementMet (privateProcessConsideredBeforeReferral : Bool) :
    Bool :=
  privateProcessConsideredBeforeReferral

structure Article2PartyParticipationFacts where
  participatesVoluntarily : Bool
  actsInGoodFaith : Bool
  transparentIncludingInformationHeld : Bool
  activelyCooperatesToFindSolution : Bool
  cooperatesWithApplicablePreCourtProtocol : Bool
  sharesProcessCosts : Bool
  deriving Repr

def Article2PartyParticipationFacts.requirementsMet (facts : Article2PartyParticipationFacts) :
    Bool :=
  facts.participatesVoluntarily && facts.actsInGoodFaith && facts.transparentIncludingInformationHeld &&
    facts.activelyCooperatesToFindSolution && facts.cooperatesWithApplicablePreCourtProtocol &&
    facts.sharesProcessCosts

/-- Applies to participating parties and any third person assisting them. -/
def article2StepsProportionate
    (costProportionateToNatureAndComplexity timeProportionateToNatureAndComplexity : Bool) :
    Bool :=
  costProportionateToNatureAndComplexity && timeProportionateToNatureAndComplexity

def article2PartiesStepsAndAgreementsComply
    (respectHumanRightsAndFreedoms respectOtherPublicOrderRules : Bool) : Bool :=
  respectHumanRightsAndFreedoms && respectOtherPublicOrderRules

def article3ThirdPersonSelectionRequirementsMet
    (jointlyChosen capableOfImpartiality capableOfDiligence capableOfGoodFaith : Bool) : Bool :=
  jointlyChosen && capableOfImpartiality && capableOfDiligence && capableOfGoodFaith

inductive Article3ThirdPersonFault where
  | intentional
  | gross
  | ordinaryOrNone
  deriving Repr, DecidableEq

/-- The immunity can bar liability for a volunteer or disinterested third
person. An exception to the immunity leaves other liability conditions open. -/
def article3QualifiedImmunityApplies (actsAsVolunteerOrForDisinterestedMotive : Bool)
    (fault : Article3ThirdPersonFault) : Bool :=
  actsAsVolunteerOrForDisinterestedMotive && fault == .ordinaryOrNone

/-- The scope includes things said, written or done during the process. -/
def article4ConfidentialityDutyApplies
    (partyOrAssistingThirdPerson concernsConductDuringPrivateProcess
      agreementOrSpecialLawAllowsDisclosure : Bool) : Bool :=
  partyOrAssistingThirdPerson && concernsConductDuringPrivateProcess &&
    !agreementOrSpecialLawAllowsDisclosure

inductive Article4ProtocolFilingContent where
  | preCourtProtocolContent
  | evidenceExchangedToPrepareOrImplementProtocol
  deriving Repr, DecidableEq

def article4ProtocolMaterialMayBeFiled (partiesAgreedToCourtFiling : Bool)
    (_material : Article4ProtocolFilingContent) : Bool :=
  partiesAgreedToCourtFiling

inductive Article5DisclosurePurpose where
  | research
  | teaching
  | statistics
  | generalEvaluationOfProcessOrResults
  | other
  deriving Repr, DecidableEq

def article5DisclosureDoesNotBreachConfidentiality
    (assistingThirdPerson noPersonalInformationRevealed : Bool)
    (purpose : Article5DisclosurePurpose) : Bool :=
  assistingThirdPerson && noPersonalInformationRevealed && purpose != .other

def article6PrivateProcedureDeterminedAsRequired
    (partiesDeterminedProcedure participationOfInvolvedThirdPersonMetIfApplicable : Bool) : Bool :=
  partiesDeterminedProcedure && participationOfInvolvedThirdPersonMetIfApplicable

def article6BookVIISuppliesAdditionalRules (process : PrivateDisputeProcess)
    (procedureNeedsSupplementation : Bool) : Bool :=
  procedureNeedsSupplementation &&
    match process with
    | .mediation | .arbitration => true
    | .other _ similar => similar
    | .negotiation => false

/-- This article preserves access to court by default for processes other
than arbitration. It does not determine the legal effects of arbitration. -/
def article7NoWaiverRuleApplies : PrivateDisputeProcess → Bool
  | .arbitration => false
  | .negotiation | .mediation | .other _ _ => true

def article7StandstillBarsAction
    (applicableAgreementNotToAct disputeWithinAgreement processOngoing
      actionNecessaryToPreserveRights : Bool) : Bool :=
  applicableAgreementNotToAct && disputeWithinAgreement && processOngoing &&
    !actionNecessaryToPreserveRights

inductive Article7PrescriptionWaiverObject where
  | accruedPrescription
  | benefitOfTimeElapsed
  deriving Repr, DecidableEq

def article7AgreedWaiverPermitted (partiesAgreed : Bool)
    (_object : Article7PrescriptionWaiverObject) : Bool :=
  partiesAgreed

/-- End dates use a common ordinal scale. The six-month limit date is
computed from the start of the suspension under the applicable calendar rules. -/
def article7SuspensionEndDate (partiesSignedAgreement : Bool)
    (processEndDate sixMonthCapDate : Nat) : Option Nat :=
  if partiesSignedAgreement then some (min processEndDate sixMonthCapDate) else none

inductive Article7PrivateResolutionPriorityProof where
  | certifiedMediatorCertificate (confirmsPartiesUsedPrivateProcess : Bool)
  | civilMediationBodyCertificate (bodyMeetsRegulatoryConditions confirmsPartiesUsedPrivateProcess : Bool)
  | proofPartiesAgreedToPreCourtProtocol
  deriving Repr, DecidableEq

structure Article7VictimAssistanceCertificate where
  filedWithCourtOffice : Bool
  confirmsApplicantWentToMinisterRecognizedVictimAssistanceOrganization : Bool
  concernsAssistanceForReportedDomesticOrSexualViolenceByOtherParty : Bool
  deriving Repr

def article7PrivateResolutionApplicationTriedByPreference (nonFamilyMatter : Bool)
    (proofAccompanyingApplication : Option Article7PrivateResolutionPriorityProof) : Bool :=
  nonFamilyMatter &&
    match proofAccompanyingApplication with
    | some (.certifiedMediatorCertificate confirms) => confirms
    | some (.civilMediationBodyCertificate bodyQualifies confirms) => bodyQualifies && confirms
    | some .proofPartiesAgreedToPreCourtProtocol => true
    | none => false

/-- Tests the certificate route. It concerns seeking assistance and the
certificate confirming that step, without requiring a finding of violence. -/
def article7VictimAssistanceApplicationTriedByPreference (nonFamilyMatter : Bool)
    (certificate : Article7VictimAssistanceCertificate) : Bool :=
  nonFamilyMatter && certificate.filedWithCourtOffice &&
    certificate.confirmsApplicantWentToMinisterRecognizedVictimAssistanceOrganization &&
    certificate.concernsAssistanceForReportedDomesticOrSexualViolenceByOtherParty

def article7VictimAssistanceCertificateConfidential (certificateIssuedUnderArticle7 : Bool) : Bool :=
  certificateIssuedUnderArticle7

inductive Article7RegulatedPriorityMatter where
  | conditionsForPrivateProcessCertifyingBody
  | otherVictimPriorityCasesAndApplicableConditions
  deriving Repr, DecidableEq

def article7MinisterDeterminesByRegulation (_matter : Article7RegulatedPriorityMatter) : Bool :=
  true

end QuebecLaw.CivilProcedure
