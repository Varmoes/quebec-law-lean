namespace QuebecLaw.Engineers.AccountArbitration

/-- I-9, r. 11, s. 1.02. -/
def conciliatorRoleClassified (verifiedEditionApplicability : Prop) (orderSecretary designatedBySecretary : Prop) : Prop :=
  verifiedEditionApplicability ∧ (orderSecretary ∨ designatedBySecretary)

/-- I-9, r. 11, s. 2.01. -/
def regulationCopyForwardingRequired (verifiedEditionApplicability : Prop) (personRequestedCopy : Prop) : Prop :=
  verifiedEditionApplicability ∧ (personRequestedCopy)

/-- I-9, r. 11, s. 2.02. -/
def accountConciliationApplicationTimely
    (verifiedEditionApplicability : Prop) (writtenApplicationToConciliator memberAccountAmountDispute : Prop) (daysSinceStatutoryTrigger : Nat) : Prop :=
  verifiedEditionApplicability ∧ (writtenApplicationToConciliator ∧ memberAccountAmountDispute ∧ daysSinceStatutoryTrigger ≤ 60)

/-- I-9, r. 11, s. 2.03. -/
def ordinaryAccountRecoveryWaitingPeriodSatisfied
    (verifiedEditionApplicability : Prop) (professionalServicesAccount : Prop) (daysSinceClientReceivedAccount : Nat) : Prop :=
  verifiedEditionApplicability ∧ (professionalServicesAccount ∧ 60 ≤ daysSinceClientReceivedAccount)

/-- I-9, r. 11, s. 2.04. -/
def pendingConciliationAccountRecoveryProhibited
    (verifiedEditionApplicability : Prop) (conciliatorReceivedApplication disputeStillAmenableToConciliationOrArbitration ordinaryAccountRecoveryProceeding : Prop) : Prop :=
  verifiedEditionApplicability ∧ (conciliatorReceivedApplication ∧
    disputeStillAmenableToConciliationOrArbitration ∧ ordinaryAccountRecoveryProceeding)

/-- I-9, r. 11, s. 2.05. -/
def conciliatedAgreementFormCompliant
    (verifiedEditionApplicability : Prop) (agreementWritten clientAndMemberSigned filedWithConciliator : Prop) : Prop :=
  verifiedEditionApplicability ∧ (agreementWritten ∧ clientAndMemberSigned ∧ filedWithConciliator)

/-- I-9, r. 11, s. 2.06. -/
def conciliationInformationDemandAvailable
    (verifiedEditionApplicability : Prop) (memberOrClient accountDocumentOrEssentialInformation : Prop) : Prop :=
  verifiedEditionApplicability ∧ (memberOrClient ∧ accountDocumentOrEssentialInformation)

/-- I-9, r. 11, s. 2.07. -/
def failedConciliationReportDispatchCompliant
    (verifiedEditionApplicability : Prop) (noAgreement registeredReportToParties formAndInstructionsToClient sentAsSoonAsPossible : Prop) : Prop :=
  verifiedEditionApplicability ∧ (noAgreement ∧ registeredReportToParties ∧ formAndInstructionsToClient ∧ sentAsSoonAsPossible)

/-- I-9, r. 11, s. 2.09. -/
def conciliationRecordRetentionCompliant
    (verifiedEditionApplicability : Prop) (recordFiledWithConciliator applicationAndReportIncluded : Prop) (retentionYears : Nat) : Prop :=
  verifiedEditionApplicability ∧ (recordFiledWithConciliator ∧
    applicationAndReportIncluded ∧ 1 ≤ retentionYears ∧ retentionYears ≤ 5)

/-- I-9, r. 11, s. 3.01.01. -/
def clientArbitrationApplicationTimely
    (verifiedEditionApplicability : Prop) (clientApplicant scheduleOneFormSent reportAndSchedulesCopiedToConciliator : Prop) (daysSinceReportReceipt : Nat) : Prop :=
  verifiedEditionApplicability ∧ (clientApplicant ∧
    scheduleOneFormSent ∧ reportAndSchedulesCopiedToConciliator ∧ daysSinceReportReceipt ≤ 15)

/-- I-9, r. 11, s. 3.01.02. -/
def arbitrationApplicationNotificationSatisfied
    (verifiedEditionApplicability : Prop) (receivedArbitrationApplication notifiedMember unableToNotifyPersonally notifiedFirmOrEmployer : Prop) : Prop :=
  verifiedEditionApplicability ∧ (receivedArbitrationApplication → (notifiedMember ∨ (unableToNotifyPersonally ∧
    notifiedFirmOrEmployer)))

/-- I-9, r. 11, s. 3.01.03. -/
def postApplicationSettlementFormCompliant
    (verifiedEditionApplicability : Prop) (writtenAgreement signedByParties recordedInAward : Prop) : Prop :=
  verifiedEditionApplicability ∧ (writtenAgreement ∧ signedByParties ∧ recordedInAward)

/-- I-9, r. 11, s. 3.02.01. -/
def arbitrationPanelSizeCompliant (verifiedEditionApplicability : Prop) (amountDisputedCents arbitrators : Nat) : Prop :=
  verifiedEditionApplicability ∧ (arbitrators = (if 1000000 ≤ amountDisputedCents then 3 else 1))

/-- I-9, r. 11, s. 3.02.02. -/
def panelFormationNoticeCompliant (verifiedEditionApplicability : Prop) (partiesAndArbitratorsNotified : Prop) : Prop :=
  verifiedEditionApplicability ∧ (partiesAndArbitratorsNotified)

/-- I-9, r. 11, s. 3.02.03. -/
def arbitratorRecusalRequestTimely
    (verifiedEditionApplicability : Prop) (article202Ground writtenAndMadeToAllStatutoryRecipients : Prop) (daysFromApplicableTrigger : Nat) : Prop :=
  verifiedEditionApplicability ∧ (article202Ground ∧ writtenAndMadeToAllStatutoryRecipients ∧ daysFromApplicableTrigger ≤ 10)

/-- I-9, r. 11, s. 3.02.04. -/
def arbitratorDiscretionOathSatisfied
    (verifiedEditionApplicability : Prop) (prescribedProfessionalCodeOathTakenBeforeActing : Prop) : Prop :=
  verifiedEditionApplicability ∧ (prescribedProfessionalCodeOathTakenBeforeActing)

/-- I-9, r. 11, s. 3.02.05. -/
def soleArbitratorReplacementRehearingRequired (verifiedEditionApplicability : Prop) (soleArbitratorDiedOrUnableToAct : Prop) : Prop :=
  verifiedEditionApplicability ∧ (soleArbitratorDiedOrUnableToAct)

/-- I-9, r. 11, s. 3.03.01. -/
def arbitrationHearingNoticeTimely
    (verifiedEditionApplicability : Prop) (chairSentWrittenDateTimeAndPlaceToBoth : Prop) (daysBeforeHearing : Nat) : Prop :=
  verifiedEditionApplicability ∧ (chairSentWrittenDateTimeAndPlaceToBoth ∧ 10 ≤ daysBeforeHearing)

/-- I-9, r. 11, s. 3.03.02. -/
def advocateAssistancePermitted (verifiedEditionApplicability : Prop) (clientOrMember : Prop) : Prop :=
  verifiedEditionApplicability ∧ (clientOrMember)

/-- I-9, r. 11, s. 3.03.03. -/
def arbitrationCoreHearingDutiesSatisfied
    (verifiedEditionApplicability : Prop) (heardParties receivedEvidence proceededWithDispatch : Prop) : Prop :=
  verifiedEditionApplicability ∧ (heardParties ∧ receivedEvidence ∧ proceededWithDispatch)

/-- I-9, r. 11, s. 3.03.04. -/
def additionalEvidenceRequirementAvailable
    (verifiedEditionApplicability : Prop) (summaryNoticeToParties councilConsidersAdditionalEvidencePertinent : Prop) : Prop :=
  verifiedEditionApplicability ∧ (summaryNoticeToParties ∧ councilConsidersAdditionalEvidencePertinent)

/-- I-9, r. 11, s. 3.03.05. -/
def requestedTestimonyRecordingCostsBorneByRequester
    (verifiedEditionApplicability : Prop) (requestToRecordTestimony requestingPartyBearsCost : Prop) : Prop :=
  verifiedEditionApplicability ∧ (requestToRecordTestimony → requestingPartyBearsCost)

/-- I-9, r. 11, s. 3.03.06. -/
def civilProcedureArbitrationRulesApply (verifiedEditionApplicability : Prop) (arbitrationUnderRegulation : Prop) : Prop :=
  verifiedEditionApplicability ∧ (arbitrationUnderRegulation)

/-- I-9, r. 11, s. 3.04.01. -/
def arbitrationAwardFormAndTimingCompliant
    (verifiedEditionApplicability : Prop) (majorityAward reasonsGiven allSignOrRefusalNoted : Prop) (daysAfterHearingEnds : Nat) : Prop :=
  verifiedEditionApplicability ∧ (majorityAward ∧ reasonsGiven ∧ allSignOrRefusalNoted ∧ daysAfterHearingEnds ≤ 45)

/-- I-9, r. 11, s. 3.04.02. -/
def awardDispatchTimely
    (verifiedEditionApplicability : Prop) (filedWithConciliator registeredToEachPartyOrCounsel : Prop) (daysSinceFiled : Nat) : Prop :=
  verifiedEditionApplicability ∧ (filedWithConciliator ∧ registeredToEachPartyOrCounsel ∧ daysSinceFiled ≤ 10)

/-- I-9, r. 11, s. 3.04.03. -/
def partyArbitrationExpenseRuleSatisfied (verifiedEditionApplicability : Prop) (expensesBorneByIncurringParties : Prop) : Prop :=
  verifiedEditionApplicability ∧ (expensesBorneByIncurringParties)

/-- I-9, r. 11, s. 3.04.04. -/
def orderArbitrationFeeAwardWithinCap
    (verifiedEditionApplicability : Prop) (amountArbitratedCents actualOrderExpensesCents awardedFeesCents : Nat) : Prop :=
  verifiedEditionApplicability ∧ (awardedFeesCents ≤ actualOrderExpensesCents ∧
    100 * awardedFeesCents ≤ 15 * amountArbitratedCents)

/-- I-9, r. 11, s. 3.04.05. -/
def awardForcedExecutionAvailable (verifiedEditionApplicability : Prop) (awardHomologatedUnderCivilProcedure : Prop) : Prop :=
  verifiedEditionApplicability ∧ (awardHomologatedUnderCivilProcedure)

/-- I-9, r. 11, s. 3.04.06. -/
def arbitrationRecordRetentionCompliant
    (verifiedEditionApplicability : Prop) (filedWithConciliator requiredApplicationsAndAwardIncluded : Prop) (retentionYears : Nat) : Prop :=
  verifiedEditionApplicability ∧ (filedWithConciliator ∧
    requiredApplicationsAndAwardIncluded ∧ 1 ≤ retentionYears ∧ retentionYears ≤ 5)

/-- I-9, r. 11, Schedule I. Required elements of the arbitration application form. -/
def arbitrationApplicationFormComplete
    (verifiedEditionApplicability applicantNameAndDomicile memberIdentifiedAndMonetaryDisputeDeclared
      conciliationReportEnclosed arbitrationRequested acknowledgesReadingRegulation
      agreesToProcedureAndAnyRequiredAwardPayment applicantSigned : Prop) : Prop :=
  verifiedEditionApplicability ∧ applicantNameAndDomicile ∧ memberIdentifiedAndMonetaryDisputeDeclared ∧
    conciliationReportEnclosed ∧ arbitrationRequested ∧ acknowledgesReadingRegulation ∧
    agreesToProcedureAndAnyRequiredAwardPayment ∧ applicantSigned

end QuebecLaw.Engineers.AccountArbitration
