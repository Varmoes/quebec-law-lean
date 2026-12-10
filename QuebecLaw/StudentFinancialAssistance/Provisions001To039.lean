namespace QuebecLaw.StudentFinancialAssistance.Provisions001To039

/-- The archived edition and any transitional limits must be verified for the case. -/
structure Context where
  applicableEditionVerified : Prop

inductive EducationLevel where
  | secondary | college | university

/-- Section 1. Two statutory programs for full-time and part-time studies. -/
def studyProgramWithinStatutoryScope (c : Context) (secondaryVocationalOrPostsecondary fullTimeLoansAndBursariesOrPartTimeLoans : Prop) : Prop :=
  c.applicableEditionVerified ∧ (secondaryVocationalOrPostsecondary ∧ fullTimeLoansAndBursariesOrPartTimeLoans)

/-- Section 2. Spouse definition including qualifying de facto union. -/
def spouseWithinStatutoryDefinition (c : Context) (marriedOrCivilUnion separated sharedDeFactoHousehold qualifyingChildLivesWithCouple : Prop) : Prop :=
  c.applicableEditionVerified ∧ ((marriedOrCivilUnion ∧ ¬ separated) ∨ (sharedDeFactoHousehold ∧ qualifyingChildLivesWithCouple))

/-- Section 3. Contributions for loans and bursaries, income for loans-only program. -/
def contributoryAssessmentComplies (c : Context) (loansAndBursaries assessedRequiredContributions assessedRequiredIncome : Prop) : Prop :=
  c.applicableEditionVerified ∧ ((loansAndBursaries → assessedRequiredContributions) ∧ (¬ loansAndBursaries → assessedRequiredIncome))

/-- Section 4. Deemed contribution subject to listed and continuing exceptions. -/
def parentOrSponsorContributionDeemed (c : Context) (withinApplicableParentOrSponsorCategory listedException continuingExceptionForLaterApplication : Prop) : Prop :=
  c.applicableEditionVerified ∧ (withinApplicableParentOrSponsorCategory ∧ ¬ listedException ∧ ¬ continuingExceptionForLaterApplication)

/-- Section 5. Income-based contributions under applicable regulations. -/
def loansBursariesContributionAssessmentComplies (c : Context) (incomeBasis applicableRegulatoryRulesAndExemptionsMet : Prop) : Prop :=
  c.applicableEditionVerified ∧ (incomeBasis ∧ applicableRegulatoryRulesAndExemptionsMet)

/-- Section 9. Separate part-time definition within full-time program division. -/
def partTimeUnderFullTimeProgramDivision (c : Context) (institutionTreatsAsFullTime : Prop) (instructionHoursPerMonth : Nat) : Prop :=
  c.applicableEditionVerified ∧ (¬ institutionTreatsAsFullTime ∧ 20 ≤ instructionHoursPerMonth)

/-- Section 10. Deeming of recognized studies as full-time due to disability or prescribed circumstances. -/
def studentDeemedFullTime (c : Context) (recognizedStudies regulatedMajorFunctionalDeficiency pursuesPartTimeBecauseOfDeficiency otherRegulatedSituation : Prop) : Prop :=
  c.applicableEditionVerified ∧ (recognizedStudies ∧ ((regulatedMajorFunctionalDeficiency ∧ pursuesPartTimeBecauseOfDeficiency) ∨ otherRegulatedSituation))

/-- Section 11. All six statutory eligibility conditions, with institution and program separately classified. -/
def fullTimePostsecondaryLoanEligible (c : Context) (qualifyingStatus residentOrDeemedResident designatedInstitutionAdmission recognizedFullTimeStudies withinPeriodAtAllocationStart insufficientMeans belowDebtLimitAtAllocationStart : Prop) : Prop :=
  c.applicableEditionVerified ∧ (qualifyingStatus ∧ residentOrDeemedResident ∧ designatedInstitutionAdmission ∧ recognizedFullTimeStudies ∧ withinPeriodAtAllocationStart ∧ insufficientMeans ∧ belowDebtLimitAtAllocationStart)

/-- Section 12. Allowable expense and amount determined by regulation. -/
def expenseCategoryIncludedInFullTimeCalculation (c : Context) (categoryAndAmountSetByRegulation : Prop) : Prop :=
  c.applicableEditionVerified ∧ (categoryAndAmountSetByRegulation)

/-- Section 13. Regulatory loan maximum accounts for enrolment, education variables and family circumstances. -/
def fullTimeLoanMaximumComplies (c : Context) (reflectsMonthsAndProgramClassification reflectsFamilySituation reflectsApplicableVariations : Prop) : Prop :=
  c.applicableEditionVerified ∧ (reflectsMonthsAndProgramClassification ∧ reflectsFamilySituation ∧ reflectsApplicableVariations)

/-- Section 14. Two statutory aid portions and overall cap, using nonnegative monetary amounts. -/
def fullTimeLoanAmountComplies (c : Context) (expenses supplements studentContribution otherContribution firstPortionCap maximumLoan awarded : Nat) : Prop :=
  c.applicableEditionVerified ∧ (awarded = min maximumLoan (min firstPortionCap (expenses + supplements - studentContribution) + (expenses + supplements - studentContribution - otherContribution - firstPortionCap)))

/-- Section 15. Minister issues guarantee certificate to qualifying enrolled borrower. -/
def loanGuaranteeCertificateRequired (c : Context) (enrolledOrDeemedEnrolled loanWithRecognizedInstitution : Prop) : Prop :=
  c.applicableEditionVerified ∧ (enrolledOrDeemedEnrolled ∧ loanWithRecognizedInstitution)

/-- Section 16. Section 14 amount paid as bursary for qualifying major functional deficiency. -/
def fullTimeLoanAmountPaidAsBursary (c : Context) (majorFunctionalDeficiencyUnderRegulation section14AmountDetermined : Prop) : Prop :=
  c.applicableEditionVerified ∧ (majorFunctionalDeficiencyUnderRegulation ∧ section14AmountDetermined)

/-- Section 17. Guaranteed-loan-specific age deeming. -/
def minorDeemedOfAgeForGuaranteedLoan (c : Context) (studentIsMinor receivedGuaranteeCertificate : Prop) : Prop :=
  c.applicableEditionVerified ∧ (studentIsMinor ∧ receivedGuaranteeCertificate)

/-- Section 18. Admission and recognised full-time studies within bursary eligibility period. -/
def fullTimeBursaryEligible (c : Context) (admittedToDesignatedInstitution recognizedFullTimeStudies withinBursaryEligibilityPeriod : Prop) : Prop :=
  c.applicableEditionVerified ∧ (admittedToDesignatedInstitution ∧ recognizedFullTimeStudies ∧ withinBursaryEligibilityPeriod)

/-- Section 21. Ordinary subtraction rule and capped extension expenses using nonnegative amounts. -/
def bursaryAmountComplies (c : Context) (eligibilityPeriodExtended : Bool) (loanGranted prescribedPartOfLoanMaximum extensionAllowableExpenses awarded : Nat) : Prop :=
  c.applicableEditionVerified ∧ (awarded = (if eligibilityPeriodExtended then min extensionAllowableExpenses (loanGranted - prescribedPartOfLoanMaximum) else loanGranted - prescribedPartOfLoanMaximum))

/-- Section 22. Bursary paid to the lender against guaranteed loan. -/
def bursaryPaymentDischargeComplies (c : Context) (paidToFinancialInstitution appliedToGuaranteedLoanRepayment : Prop) : Prop :=
  c.applicableEditionVerified ∧ (paidToFinancialInstitution ∧ appliedToGuaranteedLoanRepayment)

/-- Section 23. Six-month partial exemption follows full exemption. -/
def partialExemptionDurationComplies (c : Context) (followsEndOfFullExemption : Prop) (durationMonths : Nat) : Prop :=
  c.applicableEditionVerified ∧ (followsEndOfFullExemption ∧ durationMonths = 6)

/-- Section 24. Borrower pays interest during partial exemption except on portion repaid under section 22. -/
def borrowerInterestResponsibilityApplies (c : Context) (withinPartialExemption balanceWithinGuaranteedLoan section22RepaidPortion : Prop) : Prop :=
  c.applicableEditionVerified ∧ (withinPartialExemption ∧ balanceWithinGuaranteedLoan ∧ ¬ section22RepaidPortion)

/-- Section 24.1. Private institution reports qualifying student cancellation. -/
def privateInstitutionCancellationNotificationRequired (c : Context) (privateEducationalInstitution receivedServicesContractCancellation studentReceivedLoanAid : Prop) : Prop :=
  c.applicableEditionVerified ∧ (privateEducationalInstitution ∧ receivedServicesContractCancellation ∧ studentReceivedLoanAid)

/-- Section 25. Repayment after partial exemption or regulatory start for precarious financial situation. -/
def repaymentCommencementRequired (c : Context) (partialExemptionExpired precariousFinancialSituation regulatoryDateReached : Prop) : Prop :=
  c.applicableEditionVerified ∧ ((¬ precariousFinancialSituation ∧ partialExemptionExpired) ∨ (precariousFinancialSituation ∧ regulatoryDateReached))

/-- Section 25.1. Qualifying completion and certification reimbursement upon request. -/
def loanPortionReimbursementRequired (c : Context) (borrowerRequested regulatoryCasesAndConditionsMet completedInPrescribedTime officiallyCertified : Prop) : Prop :=
  c.applicableEditionVerified ∧ (borrowerRequested ∧ regulatoryCasesAndConditionsMet ∧ completedInPrescribedTime ∧ officiallyCertified)

/-- Section 27. Minister repays guaranteed loan principal balance and interest on death. -/
def ministerRepaysGuaranteedLoanOnDeath (c : Context) (borrowerDied guaranteedLoanBalanceOrInterestDue : Prop) : Prop :=
  c.applicableEditionVerified ∧ (borrowerDied ∧ guaranteedLoanBalanceOrInterestDue)

/-- Section 28. Minister reimburses principal and interest losses on guaranteed loans. -/
def lenderGuaranteedLoanLossReimbursable (c : Context) (financialInstitution principalOrInterestLostFromGuaranteedLoan : Prop) : Prop :=
  c.applicableEditionVerified ∧ (financialInstitution ∧ principalOrInterestLostFromGuaranteedLoan)

/-- Section 29. Statutory subrogation following ministerial repayment except death during full exemption. -/
def ministerSubrogatedAfterRepayment (c : Context) (ministerRepaidUnder27Or28 borrowerDiedDuringFullExemption : Prop) : Prop :=
  c.applicableEditionVerified ∧ (ministerRepaidUnder27Or28 ∧ ¬ borrowerDiedDuringFullExemption)

/-- Section 30. Five-year ordinary prescription runs from exigibility. -/
def ordinaryDebtPrescriptionPeriodApplies (c : Context) (owedAmountBecamePayable : Prop) (ordinaryPeriodYears : Nat) : Prop :=
  c.applicableEditionVerified ∧ (owedAmountBecamePayable ∧ ordinaryPeriodYears = 5)

/-- Section 31. Formal demand with required content and address interrupts prescription. -/
def formalDemandInterruptsPrescription (c : Context) (statesDebtAmount statesReasonsForExigibility sentToPermittedDebtorAddress : Prop) : Prop :=
  c.applicableEditionVerified ∧ (statesDebtAmount ∧ statesReasonsForExigibility ∧ sentToPermittedDebtorAddress)

/-- Section 31.0.1. Minister may agree to instalment payment for judgment debt. -/
def ministerMayAgreeToInstalmentsOnJudgment (c : Context) (judgmentForAmountOwedUnderAct agreementWithDebtor periodSetByMinister : Prop) : Prop :=
  c.applicableEditionVerified ∧ (judgmentForAmountOwedUnderAct ∧ agreementWithDebtor ∧ periodSetByMinister)

/-- Section 31.1. Exceptional release, with consultation for secondary-level vocational debt. -/
def exceptionalReleaseAuthorized (c : Context) (exceptionalCircumstances secondaryVocationalDebt relevantEducationMinisterConsulted : Prop) : Prop :=
  c.applicableEditionVerified ∧ (exceptionalCircumstances ∧ (secondaryVocationalDebt → relevantEducationMinisterConsulted))

/-- Section 32. Per-trimester secondary, college and university part-time thresholds. -/
def partTimeUnderPartTimeProgramDivision (c : Context) (courseLevel : EducationLevel) (hoursOrPeriods credits courses : Nat) : Prop :=
  c.applicableEditionVerified ∧ (match courseLevel with | .secondary => (76 ≤ hoursOrPeriods ∧ hoursOrPeriods ≤ 179) ∨ (6 ≤ credits ∧ credits ≤ 11) | .college => (2 ≤ courses ∧ courses ≤ 3) ∨ (76 ≤ hoursOrPeriods ∧ hoursOrPeriods ≤ 179) | .university => 6 ≤ credits ∧ credits ≤ 11)

/-- Section 33. Six eligibility conditions for part-time loan, with institution and program separately classified. -/
def partTimeLoanEligible (c : Context) (qualifyingStatus resident designatedInstitutionAdmission recognizedPartTimeStudies withinPeriodAtAllocationStart resourcesBelowRegulatoryThreshold belowDebtLimitAtAllocationStart : Prop) : Prop :=
  c.applicableEditionVerified ∧ (qualifyingStatus ∧ resident ∧ designatedInstitutionAdmission ∧ recognizedPartTimeStudies ∧ withinPeriodAtAllocationStart ∧ resourcesBelowRegulatoryThreshold ∧ belowDebtLimitAtAllocationStart)

/-- Section 34. Income combination with parental or sponsor exclusion where section 4 deems no contribution. -/
def partTimeResourcesComputationComplies (c : Context) (coveredByParentOrSponsorContribution : Bool) (studentIncome applicableSpouseIncome parentOrSponsorIncome total : Nat) : Prop :=
  c.applicableEditionVerified ∧ (total = studentIncome + applicableSpouseIncome + (if coveredByParentOrSponsorContribution then parentOrSponsorIncome else 0))

/-- Section 35. Allowable expense sum capped by available loan assistance balance. -/
def partTimeLoanCalculationComplies (c : Context) (allocatedAllowableExpenses availableAssistanceBalance awarded : Nat) : Prop :=
  c.applicableEditionVerified ∧ (awarded = min allocatedAllowableExpenses availableAssistanceBalance)

end QuebecLaw.StudentFinancialAssistance.Provisions001To039
