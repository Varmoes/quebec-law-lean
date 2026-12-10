namespace QuebecLaw.CreditAssessment.AdministrativePenaltyReviewAndRecovery

/-- Section 73. Regulatory penalty authority under statutory caps. -/
def regulatoryPenaltyWithinAuthority (regulationUnderAct specifiesFailureAndPenalty amountWithinSection72Maximum : Prop) : Prop :=
  regulationUnderAct ∧ specifiesFailureAndPenalty ∧ amountWithinSection72Maximum

/-- Section 74. Separate failure for each continuing day. -/
def dailyContinuingFailureCount (penalizableFailure : Bool) (daysContinuing : Nat) : Nat :=
  if penalizableFailure then daysContinuing else 0

/-- Section 75. Optional noncompliance notice and required warning. -/
def noncomplianceNoticeComplies (coveredFailure noticeSent toResponsibleParty requestsImmediateRemedy mentionsPotentialPenalty : Prop) : Prop :=
  noticeSent → coveredFailure ∧ toResponsibleParty ∧ requestsImmediateRemedy ∧ mentionsPotentialPenalty

/-- Section 76. Prescription from date of failure. -/
def penaltyImpositionPrescribed (twoYearsElapsedSinceFailure : Prop) : Prop :=
  twoYearsElapsedSinceFailure

/-- Section 77. Bar after prior service of matching offence statement. -/
def administrativePenaltyBarredByPriorOffenceNotice (penaltyForFailureUnderAct offenceStatementAlreadyServedOnSameParty sameProvision sameDay sameFacts : Prop) : Prop :=
  penaltyForFailureUnderAct ∧ offenceStatementAlreadyServedOnSameParty ∧ sameProvision ∧ sameDay ∧ sameFacts

/-- Section 78. Imposition by notice and required contents. -/
def penaltyNoticeComplies (notifiedToResponsibleParty statesAmountReasonsAndInterestStart reviewRightsAndDeadline tribunalRightsAndDeadline recoveryProcedureInformation informedOfPossiblePenalProceedings : Prop) : Prop :=
  notifiedToResponsibleParty ∧ statesAmountReasonsAndInterestStart ∧ reviewRightsAndDeadline ∧ tribunalRightsAndDeadline ∧ recoveryProcedureInformation ∧ informedOfPossiblePenalProceedings

/-- Section 79. Written review request deadline. -/
def reviewRequestTimely (writtenApplicationToAuthority : Prop) (daysFromNotice : Nat) : Prop :=
  writtenApplicationToAuthority ∧ daysFromNotice ≤ 30

/-- Section 80. Prompt review and opportunity to participate. -/
def reviewProcedureComplies (prompt reviewApplicantOfferedObservations applicantOfferedOpportunityToProduceDocuments decisionOnRecord reviewerDeemedOtherMannerNecessary : Prop) : Prop :=
  prompt ∧ reviewApplicantOfferedObservations ∧ applicantOfferedOpportunityToProduceDocuments ∧ (decisionOnRecord ∨ reviewerDeemedOtherMannerNecessary)

/-- Section 81. Written review decision and interest pause. -/
def reviewDecisionNoticeComplies (writtenClearConcise reasons notifiedToApplicant tribunalChallengeRightAndDeadlineStated : Prop) : Prop :=
  writtenClearConcise ∧ reasons ∧ notifiedToApplicant ∧ tribunalChallengeRightAndDeadlineStated

/-- Section 82. Review contestation and restricted tribunal disposition. -/
def tribunalChallengeTimely (reviewConfirmsPenalty broughtByResponsibleParty beforeFinancialMarketsAdministrativeTribunal : Prop) (daysAfterReviewNotification : Nat) : Prop :=
  reviewConfirmsPenalty ∧ broughtByResponsibleParty ∧ beforeFinancialMarketsAdministrativeTribunal ∧ daysAfterReviewNotification ≤ 60

/-- Section 83. Solidary director and officer liability. -/
def officerSolidaryLiabilityApplies (responsiblePartyDefaulted directorOrOfficer establishesDueCareAndDiligence : Prop) : Prop :=
  responsiblePartyDefaulted ∧ directorOrOfficer ∧ ¬ establishesDueCareAndDiligence

/-- Section 84. Legal hypothec on debtor’s property. -/
def penaltyHypothecApplies (liableDebtor coveredPropertyBelongsToDebtor : Prop) : Prop :=
  liableDebtor ∧ coveredPropertyBelongsToDebtor

/-- Section 85. Payment agreement and no admission for other penalties. -/
def paymentAgreementAvailable (penaltyOwing debtorAndAuthorityAgree : Prop) : Prop :=
  penaltyOwing ∧ debtorAndAuthorityAgree

/-- Section 86. Recovery certificate thresholds and accelerated issuance. -/
def recoveryCertificateMayIssue (notPaidInFull paymentAgreementBreached reviewOrContestationPeriodExpired thirtyDaysAfterQualifyingFinalTribunalDecision authorityBelievesEvasion : Prop) : Prop :=
  (notPaidInFull ∨ paymentAgreementBreached) ∧ (reviewOrContestationPeriodExpired ∨ thirtyDaysAfterQualifyingFinalTribunalDecision ∨ authorityBelievesEvasion)

/-- Section 87. Refund withholding and interruption of prescription. -/
def refundWithholdingAvailable (recoveryCertificateIssued refundOwedByMinisterOfRevenue compliesWithTaxAdministrationSection31 : Prop) : Prop :=
  recoveryCertificateIssued ∧ refundOwedByMinisterOfRevenue ∧ compliesWithTaxAdministrationSection31

/-- Section 88. Enforcement as final court judgment. -/
def decisionEnforceableAsJudgment (recoveryCertificateFiledInCompetentCourt finalDecisionCopyFiled statesDebtAmount : Prop) : Prop :=
  recoveryCertificateFiledInCompetentCourt ∧ finalDecisionCopyFiled ∧ statesDebtAmount

/-- Section 89. Regulatory recovery charge. -/
def recoveryChargePayable (debtor prescribedCasesAndConditionsMet amountPrescribedByMinisterRegulation : Prop) : Prop :=
  debtor ∧ prescribedCasesAndConditionsMet ∧ amountPrescribedByMinisterRegulation

/-- Section 90. Penalty register and public disclosure at finality. -/
def penaltyRegisterInformationPublic (registerInformation penaltyDecisionFinal : Prop) : Prop :=
  registerInformation ∧ penaltyDecisionFinal


/-- Section 78. Interest ordinarily begins on the thirty-first day after notification. -/
def ordinaryPenaltyInterestStarted (ordinaryRuleApplies : Prop)
    (daysFromNotice : Nat) : Prop :=
  ordinaryRuleApplies ∧ 31 ≤ daysFromNotice

/-- Section 79. Reviewer must sit outside the administrative authority imposing penalties. -/
def reviewerDesignationComplies (designatedByAuthority sharesAdministrativeAuthority : Prop) :
    Prop :=
  designatedByAuthority ∧ ¬ sharesAdministrativeAuthority

/-- Section 81. Supply the elapsed interval measured from the applicable statutory trigger. -/
def reviewInterestAccrualPaused
    (decisionStillPending applicableReviewDecisionTimeElapsed : Prop) : Prop :=
  decisionStillPending ∧ applicableReviewDecisionTimeElapsed

/-- Section 82. The Tribunal may confirm or quash the contested review decision. -/
inductive TribunalDisposition where
  | confirm
  | quash
  deriving DecidableEq

end QuebecLaw.CreditAssessment.AdministrativePenaltyReviewAndRecovery
