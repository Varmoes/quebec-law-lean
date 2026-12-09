namespace QuebecLaw.IndustrialAccidents

def section234_generalReturnDivisionApplies (indeterminateEmploymentAtInjury
    coveredFixedTermEmploymentAtInjury workerCoveredByConstructionDivision : Prop) : Prop :=
  (indeterminateEmploymentAtInjury ∨ coveredFixedTermEmploymentAtInjury) ∧
    ¬ workerCoveredByConstructionDivision

def section234_hiringProtectionExtendsToConstructionWorker
    (workerCoveredByConstructionDivision : Prop) : Prop :=
  workerCoveredByConstructionDivision

def section235_protectedAbsencePeriod
    (absentDueToEmploymentInjury commissionDecidedOnReinstatement : Prop) : Prop :=
  absentDueToEmploymentInjury ∧ ¬ commissionDecidedOnReinstatement

def section235_serviceAndSeniorityAccrual
    (protectedPeriod accruesApplicableAgreementSeniorityAndContinuousService
      accruesStatutoryContinuousService : Prop) : Prop :=
  protectedPeriod → accruesApplicableAgreementSeniorityAndContinuousService ∧ accruesStatutoryContinuousService

def section235_planParticipationPreserved
    (protectedPeriod noEmployeeShareDueOrSharePaid : Prop) : Prop :=
  protectedPeriod ∧ noEmployeeShareDueOrSharePaid

def section235_employerPlanContributionDuty
    (protectedPeriod employeePaidRequiredShare employerPaysOwnShare : Prop) : Prop :=
  (protectedPeriod ∧ employeePaidRequiredShare) → employerPaysOwnShare

inductive ReinstatementEmployment where
  | formerEmploymentAtManifestationEstablishment
  | equivalentAtManifestationEstablishment
  | equivalentAtAnotherEstablishmentOfSameEmployer

def section236_reinstatementPriority
    (sufferedEmploymentInjury againAbleToCarryOnEmployment : Prop)
    (_employment : ReinstatementEmployment) : Prop :=
  sufferedEmploymentInjury ∧ againAbleToCarryOnEmployment

def section237_fixedTermReinstatement (fixedTermContractAtInjury recoveredCapacityBeforeExpiry :
    Prop) : Prop :=
  fixedTermContractAtInjury ∧ recoveredCapacityBeforeExpiry

def section237_fixedTermReinstatementEndDate (contractExpiryDate : Nat) : Nat := contractExpiryDate

def section238_collectiveAgreementAppliesAsIfPresent (employerBoundByAgreement
    ableWorkerNotReinstated dueToCounterfactualTransferSuspensionDismissalOrLossOfEmployment :
      Prop) : Prop :=
  employerBoundByAgreement ∧ ableWorkerNotReinstated ∧
    dueToCounterfactualTransferSuspensionDismissalOrLossOfEmployment

def section239_firstSuitableEmploymentEntitlement (injuryStillPreventsOriginalEmployment
    canPerformSuitableEmployment firstSuchEmploymentAvailableAtEmployersEstablishment
    applicableCollectiveAgreementSeniorityRulesSatisfied : Prop) : Prop :=
  injuryStillPreventsOriginalEmployment ∧ canPerformSuitableEmployment ∧
    firstSuchEmploymentAvailableAtEmployersEstablishment ∧ applicableCollectiveAgreementSeniorityRulesSatisfied

def section240_statutoryReturnPeriodYears (establishmentWorkerCountAtStartOfAbsence : Nat) : Nat :=
  if establishmentWorkerCountAtStartOfAbsence ≤ 20 then 1 else 2

def section240_withinReturnPeriod
    (withinStatutoryPeriod applicableAgreementProvidesBroaderRight beforeAgreementRightExpires : Prop) :
    Prop :=
  withinStatutoryPeriod ∨ (applicableAgreementProvidesBroaderRight ∧ beforeAgreementRightExpires)

def section240_sameDayMedicallyAdvisedReturnDoesNotInterrupt
    (returnedOnMedicalAdvice injuryRelatedHealthRequiredLeavingOnSameDay : Prop) : Prop :=
  returnedOnMedicalAdvice ∧ injuryRelatedHealthRequiredLeavingOnSameDay

inductive IncapacityProceedingForReturnClock where
  | section358Review | section359Proceeding | section360Proceeding

def section241_continuousAbsencePeriodSuspended (_source : IncapacityProceedingForReturnClock)
    (concernsInjuryRelatedInabilityWithEmployer finalDecisionFindsAbilityDuringPeriod : Prop) : Prop :=
  concernsInjuryRelatedInabilityWithEmployer ∧ finalDecisionFindsAbilityDuringPeriod

def section242_reinstatementPayAndBenefits (reinstatedInFormerOrEquivalentEmployment
    ratesAndConditionsAsIfWorkedThroughoutAbsence : Prop) : Prop :=
  reinstatedInFormerOrEquivalentEmployment → ratesAndConditionsAsIfWorkedThroughoutAbsence

def section242_suitableEmploymentPayAndBenefits (holdsSuitableEmployment
    payAndBenefitsOfThatEmploymentReflectAccruedSeniorityAndContinuousService : Prop) : Prop :=
  holdsSuitableEmployment → payAndBenefitsOfThatEmploymentReflectAccruedSeniorityAndContinuousService

def section243_injuryBasedHiringRefusalProhibited
    (refusesToHireBecauseOfEmploymentInjury workerAbleToDoContemplatedEmployment : Prop) : Prop :=
  refusesToHireBecauseOfEmploymentInjury ∧ workerAbleToDoContemplatedEmployment

def section247_constructionReturnDivisionApplies (employeeWithinChapterR20 worksOnConstructionSite :
    Prop) : Prop :=
  employeeWithinChapterR20 ∧ worksOnConstructionSite

def section248_constructionReinstatementRight
    (recoveredCapacityAfterEmploymentInjury sameEmployerAsAtManifestation
      hiringAndPlacementRegulationRequirementsMet withinSection240PeriodAsAffectedBy241 : Prop) :
    Prop :=
  recoveredCapacityAfterEmploymentInjury ∧ sameEmployerAsAtManifestation ∧
    hiringAndPlacementRegulationRequirementsMet ∧ withinSection240PeriodAsAffectedBy241

inductive ConstructionInjuryCertificate where
  | classificationA | apprentice

def section249_certificateRenewalProtection (_certificate : ConstructionInjuryCertificate)
    (heldRegulatedCertificateWhenInjured canAgainDoEmployment injuryCausedHoursShortfall : Prop) :
    Prop :=
  heldRegulatedCertificateWhenInjured ∧ canAgainDoEmployment ∧ injuryCausedHoursShortfall

def section249_constructionCommissionIssuanceDuty
    (renewalEntitled commissionConstructionDuQuebecIssuesCertificate : Prop) : Prop :=
  renewalEntitled → commissionConstructionDuQuebecIssuesCertificate

def section252_commissionExclusiveComplaintJurisdiction (complaintUnderSection32 : Prop) : Prop :=
  complaintUnderSection32

def section253_complaintRequirements (written copyTransmittedToEmployer : Prop)
    (daysFromKnowledgeOfActionSanctionOrMeasure : Nat) : Prop :=
  written ∧ copyTransmittedToEmployer ∧ daysFromKnowledgeOfActionSanctionOrMeasure ≤ 30

def section254_commissionMayReconcile (complaintUnderSection32 workerConsents : Prop) : Prop :=
  complaintUnderSection32 ∧ workerConsents

def section255_presumesInjuryOrExerciseOfRightCausedMeasure
    (coveredSanctionOrMeasureEstablishedToCommissionSatisfaction
      withinSixMonthsOfEmploymentInjury withinSixMonthsOfExerciseOfStatutoryRight : Prop) : Prop :=
  coveredSanctionOrMeasureEstablishedToCommissionSatisfaction ∧
    (withinSixMonthsOfEmploymentInjury ∨ withinSixMonthsOfExerciseOfStatutoryRight)

def section255_employerRebuttalBurden
    (presumptionApplies employerProvesOtherGoodAndSufficientReason : Prop) : Prop :=
  presumptionApplies → employerProvesOtherGoodAndSufficientReason

end QuebecLaw.IndustrialAccidents
