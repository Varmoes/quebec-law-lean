namespace QuebecLaw.IndustrialAccidents

/-- Section 156. The count is of distinct specialized contractors providing
    a detailed estimate containing the required information. -/
def adaptationCostsMeetDocumentationConditions
    (workerCoveredBySection153155Or155_1 requiredAuthorizationsAndPermitsProvided : Bool)
    (qualifyingContractorEstimates : Nat) : Bool :=
  workerCoveredBySection153155Or155_1 && requiredAuthorizationsAndPermitsProvided &&
    decide (2 ≤ qualifyingContractorEstimates)

/-- Section 157. -/
def commissionMustCoverSupplementalAdaptationInsuranceAndMaintenance
    (commissionAssumesAdaptationCost additionalCostArisesFromAdaptation : Bool) : Bool :=
  commissionAssumesAdaptationCost && additionalCostArisesFromAdaptation

/-- Section 158. -/
def homeAssistanceMayBeGranted
    (employmentInjuryCausedInabilityToCareForSelf injuryPreventsOrdinaryHouseholdTasksWithoutHelp
      assistanceNecessaryToRemainAtOrReturnHome : Bool) : Bool :=
  employmentInjuryCausedInabilityToCareForSelf && injuryPreventsOrdinaryHouseholdTasksWithoutHelp &&
    assistanceNecessaryToRemainAtOrReturnHome

/-- Section 159. A qualifying hire may be the worker's spouse. -/
def hiringCostWithinPersonalHomeAssistance
    (hiredToHelpWithPersonalCareAndOrdinaryHouseholdTasks : Bool) : Bool :=
  hiredToHelpWithPersonalCareAndOrdinaryHouseholdTasks

/-- Section 160. Compare the monthly amount in whole dollars to the statutory
    base ceiling. Later adjustment or indexation is outside this check. -/
def monthlyHomeAssistanceWithinBaseCeiling
    (standardsAndTablesApplied : Bool) (amountDollars : Nat) : Bool :=
  standardsAndTablesApplied && decide (amountDollars ≤ 800)

/-- Section 161. -/
def periodicHomeAssistanceReevaluationMeetsPurpose
    (accountsForChangesInHealthAndResultingNeeds : Bool) : Bool :=
  accountsForChangesInHealthAndResultingNeeds

inductive CoveredHomeAssistanceFacility where
  | healthAndSocialServicesGovernanceAct
  | inuitAndNaskapiHealthAndSocialServicesAct
  | creeHealthAndSocialServicesAct
  | other

/-- Section 162. The facility is maintained by an institution governed by the indicated Act. -/
def homeAssistancePaymentCeases
    (regainedSelfCare regainedAbilityToDoPreviouslyPreventedDomesticTasks
      lodgedOrHospitalized : Bool) (facility : CoveredHomeAssistanceFacility) : Bool :=
  regainedSelfCare || regainedAbilityToDoPreviouslyPreventedDomesticTasks ||
    (lodgedOrHospitalized && match facility with | .other => false | _ => true)

/-- Section 163. Payments recur every two weeks. -/
def homeAssistancePaymentIntervalWeeks : Nat := 2

def homeAssistanceChangeEffectiveOnDueDate
    (firstDueDateAfterAdjustmentOrCancellationEvent : Bool) : Bool :=
  firstDueDateAfterAdjustmentOrCancellationEvent

/-- Section 164. The Schedule V cap is supplied separately. -/
def childCareExpensesMayBeReimbursed
    (receivesHomeAssistance participatesInPersonalRehabilitation injuryRelatedCoveredHospitalization
      soleCustody spouseIllOrDisabledAndCannotCareForChildrenAtHome
      spouseMustAccompanyWorkerOrAttendHospitalization : Bool) : Bool :=
  (receivesHomeAssistance || participatesInPersonalRehabilitation || injuryRelatedCoveredHospitalization) &&
    (soleCustody || spouseIllOrDisabledAndCannotCareForChildrenAtHome ||
      spouseMustAccompanyWorkerOrAttendHospitalization)

def childCareReimbursementWithinScheduleV (incurred scheduleLimit : Nat) : Nat :=
  min incurred scheduleLimit

inductive ResidentialMaintenanceText where
  | french
  | english

/-- Section 165. French expressly requires permanent physical impairment. -/
def residentialMaintenanceExpensesWithinSection165
    (language : ResidentialMaintenanceText)
    (seriousPhysicalImpairmentFromEmploymentInjury permanentImpairment
      injuryPreventsOrdinaryMaintenance : Bool) (annualDollars : Nat) : Bool :=
  seriousPhysicalImpairmentFromEmploymentInjury && injuryPreventsOrdinaryMaintenance &&
    decide (annualDollars ≤ 1500) && match language with
    | .french => permanentImpairment
    | .english => true

inductive VocationalRehabilitationObjective where
  | previousEmployment
  | equivalentEmployment
  | suitableEmployment

/-- Section 166. Suitable employment is the fallback when the first objective is unattainable. -/
def vocationalRehabilitationObjectiveWithinSection166
    (objective : VocationalRehabilitationObjective) (reinstatementInOriginalOrEquivalentAttainable :
      Bool) : Bool :=
  match objective with
  | .suitableEmployment => !reinstatementInOriginalOrEquivalentAttainable
  | _ => true

inductive VocationalRehabilitationMeasure where
  | refresher
  | vocationalPotentialEvaluation
  | vocationalTraining
  | jobSearchSupportAndAssistance
  | employerSubsidyForHiringWorkerWithPermanentImpairment
  | workstationAdaptation
  | employmentMarketExplorationOrRelocationCosts
  | workerSubsidy
  | progressiveReturn
  | otherPrescribedMeasure (regulatoryCasesAndConditionsMet : Bool)

/-- Section 167. The categories themselves encode their statutory purpose. -/
def VocationalRehabilitationMeasure.permittedCategory : VocationalRehabilitationMeasure → Bool
  | .otherPrescribedMeasure meets => meets
  | _ => true

/-- Section 167.1. When a pre-injury determination excludes one employment,
    compare another usually held employment or one previously assessed as within capacity. -/
def alternativeEmploymentCapacityBasisMeetsSection167_1
    (priorEmploymentExcludedByPreInjuryDecision otherEmploymentUsuallyHeld
      commissionPreviouslyFoundCapacityForAlternative : Bool) : Bool :=
  priorEmploymentExcludedByPreInjuryDecision &&
    (otherEmploymentUsuallyHeld || commissionPreviouslyFoundCapacityForAlternative)

inductive ReturnToWorkCapacity where
  | originalEmployment
  | equivalentEmployment
  | suitableEmploymentAvailableWithEmployer
  | noneEstablished
  deriving DecidableEq

/-- Section 167.2. Permanent impairment is not a prerequisite. -/
def commissionMayProvideProgressiveReturn
    (capacity : ReturnToWorkCapacity) (employmentInjury absencePeriodOrSituationWarrants : Bool) :
    Bool :=
  capacity != .noneEstablished && employmentInjury && absencePeriodOrSituationWarrants

def progressiveReturnEmployerSupportMeetsSection167_2
    (commissionProvidesProgressiveReturn employerSelectedSection180Option regulatoryRulesMet : Bool)
    (supportWeeks : Nat) : Bool :=
  commissionProvidesProgressiveReturn && employerSelectedSection180Option && regulatoryRulesMet &&
    decide (supportWeeks ≤ 8)

inductive RefresherProgramLocation where
  | educationalInstitution
  | industrialEstablishment

/-- Section 168. Use a Québec location as far as possible. -/
def workerMayTakeEmploymentInjuryRefresherProgram
    (_location : RefresherProgramLocation)
    (injuryCausedNeedToUpdateKnowledgeForOriginalOrEquivalentWork
      offeredInQuebec quebecOfferingFeasible : Bool) : Bool :=
  injuryCausedNeedToUpdateKnowledgeForOriginalOrEquivalentWork &&
    (offeredInQuebec || !quebecOfferingFeasible)

/-- Section 169. The notice concerns a measure that may restore original or equivalent capacity. -/
def commissionMustNotifyWorkerAndEmployerOfRestorativeMeasure
    (functionalLimitationFromInjuryPreventsFormerWork restorativeMeasureExists : Bool) : Bool :=
  functionalLimitationFromInjuryPreventsFormerWork && restorativeMeasureExists

def restorativeProgramWorkflowMeetsSection169
    (commissionPreparesAndImplements withWorkerAndEmployerCollaboration
      workerNotifiesEmployerOfRestoredCapacityOnCompletion : Bool) : Bool :=
  commissionPreparesAndImplements && withWorkerAndEmployerCollaboration &&
    workerNotifiesEmployerOfRestoredCapacityOnCompletion

/-- Section 170. -/
def commissionMustAssessSuitableEmploymentWithEmployer
    (noRehabilitationMeasureCanRestoreOriginalOrEquivalentCapacity : Bool) : Bool :=
  noRehabilitationMeasureCanRestoreOriginalOrEquivalentCapacity

def commissionMustNotifyOfSuitableEmploymentRehabilitationMeasure
    (noRestorativeMeasureForOriginalOrEquivalentWork suitableEmploymentAvailable
      measureMayEnableSuitableEmployment : Bool) : Bool :=
  noRestorativeMeasureForOriginalOrEquivalentWork && suitableEmploymentAvailable &&
    measureMayEnableSuitableEmployment

def suitableEmploymentProgramWorkflowMeetsSection170
    (commissionPreparesAndImplements workerAndEmployerCollaboration
      workerNotifiesEmployerOfCapacityOnCompletion : Bool) : Bool :=
  commissionPreparesAndImplements && workerAndEmployerCollaboration &&
    workerNotifiesEmployerOfCapacityOnCompletion

def suitableEmploymentProgramMayIncludeAdditionalWorkAdaptations
    (adjustedTasksScheduleOrOrganization preservesNatureOfEmployment : Bool) : Bool :=
  adjustedTasksScheduleOrOrganization && preservesNatureOfEmployment

inductive ReturnToWorkInformationHolder where
  | employer
  | healthAndSafetyRepresentative
  | workersUnionRepresentative
  | otherUnionRepresentativeAtEmployer
  | other

/-- Section 170.1. Expiry of the return-to-work period does not preclude the request. -/
def commissionMayRequireReturnToWorkInformation
    (holder : ReturnToWorkInformationHolder) (necessaryForCapacityOrAvailabilityDetermination :
      Bool) : Bool :=
  necessaryForCapacityOrAvailabilityDetermination && match holder with
    | .other => false
    | _ => true

def employerMustGiveCommissionWorkstationAccess
    (accessSupportsCapacityOrAvailabilityDecision : Bool) : Bool :=
  accessSupportsCapacityOrAvailabilityDecision

/-- Section 170.2. -/
def employerMustCooperateInImplementingRehabilitationMeasures
    (measuresMustBeImplementedAtEstablishment employerProvedUndueHardship : Bool) : Bool :=
  measuresMustBeImplementedAtEstablishment && !employerProvedUndueHardship

inductive ReturnToWorkReinstatementEffect where
  | deemedAbleFromCapacityDate
  | rebuttablyPresumedAble
  | noEffectEstablished
  deriving DecidableEq

/-- Section 170.3 distinguishes deeming before expiry from the rebuttable presumption after it. -/
def employerReinstatementEffect
    (capacity : ReturnToWorkCapacity) (capacityAroseBeforeExpiry capacityAroseAfterExpiry
      employerProvedUndueHardship : Bool) : ReturnToWorkReinstatementEffect :=
  if capacity == .noneEstablished then .noEffectEstablished
  else if capacityAroseBeforeExpiry then .deemedAbleFromCapacityDate
  else if capacityAroseAfterExpiry && !employerProvedUndueHardship then .rebuttablyPresumedAble
  else .noEffectEstablished

/-- Section 170.4. The employer must be given a chance to remedy, make observations
    or supply documents before an order. -/
def commissionMayOrderReturnToWorkAdministrativePenalty
    (refusedSection170_1Or2Obligation refusedReinstatementDespiteCapacityDecision
      writtenIntentionAndAllegedDefaultNotice : Bool) (daysAllowed : Nat) : Bool :=
  (refusedSection170_1Or2Obligation || refusedReinstatementDespiteCapacityDecision) &&
    writtenIntentionAndAllegedDefaultNotice && decide (10 ≤ daysAllowed)

def returnToWorkAdministrativePenaltyAmount
    (potentialBenefitsDuringDefault annualIncomeReplacementIndemnity : Nat) : Nat :=
  min potentialBenefitsDuringDefault annualIncomeReplacementIndemnity

end QuebecLaw.IndustrialAccidents
