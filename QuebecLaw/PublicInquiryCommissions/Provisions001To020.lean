import Std

namespace QuebecLaw.PublicInquiryCommissions.Provisions001To020

/-- C-37, s. 1. -/
def governmentCommissionScope (verifiedApplicableVersion : Prop)
    (governmentDeemsExpedient coveredInquiryMatter commissionIssued appointsAtLeastOneCommissioner : Prop) : Prop :=
  verifiedApplicableVersion ∧ (governmentDeemsExpedient ∧ coveredInquiryMatter ∧ commissionIssued ∧ appointsAtLeastOneCommissioner)

/-- C-37, s. 2. -/
def inquiryCommissionerOath (verifiedApplicableVersion : Prop)
    (prescribedOath beforeSuperiorCourtJudge beforeActing : Prop) : Prop :=
  verifiedApplicableVersion ∧ (prescribedOath ∧ beforeSuperiorCourtJudge ∧ beforeActing)

/-- C-37, s. 3. -/
def inquiryStaffEmployment (verifiedApplicableVersion : Prop)
    (employsStenographersClerksOrMessengers justiceMinisterAuthorized : Prop) : Prop :=
  verifiedApplicableVersion ∧ (employsStenographersClerksOrMessengers → justiceMinisterAuthorized)

/-- C-37, s. 4. -/
def inquirySalaries (verifiedApplicableVersion : Prop)
    (coveredCommissionerOrStaff salaryFixedByGovernment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredCommissionerOrStaff → salaryFixedByGovernment)

/-- C-37, s. 5. -/
def inquiryAdjournmentLimit (verifiedApplicableVersion : Prop)
    (authorizedByJusticeMinister : Prop) (adjournmentDays : Nat) : Prop :=
  verifiedApplicableVersion ∧ (7 < adjournmentDays → authorizedByJusticeMinister)

/-- C-37, s. 6. -/
def inquiryCompletionReporting (verifiedApplicableVersion : Prop)
    (completedInquiry promptlyReportedResultAndEvidenceToGovernment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (completedInquiry → promptlyReportedResultAndEvidenceToGovernment)

/-- C-37, s. 7. -/
def witnessHearingMajority (verifiedApplicableVersion : Prop)
    (attendingAndPresiding totalCommissioners : Nat) : Prop :=
  verifiedApplicableVersion ∧ (attendingAndPresiding ≤ totalCommissioners ∧ totalCommissioners < 2 * attendingAndPresiding)

/-- C-37, s. 8. -/
def governmentCommissionerIndemnity (verifiedApplicableVersion : Prop)
    (appointedUnderAct governmentDeemsIndemnityAdvisable : Prop) : Prop :=
  verifiedApplicableVersion ∧ (appointedUnderAct ∧ governmentDeemsIndemnityAdvisable)

/-- C-37, s. 9. -/
def commissionSummons (verifiedApplicableVersion : Prop)
    (signedByCommissioner identifiesTimeAndPlace evidenceMayBeMaterial : Prop) : Prop :=
  verifiedApplicableVersion ∧ (signedByCommissioner ∧ identifiesTimeAndPlace ∧ evidenceMayBeMaterial)

/-- C-37, s. 10. -/
def proceedForNonappearance (verifiedApplicableVersion : Prop)
    (servedPersonallyOrAtUsualResidence failedToAppearAtSpecifiedTimeAndPlace : Prop) : Prop :=
  verifiedApplicableVersion ∧ (servedPersonallyOrAtUsualResidence ∧ failedToAppearAtSpecifiedTimeAndPlace)

/-- C-37, s. 11. -/
def witnessAnswerUseBar (verifiedApplicableVersion : Prop)
    (answerWasGivenAsWitness usedAgainstWitnessInProsecution prosecutionForPerjuryOrContradictoryEvidence : Prop) : Prop :=
  verifiedApplicableVersion ∧ (answerWasGivenAsWitness → usedAgainstWitnessInProsecution → prosecutionForPerjuryOrContradictoryEvidence)

/-- C-37, s. 12. -/
def commissionContemptTrigger (verifiedApplicableVersion : Prop)
    (refusesNecessaryDocumentInPossessionOrControl contemptOfCommissionersOrOffice : Prop) : Prop :=
  verifiedApplicableVersion ∧ (refusesNecessaryDocumentInPossessionOrControl ∨ contemptOfCommissionersOrOffice)

/-- C-37, s. 13. -/
def summonedWitnessExpenseAllowance (verifiedApplicableVersion : Prop)
    (summonedWitness : Prop) (distanceMetres : Nat) : Prop :=
  verifiedApplicableVersion ∧ (summonedWitness ∧ 16000 < distanceMetres)

/-- C-37, s. 14. -/
def incorporatedInquiryPower (verifiedApplicableVersion : Prop)
    (listedOfficeOrQualifyingOrder : Prop) (sectionNumber : Nat) : Prop :=
  verifiedApplicableVersion ∧ (listedOfficeOrQualifyingOrder ∧ 9 ≤ sectionNumber ∧ sectionNumber ≤ 13)

/-- C-37, s. 16. -/
def inquiryCommissionerProtectionScope (verifiedApplicableVersion : Prop)
    (commissioner actOrOmissionInExecutionOfDuty : Prop) : Prop :=
  verifiedApplicableVersion ∧ (commissioner ∧ actOrOmissionInExecutionOfDuty)

/-- C-37, s. 17. -/
def proceedingDoesNotStayInquiry (verifiedApplicableVersion : Prop)
    (coveredInjunctionApplicationOrOtherProceeding interferesWithOrStaysCommissionInquiry : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredInjunctionApplicationOrOtherProceeding → ¬ interferesWithOrStaysCommissionInquiry)

/-- C-37, s. 18. -/
def certifiedInquiryEvidenceCopyFee (verifiedApplicableVersion : Prop)
    (appliedForCertifiedCopy : Prop) (words feeCents : Nat) : Prop :=
  verifiedApplicableVersion ∧ (appliedForCertifiedCopy ∧ 100 * feeCents = 10 * words)

/-- C-37, s. 19. -/
def commissionSpendingStop (verifiedApplicableVersion : Prop)
    (governmentFixedEndDateAndExpenseLimit afterFixedDate incurredExpense : Prop) : Prop :=
  verifiedApplicableVersion ∧ (governmentFixedEndDateAndExpenseLimit ∧ (afterFixedDate → ¬ incurredExpense))

end QuebecLaw.PublicInquiryCommissions.Provisions001To020
