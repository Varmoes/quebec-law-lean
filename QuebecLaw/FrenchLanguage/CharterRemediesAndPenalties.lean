namespace QuebecLaw.FrenchLanguage

def section204_16_civilCodeActionPreserved (otherwiseAvailableUnderCivilCode : Prop) : Prop :=
  otherwiseAvailableUnderCivilCode

def section204_17_cessationAvailable (victimOfViolationOfRightUnderSections2Through6_2
    violationOfSection5 enterpriseUnderFirstParagraphOf50_2 : Prop) (employeeCountAtViolation : Nat) :
    Prop :=
  victimOfViolationOfRightUnderSections2Through6_2 ∧
    ¬ (violationOfSection5 ∧ enterpriseUnderFirstParagraphOf50_2 ∧ employeeCountAtViolation < 5)

def section204_18_injuredApplicantMaySeekAnnulment
    (contraveningActProvision contravenedSectionInExcludedRange6_2Through13
      contraventionCausesApplicantInjury : Prop) : Prop :=
  contraveningActProvision ∧ ¬ contravenedSectionInExcludedRange6_2Through13 ∧
    contraventionCausesApplicantInjury

def section204_18_absoluteNullityGround
    (civilAdministrationParty contravenesSections21Through21_2 containsForeignElement : Prop) :
    Prop :=
  civilAdministrationParty ∧ contravenesSections21Through21_2 ∧ ¬ containsForeignElement

inductive AdministrativeContractRemedy where
  | resolution | resiliation | suspendPerformance

def section204_19_governmentMayApply (_remedy : AdministrativeContractRemedy)
    (civilAdministrationEnteredContract nonComplianceResultsFromPerformance : Prop) : Prop :=
  civilAdministrationEnteredContract ∧ nonComplianceResultsFromPerformance

def section204_19_courtMustGrant (governmentShowsGroundsToBelieveRemedyMaintainsFrenchStatus
    publicInterestInMaintainingContractConsidered : Prop) : Prop :=
  governmentShowsGroundsToBelieveRemedyMaintainsFrenchStatus ∧ publicInterestInMaintainingContractConsidered

def section204_20_contractObligationReductionAvailable (couldSeekAnnulmentUnderFirstParagraphOf204_18
    partyPrefersMaintainingContract : Prop) : Prop :=
  couldSeekAnnulmentUnderFirstParagraphOf204_18 ∧ partyPrefersMaintainingContract

def section204_20_reductionAmount (recoverableDamages : Nat) : Nat := recoverableDamages

def section204_21_adherentNeedNotProveInjury (section55Contravened adherentInvokesNullity : Prop) :
    Prop :=
  section55Contravened ∧ adherentInvokesNullity

def section204_21_courtGrantsApplication (section55Contravened adherentInvokesNullity
    contractAbsolutelyNull opponentProvesNoInjury : Prop) : Prop :=
  section55Contravened ∧ adherentInvokesNullity ∧ (contractAbsolutelyNull ∨ ¬ opponentProvesNoInjury)

def section204_22_additionalOrderAvailable (courtSeizedUnderSections204_18Through204_21
    courtConsidersOrderAppropriate : Prop) : Prop :=
  courtSeizedUnderSections204_18Through204_21 ∧ courtConsidersOrderAppropriate

def section204_23_authorInvocationBarred (documentProvisionContravenesAct
    contravenedSectionInExcludedRange6_2Through13 invocationByAuthor : Prop) : Prop :=
  documentProvisionContravenesAct ∧ ¬ contravenedSectionInExcludedRange6_2Through13 ∧ invocationByAuthor

def section204_23_invocationAgainstAuthorAllowed (documentProvisionContravenesAct
    contravenedSectionInExcludedRange6_2Through13 : Prop) : Prop :=
  documentProvisionContravenesAct ∧ ¬ contravenedSectionInExcludedRange6_2Through13

inductive RemedySubjectToAcquiredRightsPreservation where
  | annulment204_18 | governmentContractRemedy204_19 | additionalOrder204_22
  | documentInvocation204_23

def section204_24_workerAcquiredRightsPreserved (_remedy : RemedySubjectToAcquiredRightsPreservation)
    (workerOrCoveredAssociationOrGroupHasAcquiredRight : Prop) : Prop :=
  workerOrCoveredAssociationOrGroupHasAcquiredRight

def section204_25_externalClausePresumedUnknown
    (externalClauseDrawnInOtherLanguage contractInSameLanguageAtAdherentsExpressRequest : Prop) :
    Prop :=
  externalClauseDrawnInOtherLanguage ∧ ¬ contractInSameLanguageAtAdherentsExpressRequest

def section204_26_clauseDeemedIncomprehensible
    (clauseDrawnInOtherLanguage contractInSameLanguageAtAdherentsExpressRequest : Prop) : Prop :=
  clauseDrawnInOtherLanguage ∧ ¬ contractInSameLanguageAtAdherentsExpressRequest

def section204_27_testimonyPermittedToEstablishNonCompliance
    (purposeEstablishNonComplianceWithAct : Prop) (_contradictsOrVariesWriting : Prop) : Prop :=
  purposeEstablishNonComplianceWithAct

def section204_28_ministerMaySuspendOrRevoke (enterpriseHoldsPermitOrSimilarAuthorization
    repeatedContraventions officeOpinionObtained : Prop) : Prop :=
  enterpriseHoldsPermitOrSimilarAuthorization ∧ repeatedContraventions ∧ officeOpinionObtained

def section204_28_decisionNotificationDuty
    (decisionIssued holderAndGrantingAuthorityNotified : Prop) : Prop :=
  decisionIssued → holderAndGrantingAuthorityNotified

def section204_29_priorNoticeRequirements
    (writtenAdministrativeJusticeSection5NoticeToHolderBeforeDecision : Prop)
    (daysAllowedForObservations : Nat) : Prop :=
  writtenAdministrativeJusticeSection5NoticeToHolderBeforeDecision ∧ 15 ≤ daysAllowedForObservations

def section204_30_holderMayContest (authorizationHolder decisionUnderSection204_28 : Prop)
    (daysAfterNotification : Nat) : Prop :=
  authorizationHolder ∧ decisionUnderSection204_28 ∧ daysAfterNotification ≤ 30

inductive AuthorizationReviewDisposition where
  | confirm | quash | other

def section204_30_administrativeTribunalMayOrder : AuthorizationReviewDisposition → Prop
  | .confirm | .quash => True
  | .other => False

def section204_31_ministerOwnSubsidyWithholdingGround
    (municipalBodyNonCompliant failureNotRemedied subsidyGrantedByFrenchLanguageMinister : Prop) :
    Prop :=
  municipalBodyNonCompliant ∧ failureNotRemedied ∧ subsidyGrantedByFrenchLanguageMinister

def section204_31_otherGrantorWithholdingRequestGround
    (municipalBodyNonCompliant otherMinisterOrSfilqGrantedSubsidy grantorConsulted : Prop) : Prop :=
  municipalBodyNonCompliant ∧ otherMinisterOrSfilqGrantedSubsidy ∧ grantorConsulted

def section204_32_coveredFailure
    (contravenesActOrImplementingRegulation committedInExerciseOfFunctions
      contravenesExcludedSections78_1Through78_3Or176 : Prop) : Prop :=
  contravenesActOrImplementingRegulation ∧ committedInExerciseOfFunctions ∧
    ¬ contravenesExcludedSections78_1Through78_3Or176

def section204_32_deemedDisciplinaryBreach (coveredFailure coveredPublicServantOrOfficeHolder : Prop) :
    Prop :=
  coveredFailure ∧ coveredPublicServantOrOfficeHolder

def section204_32_civilAdministrationDisciplinaryMeasuresDuty
    (isCivilAdministrationAgency adoptsPreventionAndSanctionsForOtherStaff : Prop) : Prop :=
  isCivilAdministrationAgency → adoptsPreventionAndSanctionsForOtherStaff

inductive FrenchLanguageOffenderCategory where
  | naturalPerson | other

structure StatutoryFineRange where
  minimum : Nat
  maximum : Nat
  deriving DecidableEq, Repr

def section205_offence (contravenes78_1Through78_3Or176
    contravenesMinisterOrderUnder128_3OrOfficeOrderUnder177 : Prop) : Prop :=
  contravenes78_1Through78_3Or176 ∨ contravenesMinisterOrderUnder128_3OrOfficeOrderUnder177

def section205_fineInDollars : FrenchLanguageOffenderCategory → StatutoryFineRange
  | .naturalPerson => ⟨700, 7000⟩
  | .other => ⟨3000, 30000⟩

def section205_penalProceedingBarred (failureSubjectToDisciplinaryMeasuresUnder204_32 : Prop) :
    Prop :=
  failureSubjectToDisciplinaryMeasuresUnder204_32

def section206_offence (knowinglyDisclosesFalseOrMisleadingInformationUnder165_22
    contravenes165_24 : Prop) : Prop :=
  knowinglyDisclosesFalseOrMisleadingInformationUnder165_22 ∨ contravenes165_24

def section206_fineInDollars : FrenchLanguageOffenderCategory → StatutoryFineRange
  | .naturalPerson => ⟨2000, 20000⟩
  | .other => ⟨10000, 250000⟩

inductive FrenchLanguageOffenceTier where
  | first | second | subsequent
  deriving DecidableEq

def section207_multiplier : FrenchLanguageOffenceTier → Nat
  | .first => 1
  | .second => 2
  | .subsequent => 3

def section207_adjustedFineRange (range : StatutoryFineRange) (tier : FrenchLanguageOffenceTier) :
    StatutoryFineRange :=
  ⟨range.minimum * section207_multiplier tier, range.maximum * section207_multiplier tier⟩

def section207_priorFindingInLookbackPeriod (priorMinimumPrescribedBySection206
    findingWithinTwoYears findingWithinFiveYears : Prop) : Prop :=
  findingWithinTwoYears ∨ (priorMinimumPrescribedBySection206 ∧ findingWithinFiveYears)

def section207_crossProvisionEnhancementGround (priorFindingAndCurrentOffenceUnderAct
    qualifyingLookbackPeriod prosecutorRequests : Prop) (priorBaseMinimum currentBaseMinimum : Nat) :
    Prop :=
  priorFindingAndCurrentOffenceUnderAct ∧ qualifyingLookbackPeriod ∧ prosecutorRequests ∧
    currentBaseMinimum ≤ priorBaseMinimum

def section207_tierAfterQualifyingPriorOffence (priorWasPenalizedAsRepeat : Bool) :
    FrenchLanguageOffenceTier :=
  if priorWasPenalizedAsRepeat then .subsequent else .second

end QuebecLaw.FrenchLanguage
