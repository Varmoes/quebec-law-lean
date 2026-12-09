namespace QuebecLaw.IndustrialAccidents

def section171VocationalEvaluationAvailable
    (noRehabilitationEnablesFormerOrEquivalentEmployment noSuitableVacancyWithEmployer : Bool) :
    Bool :=
  noRehabilitationEnablesFormerOrEquivalentEmployment && noSuitableVacancyWithEmployer

structure VocationalEvaluationFactors where
  formalTrainingConsidered : Bool
  workExperienceConsidered : Bool
  functionalAptitudesConsidered : Bool
  labourMarketConsidered : Bool

def section171MainEvaluationFactorsConsidered (facts : VocationalEvaluationFactors) : Bool :=
  facts.formalTrainingConsidered && facts.workExperienceConsidered &&
    facts.functionalAptitudesConsidered && facts.labourMarketConsidered

inductive VocationalTrainingLocation where
  | educationalInstitution
  | industrialEstablishment

def section172TrainingAvailable
    (unableToResumeEmploymentBecauseOfInjury aimedAtSkillsForSuitableEmployment : Bool) : Bool :=
  unableToResumeEmploymentBecauseOfInjury && aimedAtSkillsForSuitableEmployment

def section172TrainingLocationComplies (_location : VocationalTrainingLocation)
    (inQuebec feasibleInQuebec : Bool) : Bool :=
  inQuebec || !feasibleInQuebec

inductive JobSearchSupportSituation where
  | suitableEmploymentUnavailable (unableToDoFormerWorkDueToInjury ableToDoSuitableWork : Bool)
  | ableToResumeAfterReturnPeriod
      (ableToResumeAfterPeriodExpired employerDidNotReinstateInSameOrEquivalentWork : Bool)

def section173JobSearchSupportRequired (employmentInjury : Bool)
    (situation : JobSearchSupportSituation) : Bool :=
  employmentInjury &&
    match situation with
    | .suitableEmploymentUnavailable unable able => unable && able
    | .ableToResumeAfterReturnPeriod able noReinstatement => able && noReinstatement

def section174JobSearchSupportRequirements
    (advisedOnApplications informedOfLabourMarket specializedAssistanceNeeded
      directedToAppropriateSpecializedServices : Bool) : Bool :=
  advisedOnApplications && informedOfLabourMarket &&
    (!specializedAssistanceNeeded || directedToAppropriateSpecializedServices)

inductive HiringSubsidyPurpose where
  | readjustmentToEmployment
  | adaptationToNewEmployment
  | acquisitionOfNewVocationalQualifications

def section175HiringSubsidyAvailable (_purpose : HiringSubsidyPurpose)
    (employerHiredWorkerWithEmploymentInjury commissionConditionsSatisfied
      conditionsPublishedInGazetteAtLeastThirtyDaysBeforeApplication
      limitedToPeriodUnableToMeetNormalRequirements durationNoMoreThanOneYear : Bool) : Bool :=
  employerHiredWorkerWithEmploymentInjury && commissionConditionsSatisfied &&
    conditionsPublishedInGazetteAtLeastThirtyDaysBeforeApplication &&
    limitedToPeriodUnableToMeetNormalRequirements && durationNoMoreThanOneYear

inductive WorkstationAdaptationExpense where
  | purchaseOfRequiredMaterialsOrEquipment
  | installationOfRequiredMaterialsOrEquipment

def section176AdaptationReimbursementAvailable (_expense : WorkstationAdaptationExpense)
    (permanentPhysicalImpairmentFromEmploymentInjury
      adaptationEnablesRegularEquivalentOrSuitableWork claimantIncurredCostWithPriorAuthorization :
      Bool) : Bool :=
  permanentPhysicalImpairmentFromEmploymentInjury &&
    adaptationEnablesRegularEquivalentOrSuitableWork && claimantIncurredCostWithPriorAuthorization

/-- Distances use metres so the model can exercise the 50 km boundaries
without truncating fractional kilometres. -/
def section177ExplorationEligible (suitableOrFormerWorkAvailableWithinFiftyKm : Bool)
    (distanceFromCurrentResidenceMetres : Nat) : Bool :=
  !suitableOrFormerWorkAvailableWithinFiftyKm && decide (50000 < distanceFromCurrentResidenceMetres)

def section177MoveEligible
    (jobFromOldResidence residencesApart newResidenceFromJob : Nat) : Bool :=
  decide (50000 < jobFromOldResidence ∧ 50000 ≤ residencesApart ∧ newResidenceFromJob < 50000)

def section177ReimbursementRequirements (ableToResumeFormerOrSuitableWork qualifyingCostIncurred
    estimatesDetailedAndMeetCommissionRequirements : Bool) (numberOfEstimates : Nat) : Bool :=
  ableToResumeFormerOrSuitableWork && qualifyingCostIncurred &&
    estimatesDetailedAndMeetCommissionRequirements && decide (2 ≤ numberOfEstimates)

/-- Amounts use cents. The common ceiling applies to the reimbursable costs
across both exploration and moving. -/
def section177ReimbursementWithinCeiling (reimbursementCents : Nat) : Bool :=
  decide (reimbursementCents ≤ 300000)

def section178EnterpriseSubsidyAvailable
    (remainsUnableToDoFormerWorkBecauseOfInjury planProvidesSuitableWork
      conformingStudyConfirmsFeasibilityAndMidtermProfitability workerShowsCapacityToOperate :
      Bool) (subsidy maximumYearlyInsurableEarnings : Nat) : Bool :=
  remainsUnableToDoFormerWorkBecauseOfInjury && planProvidesSuitableWork &&
    conformingStudyConfirmsFeasibilityAndMidtermProfitability && workerShowsCapacityToOperate &&
    decide (subsidy ≤ maximumYearlyInsurableEarnings)

def section178StudyExpenseReimbursementRequired (planAccepted workerIncurredStudyExpense : Bool) :
    Bool :=
  planAccepted && workerIncurredStudyExpense

structure TemporaryAssignmentHealthOpinion where
  workerReasonablyFitForWork : Bool
  workDoesNotEndangerHealthSafetyOrIntegrityGivenInjury : Bool
  workBenefitsRehabilitation : Bool
  favourableOpinionRecordedByTreatingProfessionalOnPrescribedForm : Bool

def section179TemporaryAssignmentAvailable
    (injuredWorkerStillUnableToResumeFormerOrCarryOnSuitableEmployment : Bool)
    (facts : TemporaryAssignmentHealthOpinion) : Bool :=
  injuredWorkerStillUnableToResumeFormerOrCarryOnSuitableEmployment &&
    facts.workerReasonablyFitForWork && facts.workDoesNotEndangerHealthSafetyOrIntegrityGivenInjury &&
    facts.workBenefitsRehabilitation && facts.favourableOpinionRecordedByTreatingProfessionalOnPrescribedForm

def section179FormRequirements
    (prescribedForm limitationsFindingsRecorded employerSentOnObtainingOpinion
      _opinionFavourable : Bool) : Bool :=
  prescribedForm && limitationsFindingsRecorded && employerSentOnObtainingOpinion

def section179WorkerMayChallengeFavourableOpinion
    (workerDisagreesWithFavourableOpinion : Bool) : Bool :=
  workerDisagreesWithFavourableOpinion

def section179WorkerNeedNotPerformPendingFinalConfirmation
    (workerUsedStatutoryChallengeRoute opinionConfirmedByFinalDecision : Bool) : Bool :=
  workerUsedStatutoryChallengeRoute && !opinionConfirmedByFinalDecision

inductive ReducedHoursPayOption where
  | ordinaryWagesAndBenefits
  | ordinaryWagesAndBenefitsForAssignedHoursOnly
  deriving DecidableEq

def section180EmployerUsesReducedHoursOption (assignmentInvolvesFewerHours : Bool)
    (optionRecordedOnTemporaryAssignmentForm : Option ReducedHoursPayOption) : Bool :=
  assignmentInvolvesFewerHours && optionRecordedOnTemporaryAssignmentForm.isSome

def section180OrdinaryPayAndBenefitsRequired (workerPerformsTemporaryAssignment fewerHours : Bool) :
    Bool :=
  workerPerformsTemporaryAssignment && !fewerHours

def section180OptionChangeAvailable (writtenRequestToCommission alreadyChangedThisAssignment : Bool) :
    Bool :=
  writtenRequestToCommission && !alreadyChangedThisAssignment

def section180OptionChangeEffectiveDay (applicationDay : Nat) : Nat :=
  applicationDay

def section180EmployerReimbursementRequestTimely (daysAfterPayPeriod : Nat)
    (extensionGrantedOnProofEmployerUnableToAct : Bool) : Bool :=
  decide (daysAfterPayPeriod ≤ 90) || extensionGrantedOnProofEmployerUnableToAct

def section180EmployerReimbursement (netPaidForUnworkedHours indemnityWithoutAssignment : Nat) :
    Nat :=
  min netPaidForUnworkedHours indemnityWithoutAssignment

def section180WorkerSupplement (indemnityWithoutAssignment netEmployerPayForAssignedWork : Nat) :
    Nat :=
  indemnityWithoutAssignment - netEmployerPayForAssignedWork

def section180NetPay (grossPay section62Paragraphs1Through4Deductions
    otherMandatoryDeductions : Nat) : Nat :=
  grossPay - (section62Paragraphs1Through4Deductions + otherMandatoryDeductions)

inductive TemporaryAssignmentCommissionPaymentKind where
  | incomeReplacementIndemnity
  | rehabilitationBenefit
  deriving DecidableEq

def section180CommissionPaymentKind (paidUnderSection167_2 : Bool) :
    TemporaryAssignmentCommissionPaymentKind :=
  if paidUnderSection167_2 then .rehabilitationBenefit else .incomeReplacementIndemnity

def section180_1MedicalEvaluationOrContestationExcluded
    (informationFromTreatingProfessionalDuringAssignment section179FinalParagraphApplies : Bool) :
    Bool :=
  informationFromTreatingProfessionalDuringAssignment && !section179FinalParagraphApplies

def section181CommissionBearsRehabilitationCost
    (appropriateMeans attainsObjective mostEconomicalAmongAppropriateMeans : Bool) : Bool :=
  appropriateMeans && attainsObjective && mostEconomicalAmongAppropriateMeans

inductive RehabilitationProfessionalServiceRoute where
  | commissionProvidesServices
  | directsWorkerToAppropriatePersonsOrServices

def section182ServiceDeliveryRecognized (_route : RehabilitationProfessionalServiceRoute)
    (servicesProvidedForByMeasureOrPersonalProgram : Bool) : Bool :=
  servicesProvidedForByMeasureOrPersonalProgram

def section182_1CooperationAgreementRequirements
    (commissionAndResponsibleMinisterConcludedAgreement coversPublicEmploymentServicesForReturnToWork
      specifiesNecessaryInformationSharing termsComplyWithAccessAndPrivacyAct : Bool) : Bool :=
  commissionAndResponsibleMinisterConcludedAgreement && coversPublicEmploymentServicesForReturnToWork &&
    specifiesNecessaryInformationSharing && termsComplyWithAccessAndPrivacyAct

inductive RehabilitationSanction where
  | suspendInWholeOrPart
  | terminateInWholeOrPart

def section183SanctionMayBeApplied (_sanction : RehabilitationSanction)
    (workerOmittedOrRefusedRehabilitationMeasure priorNoticeWarnedOfSanction : Bool)
    (wholeDaysNotice : Nat) : Bool :=
  workerOmittedOrRefusedRehabilitationMeasure && priorNoticeWarnedOfSanction &&
    decide (5 ≤ wholeDaysNotice)

end QuebecLaw.IndustrialAccidents
