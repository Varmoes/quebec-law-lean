import Std

namespace QuebecLaw.Securities.RecognitionAndDecisionProcedure

/-- Section 308.0.3. -/
def mayBaseLocalDecisionOnExternalDecision
    (authorizedLocalActor withinLocalAuthority sameMatterAndSubject sameOrSubstantiallySimilar
      qualifyingExternalDecision regulatoryConditionsMet : Prop) : Prop :=
  authorizedLocalActor ∧ withinLocalAuthority ∧ sameMatterAndSubject ∧ sameOrSubstantiallySimilar ∧
    qualifyingExternalDecision ∧ regulatoryConditionsMet

def mayDispenseWithRepeatHearing (eligibleLocalDecision exceptionPrescribed : Prop) : Prop :=
  eligibleLocalDecision ∧ ¬ exceptionPrescribed

/-- Section 308.1.1. -/
def recognitionRegulationApplies (areaListed subjectToExternalAuthority
    equivalentQuebecAuthorityRecognizedThereForSubjects : Prop) : Prop :=
  areaListed ∧ subjectToExternalAuthority ∧ equivalentQuebecAuthorityRecognizedThereForSubjects

/-- Section 308.2. Specify the effect within the areas listed by agreement or regulation. -/
inductive ReciprocalEffect where
  | recognizesActOrDecision | presumesOrDeemsExerciseOrDecision | exemptsFulfilledObligation

def reciprocalProvisionMayApply (_effect : ReciprocalEffect) (areaListed : Prop) : Prop :=
  areaListed

/-- Section 308.2.1. -/
inductive RegulatoryPresumption where
  | prospectusReceipt | reportingIssuerStatusRevoked | activityAuthorized
  | personRecognizedOrDesignated | samePurposeExemption | transactionActivityProhibited

def mayEstablishRegulatoryPresumption (presumption : RegulatoryPresumption)
    (byRegulation decisionOrOrderWithinRegulatoryLimits samePurposeExternalExemption : Prop) :
    Prop :=
  (byRegulation ∨ decisionOrOrderWithinRegulatoryLimits) ∧
    match presumption with
    | .samePurposeExemption => samePurposeExternalExemption
    | _ => True

/-- Section 308.2.1.1. -/
def isCanadianSecuritiesAuthority (securitiesCommission legallyEmpowered prescribed
    fallsWithinEnumeratedExclusion : Prop) : Prop :=
  (securitiesCommission ∨ legallyEmpowered ∨ prescribed) ∧ ¬ fallsWithinEnumeratedExclusion

/-- Section 308.2.1.3. -/
def qualifyingBasisForAbsolutePresumption (findingOrAdmissionOfContravention
    findingOrAdmissionOfPublicInterestMisconduct restsSolelyOnDeemedDecisionOrAgreement :
    Prop) : Prop :=
  (findingOrAdmissionOfContravention ∨ findingOrAdmissionOfPublicInterestMisconduct) ∧
    ¬ restsSolelyOnDeemedDecisionOrAgreement

/-- Section 308.2.1.2. The Québec decision or agreement has the same effect
and is attributed to the Authority or Tribunal within its jurisdiction. -/
inductive RegulatorInstrument where
  | decision | agreement
  deriving DecidableEq

def absoluteQuebecPresumption (source : RegulatorInstrument)
    (coveredCanadianAuthority imposesSanctionsConditionsRestrictionsOrObligations
      statutoryBasisMet : Bool) : Option RegulatorInstrument :=
  if coveredCanadianAuthority && imposesSanctionsConditionsRestrictionsOrObligations &&
    statutoryBasisMet then some source else none

/-- Section 308.2.1.4. -/
inductive SourceInstrumentChange where
  | amendment | cessation
  deriving DecidableEq

def deemedInstrumentChange (absolutePresumptionPreviouslyApplied : Bool)
    (change : SourceInstrumentChange) : Option SourceInstrumentChange :=
  if absolutePresumptionPreviouslyApplied then some change else none

/-- Section 308.2.1.5. -/
def mayClarifyAbsolutePresumption (originalPresumptionApplies withinClarifyingBodyJurisdiction
    affectedPersonApplied authorityAppliedToTribunal : Prop) : Prop :=
  originalPresumptionApplies ∧ withinClarifyingBodyJurisdiction ∧
    (affectedPersonApplied ∨ authorityAppliedToTribunal)

/-- Section 308.2.1.6. -/
def paymentProhibited (requiredBecauseSubdivisionApplies : Prop) : Prop :=
  requiredBecauseSubdivisionApplies

/-- Section 308.2.2. -/
inductive TribunalAuthorityOrderSource where
  | section307 | section307_1 | section307_3 | section308 | section308_0_1
  | section308_0_2 | section308_1_1

def governmentExerciseByOrderComplies (_source : TribunalAuthorityOrderSource)
    (respectsOrderScopeAndConditions : Prop) : Prop :=
  respectsOrderScopeAndConditions

/-- Section 309. -/
def authorityMayTakeOverAndDecide (pendingBeforePersonExercisingDelegatedPower : Prop) : Prop :=
  pendingBeforePersonExercisingDelegatedPower

/-- Section 310. -/
def authorityOwnInitiativeReviewPermitted (delegatedDecision recognizedPersonDecision
    section322Permits : Prop) : Prop :=
  (delegatedDecision ∨ recognizedPersonDecision) ∧ section322Permits

def ownInitiativeReviewParticipationComplies (offeredOpportunityWithinSection318Time : Prop) :
    Prop := offeredOpportunityWithinSection318Time

/-- Section 311. -/
def currentDelegateMayReferMatterToAuthority (examinesMatterUnderDelegation : Prop) : Prop :=
  examinesMatterUnderDelegation

/-- Section 312. -/
def authorityMayParticipateInJointDecision (withinAuthorityPowers otherAuthoritySupervisesTrading :
    Prop) : Prop :=
  withinAuthorityPowers ∧ otherAuthoritySupervisesTrading

/-- Section 313. -/
def authorityProcedureComplies (followsE61Section35Rules determinesSupplementaryProcedure :
    Prop) : Prop :=
  followsE61Section35Rules ∧ determinesSupplementaryProcedure

/-- Section 314.1. -/
def maySuspendDecisionPendingResearchCostUndertaking (exceptionalCase
    considersResearchNecessary noUndertakingYet : Prop) : Prop :=
  exceptionalCase ∧ considersResearchNecessary ∧ noUndertakingYet

def authorityMayBearInvestorRepresentationCosts (publicInterestCallsForPayment : Prop) : Prop :=
  publicInterestCallsForPayment

/-- Section 316. -/
def authorityDiscretionComplies (inAccordanceWithPublicInterest : Prop) : Prop :=
  inAccordanceWithPublicInterest

/-- Section 318. -/
def adverseDecisionPriorNoticeComplies (daysOfPriorNotice : Nat)
    (groundsStated explainedOpportunityToRespondOrSupplement : Prop) : Prop :=
  15 ≤ daysOfPriorNotice ∧ groundsStated ∧ explainedOpportunityToRespondOrSupplement

def temporaryDecisionWithoutPriorNoticePermitted (validityDays : Nat)
    (decisionMakerFindsUrgency decisionMakerFindsDelayPotentiallyDetrimental reasonsGiven :
      Prop) : Prop :=
  validityDays ≤ 15 ∧ (decisionMakerFindsUrgency ∨ decisionMakerFindsDelayPotentiallyDetrimental) ∧
    reasonsGiven

def temporaryDecisionObservationTimely (daysFromReceipt : Nat) : Prop := daysFromReceipt ≤ 6

/-- Section 318.1. -/
def mayConsiderExternalFactualAnalysis (consultationEstablishedByRegulationOrSection33Agreement
    preparedByStaffOfOrganizationPursuingSimilarObjects : Prop) : Prop :=
  consultationEstablishedByRegulationOrSection33Agreement ∧
    preparedByStaffOfOrganizationPursuingSimilarObjects

/-- Section 318.2, operative paragraphs only. -/
inductive AlternativeDecisionAuthority where
  | section265Paragraph3 | section271 | section272_1Paragraph2 | section272_2

inductive AlternativeDecisionGround where
  | qualifyingConviction | securitiesContraventionFoundByCourt
  | canadianAuthorityMeasureWithoutSection308FindingOrAdmission | foreignAuthorityMeasure
  | recognizedCanadianSROMeasure | canadianExchangeMeasure

def alternativeDecisionWithoutObservationsPermitted (authority : AlternativeDecisionAuthority)
    (_ground : AlternativeDecisionGround) (equivalentQuebecDisclosureFailure : Prop) : Prop :=
  match authority with
  | .section265Paragraph3 => equivalentQuebecDisclosureFailure
  | _ => True

/-- Section 319. -/
def adverseDecisionRequiresReasons (adverselyAffectsRights : Prop) : Prop := adverselyAffectsRights

/-- Section 320. -/
inductive DecisionMaker where
  | authorityOrOrdinaryDelegate | selfRegulatoryOrganizationOrItsSubdelegate

inductive DecisionSender where
  | authority | selfRegulatoryOrganization
  deriving DecidableEq

def requiredDecisionSender : DecisionMaker → DecisionSender
  | .authorityOrOrdinaryDelegate => .authority
  | .selfRegulatoryOrganizationOrItsSubdelegate => .selfRegulatoryOrganization

/-- Section 320.1. -/
def decisionMayBeHomologated (authorityRequested reviewPeriodExpired
    courtHasApplicableJurisdiction : Prop) : Prop :=
  authorityRequested ∧ reviewPeriodExpired ∧ courtHasApplicableJurisdiction

end QuebecLaw.Securities.RecognitionAndDecisionProcedure
