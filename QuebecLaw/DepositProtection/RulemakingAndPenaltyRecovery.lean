import Std

namespace QuebecLaw.DepositProtection.RulemakingAndPenaltyRecovery

inductive ApprovalBody where
  | minister | government
  deriving DecidableEq

/-- Section 45. The Government exception is for regulations under s. 43(l.1). -/
def regulationApprovalBody (underSection43_l1 : Bool) : ApprovalBody :=
  if underSection43_l1 then .government else .minister

def ministerialDraftWaitingPeriodSatisfied (daysSinceDraftPublication : Nat) : Prop :=
  30 ≤ daysSinceDraftPublication

/-- Dates are chronologically comparable Gregorian YYYYMMDD encodings. -/
def regulationCommencement (gazettePublication : Nat) (specifiedLaterDate : Option Nat) : Nat :=
  max gazettePublication (specifiedLaterDate.getD gazettePublication)

def substituteRulemakingAuthorized (authorityMissedPrescribedTime : Prop) : Prop :=
  authorityMissedPrescribedTime

/-- Section 45.2. -/
def falseDepositGuaranteeRepresentationProhibited (depositsReceived
    falselyPurportsGuaranteedUnderAct : Prop) : Prop :=
  depositsReceived ∧ falselyPurportsGuaranteedUnderAct

/-- Section 45.3. -/
def eligibleExternalDepositInstitutionName (constitutedOutsideQuebec
    authorizedThere exercisesQuebecRightsAndObligationsWithoutDepositActivity : Prop) : Prop :=
  constitutedOutsideQuebec ∧ authorizedThere ∧ exercisesQuebecRightsAndObligationsWithoutDepositActivity

def mayUseDepositInstitutionName (authorizedDepositInstitution bankWithinBankAct
    eligibleExternalEntity : Prop) : Prop :=
  authorizedDepositInstitution ∨ bankWithinBankAct ∨ eligibleExternalEntity

def mayUseSavingsCompanyName (titleIIICorporationOnlyApplyingForOrHoldingDepositAuthorization
    authorizedInstitutionOfSection24Paragraph6Type eligibleExternalEntity : Prop) : Prop :=
  titleIIICorporationOnlyApplyingForOrHoldingDepositAuthorization ∨
    authorizedInstitutionOfSection24Paragraph6Type ∨ eligibleExternalEntity

/-- Sections 45.4, 45.7, 45.27 and 46.1 distinguish natural persons. -/
inductive SubjectKind where
  | naturalPerson | other

def informationPenaltyAmount : SubjectKind → Nat
  | .naturalPerson => 250
  | .other => 1000

/-- Section 45.4. Supply incomplete or late compliance as part of the applicable
report, return, notice or document ground. -/
def informationPenaltyGroundEstablished (authorizedInstitution coveredReportingOrNoticeFailure
    authorizedInstitutionControlHolderGroupMemberOrAuditor coveredAuthorityInformationRequestFailure :
      Prop) : Prop :=
  (authorizedInstitution ∧ coveredReportingOrNoticeFailure) ∨
    (authorizedInstitutionControlHolderGroupMemberOrAuditor ∧ coveredAuthorityInformationRequestFailure)

/-- Section 45.5. -/
inductive GovernancePenaltyGround where
  | coveredUndertakingBreach | missingPolicyOrEthicsRules | missingComplaintsRegister
  | noBoardReportOnCommercialAndManagementPractices | deficientCommitteesWithoutAuthorization

def governancePenalty (authorizedInstitution : Bool) (_ground : GovernancePenaltyGround) :
    Option Nat :=
  if authorizedInstitution then some 2500 else none

/-- Section 45.6. -/
inductive PrudentialPenaltyGround where
  | unauthorizedExcessHolding | insufficientIndependentBoardMajority
  | auditorMissingOrUnqualified | defectiveOperationNotice

def prudentialPenalty (authorizedInstitution : Bool) (_ground : PrudentialPenaltyGround) : Option Nat :=
  if authorizedInstitution then some 5000 else none

/-- Section 45.7. -/
def authorityOrderPenaltyAmount (failedToComply : Bool) (kind : SubjectKind) : Option Nat :=
  if failedToComply then
    match kind with
    | .naturalPerson => some 2000
    | .other => some 10000
  else none

/-- Section 45.8. Supply the number of accrued days of continued breach. -/
def separateFailuresForContinuingNonCompliance (qualifiesForPenalty : Bool)
    (daysOfFailure : Nat) : Nat :=
  if qualifiesForPenalty then daysOfFailure else 0

/-- Section 45.9. Amounts are in whole dollars. -/
def regulatoryPenaltyWithinCap (kind : SubjectKind) (amount : Nat) : Prop :=
  match authorityOrderPenaltyAmount true kind with
  | some cap => amount ≤ cap
  | none => False

/-- Section 45.10. -/
def nonComplianceNoticeComplies (divisionIFailure urgesImmediateRemedy mentionsPotentialPenalty :
    Prop) : Prop :=
  divisionIFailure ∧ urgesImmediateRemedy ∧ mentionsPotentialPenalty

/-- Section 45.11. -/
def penaltyPrescriptionPeriodYears : Nat := 2

/-- Section 45.12. -/
def penaltyBarredByPriorStatementOfOffence (alreadyServedOnResponsibleParty
    sameProvision sameDay sameFacts : Prop) : Prop :=
  alreadyServedOnResponsibleParty ∧ sameProvision ∧ sameDay ∧ sameFacts

/-- Section 45.13, ordinary start day after notification of the claim. -/
def defaultInterestStartDayAfterNotice : Nat := 31

def noticeOfClaimCoreContentsComply (statesAmount statesReasons statesInterestStart
    statesReviewRightsAndLimit statesTribunalRightsAndLimit includesRecoveryProcedure : Prop) :
    Prop :=
  statesAmount ∧ statesReasons ∧ statesInterestStart ∧ statesReviewRightsAndLimit ∧
    statesTribunalRightsAndLimit ∧ includesRecoveryProcedure

/-- Section 45.14. -/
def reviewApplicationTimely (daysAfterNoticeOfClaim : Nat) (responsibleParty appliedInWriting :
    Prop) : Prop :=
  daysAfterNoticeOfClaim ≤ 30 ∧ responsibleParty ∧ appliedInWriting

def designatedReviewerIndependent (authorityDesignated differentAdministrativeAuthority : Prop) :
    Prop :=
  authorityDesignated ∧ differentAdministrativeAuthority

/-- Section 45.15. -/
def reviewProcessComplies (dealtWithPromptly opportunityForObservationsAndDocuments decidedOnRecord
    reviewerDeemedOtherProcedureNecessary : Prop) : Prop :=
  dealtWithPromptly ∧ opportunityForObservationsAndDocuments ∧
    (decidedOnRecord ∨ reviewerDeemedOtherProcedureNecessary)

/-- Section 45.16. The elapsed interval uses the statutory starting event
applicable to the particular review. -/
def reviewDelaySuspendsInterest (daysAfterApplicableStartingEvent : Nat)
    (decisionStillPending : Prop) : Prop :=
  30 < daysAfterApplicableStartingEvent ∧ decisionStillPending

def reviewDecisionComplies (clearConciseWrittenReasons notifiedApplicant
    statesTribunalRightAndDeadline : Prop) : Prop :=
  clearConciseWrittenReasons ∧ notifiedApplicant ∧ statesTribunalRightAndDeadline

/-- Section 45.17. -/
def tribunalContestationTimely (daysAfterReviewDecisionNotice : Nat)
    (reviewConfirmedPenalty responsiblePartyContests : Prop) : Prop :=
  daysAfterReviewDecisionNotice ≤ 60 ∧ reviewConfirmedPenalty ∧ responsiblePartyContests

inductive TribunalDisposition where
  | confirm | quash

/-- Section 45.18. -/
def directorOrOfficerSolidarilyLiable (paymentDefault directorOrOfficer provedDueCareAndDiligence :
    Prop) : Prop :=
  paymentDefault ∧ directorOrOfficer ∧ ¬ provedDueCareAndDiligence

/-- Section 45.19. -/
def penaltySecuredByLegalHypothec (responsiblePartyMustPay solidarilyLiableDirectorOrOfficer
    movableOrImmovablePropertyOfThatDebtor : Prop) : Prop :=
  (responsiblePartyMustPay ∨ solidarilyLiableDirectorOrOfficer) ∧ movableOrImmovablePropertyOfThatDebtor

/-- Section 45.20. Payment or agreement does not establish an acknowledgement
for another administrative penalty under the Act. -/
def agreementOrPaymentConstitutesAcknowledgementForAnotherAdministrativePenalty : Bool := false

/-- Section 45.21. Supply the applicable procedural branch rather than an
unrelated expired deadline. -/
inductive RecoveryRoute where
  | reviewDeadline | tribunalContestationDeadline | finalTribunalConfirmation

def recoveryCertificateMayIssue (route : RecoveryRoute)
    (unpaidInFullOrBrokenAgreement ordinaryRouteDeadlineExpired
      authorityBelievesDebtorEvadingPayment : Prop) (daysSinceFinalConfirmation : Nat) :
    Prop :=
  unpaidInFullOrBrokenAgreement ∧
    (authorityBelievesDebtorEvadingPayment ∨
      match route with
      | .reviewDeadline | .tribunalContestationDeadline => ordinaryRouteDeadlineExpired
      | .finalTribunalConfirmation => 30 ≤ daysSinceFinalConfirmation)

/-- Section 45.22. -/
def refundMayBeWithheld (recoveryCertificateIssued refundOwedByRevenueMinister
    conformsToTaxAdministrationActSection31 : Prop) : Prop :=
  recoveryCertificateIssued ∧ refundOwedByRevenueMinister ∧
    conformsToTaxAdministrationActSection31

/-- Section 45.23. -/
def debtDecisionEnforceableAsFinalJudgment (certificateFiledInCompetentCourt
    copyOfFinalDecisionStatingDebtFiled : Prop) : Prop :=
  certificateFiledInCompetentCourt ∧ copyOfFinalDecisionStatingDebtFiled

/-- Section 45.24. -/
def paymentOfRecoveryChargeRequired (authorizedCase conditionsOfMinisterialRegulationMet : Prop) :
    Prop :=
  authorizedCase ∧ conditionsOfMinisterialRegulationMet

/-- Section 45.25. -/
def penaltyRegisterInformationPublic (decisionImposingPenaltyFinal : Prop) : Prop :=
  decisionImposingPenaltyFinal

/-- Section 45.26. -/
def tribunalAdministrativePenaltyPermitted (amount : Nat)
    (factsEstablishViolationOrAidingByActOrOmission : Prop) : Prop :=
  amount ≤ 2000000 ∧ factsEstablishViolationOrAidingByActOrOmission

/-- Section 45.27. -/
def generalOffenceEstablished (specialProvisionGoverns requiredInformationProductionFailureOrRefusal
    contraventionOfAct : Prop) : Prop :=
  ¬ specialProvisionGoverns ∧ (requiredInformationProductionFailureOrRefusal ∨ contraventionOfAct)

def generalOffenceFineRange : SubjectKind → Nat × Nat
  | .naturalPerson => (2000, 150000)
  | .other => (3000, 200000)

/-- Section 46. -/
def secretaryOffenceEstablished (secretaryOfAuthorizedInstitution
    declarationWithheldContraryToSection28_67 declarationDestroyedOrFalsified : Prop) : Prop :=
  secretaryOfAuthorizedInstitution ∧
    (declarationWithheldContraryToSection28_67 ∨ declarationDestroyedOrFalsified)

def secretaryOffenceFineRange : Nat × Nat := (2500, 150000)

/-- Section 46.1. -/
def specificOffenceEstablished (failedToComplyWithSection28_15Request
    auditorDismissedContraryToSection28_65 requiredNoticeOmitted : Prop) : Prop :=
  failedToComplyWithSection28_15Request ∨ auditorDismissedContraryToSection28_65 ∨ requiredNoticeOmitted

def specificOffenceFineRange : SubjectKind → Nat × Nat
  | .naturalPerson => (3000, 150000)
  | .other => (7500, 200000)

end QuebecLaw.DepositProtection.RulemakingAndPenaltyRecovery
