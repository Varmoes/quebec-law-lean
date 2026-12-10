namespace QuebecLaw.AutomobileInsurance.ClaimsAndPayments

/-- Section 83.5. Victim’s examination expenses and related indemnities. -/
def victimExaminationExpensesEntitled (victim underwentSocieteRequiredExamination regulatoryCasesAndConditionsMet : Prop) : Prop :=
  victim ∧ underwentSocieteRequiredExamination ∧ regulatoryCasesAndConditionsMet

/-- Section 83.6. Proof of covered expenses. -/
def expenseReimbursementProofComplies (coveredExpense vouchersPresented : Prop) : Prop :=
  coveredExpense ∧ vouchersPresented

/-- Section 83.7. Rehabilitation powers. -/
def rehabilitationMeasureAvailable (victim necessaryMeasure relatedToRehabilitationOrRecoveryOrReintegration : Prop) : Prop :=
  victim ∧ necessaryMeasure ∧ relatedToRehabilitationOrRecoveryOrReintegration

/-- Section 83.8. Health professional definition for chapter. -/
def healthProfessionalDefinitionMet (memberOfOrder designatedBySocieteRegulation : Prop) : Prop :=
  memberOfOrder ∧ designatedBySocieteRegulation

/-- Section 83.9. Compensation application form. -/
def compensationApplicationComplies (societeForm regulatoryRulesFollowed : Prop) : Prop :=
  societeForm ∧ regulatoryRulesFollowed

/-- Section 83.10. Employer’s salary attestation deadline. -/
def salaryAttestationTimely (societeRequested employerSuppliedAttestation : Prop) (elapsedDays : Nat) : Prop :=
  societeRequested → employerSuppliedAttestation ∧ elapsedDays ≤ 6

/-- Section 83.11. Claimant-selected examination. -/
def claimantSelectedExaminationComplies (societeRequested claimantExamined byClaimantChosenProfessional societePaid : Prop) : Prop :=
  societeRequested → claimantExamined ∧ byClaimantChosenProfessional ∧ societePaid

/-- Section 83.12. Société-selected examination and cost. -/
def societeSelectedExaminationMayBeRequired (societeConsidersNecessary societePays chosenFromConsultedOrderList : Prop) : Prop :=
  societeConsidersNecessary ∧ societePays ∧ chosenFromConsultedOrderList

/-- Section 83.14. Examiner report and requested copy. -/
def examinationReportDutiesComply (societeRequestedExamination reportCoversConditionAndRequestedMatters personDesignatedProfessional societeSentCopyOnReceipt : Prop) : Prop :=
  (societeRequestedExamination → reportCoversConditionAndRequestedMatters) ∧ (personDesignatedProfessional → societeSentCopyOnReceipt)

/-- Section 83.15. Report deadline for institution or health professional. -/
def requestedTreatmentReportTimely (coveredProvider societeRequested transmittedRequiredReport : Prop) (elapsedDays : Nat) : Prop :=
  coveredProvider ∧ societeRequested → transmittedRequiredReport ∧ elapsedDays ≤ 6

/-- Section 83.16. Duty to report material change. -/
def changeNoticeComplies (changeMayAffectEntitlementOrAmount societeNotifiedWithoutDelay : Prop) : Prop :=
  changeMayAffectEntitlementOrAmount → societeNotifiedWithoutDelay

/-- Section 83.17. Required information, authorization and proof. -/
def claimInformationDutiesComply (requiredInformationProvided requiredAuthorizationGiven proofOfEntitlementProvided : Prop) : Prop :=
  (requiredInformationProvided ∨ requiredAuthorizationGiven) ∧ proofOfEntitlementProvided

/-- Section 83.18. Electronic transmission and evidentiary transcript. -/
def transmittedDataCopyIsProof (authorizedElectronicOrMagneticSubmission faithfulWrittenTranscription authorizedOfficerCertified : Prop) : Prop :=
  authorizedElectronicOrMagneticSubmission ∧ faithfulWrittenTranscription ∧ authorizedOfficerCertified

/-- Section 83.19. Evidence of stored Société data. -/
def storedDataCopyIsProof (societeStoredData intelligibleWrittenTranscription authorizedOfficerCertified : Prop) : Prop :=
  societeStoredData ∧ intelligibleWrittenTranscription ∧ authorizedOfficerCertified

/-- Section 83.20. Biweekly pension and waiting period. -/
def incomeReplacementTimingComplies (section57Exception : Prop) (daysSinceAccident pensionIntervalDays : Nat) : Prop :=
  pensionIntervalDays = 14 ∧ (section57Exception ∨ 7 ≤ daysSinceAccident)

/-- Section 83.21. Provisional payment and recovery limit. -/
def advanceIndemnityPaymentAvailable (applicationReceived appearsPrimaFacieWellFounded beforeEntitlementDecision : Prop) : Prop :=
  applicationReceived ∧ appearsPrimaFacieWellFounded ∧ beforeEntitlementDecision

/-- Section 83.22. Lump-sum capitalization routes. -/
def incomeReplacementLumpSumAvailable (neverResidentSinceAccidentOrAtAccident qualifyingThreeYearNonresidence pensionPlanSection105point1Applies : Prop) (biweeklyCents : Nat) : Prop :=
  ¬ pensionPlanSection105point1Applies ∧ (biweeklyCents < 10000 ∨ neverResidentSinceAccidentOrAtAccident ∨ qualifyingThreeYearNonresidence)

/-- Section 83.22.1. Semiannual payment of small biweekly amounts. -/
def semiannualPaymentAvailable (victimGaveContraryNotice : Prop) (biweeklyCents : Nat) : Prop :=
  ¬ victimGaveContraryNotice ∧ biweeklyCents < 3000

/-- Section 83.24. Direct supplier payment and inspection. -/
def directSupplierPaymentAvailable (victimRequested coveredExpenseOrExpertReportCost : Prop) : Prop :=
  victimRequested ∧ coveredExpenseOrExpertReportCost

/-- Section 83.25. Payment to succession. -/
def unpaidIndemnityDueToSuccession (death entitlement unpaidOnDeath : Prop) : Prop :=
  death ∧ entitlement ∧ unpaidOnDeath

/-- Section 83.26. No suspension during review or proceeding. -/
def reviewDoesNotSuspendPayment (applicationForReview proceedingBeforeAdministrativeTribunal : Prop) : Prop :=
  applicationForReview ∨ proceedingBeforeAdministrativeTribunal

/-- Section 83.27. Incapacity payment and Curator notice. -/
def paymentUnderIncapacityComplies (incapacitated entitled paidToTutorOrMandataryOrDesignatedFallback paidToMandatary curatorNotified : Prop) : Prop :=
  incapacitated ∧ entitled → paidToTutorOrMandataryOrDesignatedFallback ∧ (¬ paidToMandatary → curatorNotified)

/-- Section 83.28. Support-only attachment of income replacement. -/
def indemnitySeizureAvailable (incomeReplacement supportDebt civilProcedureConditionsMet : Prop) : Prop :=
  incomeReplacement ∧ supportDebt ∧ civilProcedureConditionsMet

/-- Section 83.29. Discretion to refuse, reduce, interrupt or end payments. -/
def paymentDiscretionTriggered (deliberateFalseOrInaccurateInformation withheldInformationOrAuthorization qualifyingConductWithoutValidReason : Prop) : Prop :=
  deliberateFalseOrInaccurateInformation ∨ withheldInformationOrAuthorization ∨ qualifyingConductWithoutValidReason

/-- Section 83.30. Income replacement reduction during qualifying confinement. -/
def custodyReductionApplies (coveredConfinement coveredOffence indemnityForAccident periodHasNotEnded noAcquittal : Prop) : Prop :=
  coveredConfinement ∧ coveredOffence ∧ indemnityForAccident ∧ periodHasNotEnded ∧ noAcquittal


/-- Section 83.5. Lost salary requires absence for accident-related care or a required examination. -/
def examinationOrCareSalaryLossEntitled
    (victim workAbsenceForQualifyingCareOrExam salaryLoss regulatoryConditionsMet : Prop) : Prop :=
  victim ∧ workAbsenceForQualifyingCareOrExam ∧ salaryLoss ∧ regulatoryConditionsMet

/-- Section 83.5. An eligible companion claims the prescribed allowance and expenses. -/
def companionEntitled
    (accompaniesVictim assistanceRequiredByConditionOrAge qualifyingCareOrExam
      regulatoryConditionsMet : Prop) : Prop :=
  accompaniesVictim ∧ assistanceRequiredByConditionOrAge ∧ qualifyingCareOrExam ∧
    regulatoryConditionsMet

/-- Section 83.21. Fraud is required to recover an advance after adverse determination. -/
def advanceRecoverableAfterDismissalOrPartialAllowance (obtainedThroughFraud : Prop) : Prop :=
  obtainedThroughFraud

/-- Section 83.24. Cooperation duties apply to material the appointed inspector may require. -/
def supplierInspectionDutiesComply
    (authorizedRequest toPersonWithCustody materialFurnished examinationFacilitated
      obstructedMisledOrRefused : Prop) : Prop :=
  (authorizedRequest ∧ toPersonWithCustody → materialFurnished ∧ examinationFacilitated) ∧
    ¬ obstructedMisledOrRefused

/-- Section 83.30. Annual-equivalent percentage reduction for qualifying confinement. -/
def custodyReductionPercentage : Nat → Nat
  | 0 => 75
  | 1 => 45
  | 2 => 35
  | 3 => 25
  | _ => 10

end QuebecLaw.AutomobileInsurance.ClaimsAndPayments
