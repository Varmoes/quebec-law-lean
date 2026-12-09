namespace QuebecLaw.IndustrialAccidents

/-- A-3.001, s. 297. -/
def assessmentClassificationUnitsDutyMet
    (determinedByAnnualRegulation unitsGroupedBySector : Bool) : Bool :=
  determinedByAnnualRegulation && unitsGroupedBySector

/-- A-3.001, s. 298. -/
def employerAssessmentClassificationCompliant
    (numberOfUnits : Nat) (classificationFollowsRegulation : Bool) : Bool :=
  (1 ≤ numberOfUnits) && classificationFollowsRegulation

/-- A-3.001, s. 303. A written classification notice is a Commission decision. -/
def employerClassificationNoticeConstitutesDecision
    (commissionNotifiedEmployerOfClassificationInWriting : Bool) : Bool :=
  commissionNotifiedEmployerOfClassificationInWriting

/-- A-3.001, s. 304. -/
def unitAssessmentRateDeterminationCompliant
    (fixedAnnuallyByRegulation reflectsChosenFinancingMethod actuarialValuationCompletedFirst :
      Bool) : Bool :=
  fixedAnnuallyByRegulation && reflectsChosenFinancingMethod && actuarialValuationCompletedFirst

/-- A-3.001, s. 304.1. Eligibility is for the relevant assessment year. -/
def personalizedAssessmentRateRequired
    (unitApplicableToEmployer annualRegulatoryEligibilityMet : Bool) : Bool :=
  unitApplicableToEmployer && annualRegulatoryEligibilityMet

def assessmentExperienceRatioDeterminationCompliant (fixedAnnuallyByRegulation : Bool) : Bool :=
  fixedAnnuallyByRegulation

inductive IndustrialAssessmentRateBasis where
  | unitRate | personalizedRate
  deriving DecidableEq, Repr

/-- A-3.001, s. 305. -/
def annualIndustrialAssessmentRateBasis (personalizedRateApplies : Bool) :
    IndustrialAssessmentRateBasis :=
  if personalizedRateApplies then .personalizedRate else .unitRate

def alternativeIndustrialAssessmentScheduleAuthorized
    (commissionAndEmployerAgree : Bool) (assessmentsPerYear : Nat) : Bool :=
  commissionAndEmployerAgree && (1 < assessmentsPerYear)

/-- A-3.001, s. 306. The ordinary assessment uses the employer's s. 291 wage declaration. -/
def assessmentUsesOrdinaryDeclaredWageBasis (wagesDeclaredInAccordanceWith291 : Bool) : Bool :=
  wagesDeclaredInAccordanceWith291

/-- A-3.001, s. 307. Missing or late information and facial inaccuracy are independent grounds. -/
def commissionMayDetermineAssessmentDiscretionarily
    (requiredSection290Or291NoticeOrInformationMissingByDeadline informationFaciallyInaccurate :
      Bool) : Bool :=
  requiredSection290Or291NoticeOrInformationMissingByDeadline || informationFaciallyInaccurate

/-- A-3.001, s. 308. -/
def employerRemainsLiableForMissedAnnualAssessment
    (shouldHaveBeenAssessed notAssessedForYear : Bool) : Bool :=
  shouldHaveBeenAssessed && notAssessedForYear

inductive SpecialAssessmentEmployer where
  | independentOperatorUnder9 | volunteerWorker | governmentForPersonUnder11Or12
  | otherAuthorityUnder12 | studentUnder10 | municipalFireSafetyAuthorityUnder12_0_1
  | confinedPersonUnder12_1
  deriving DecidableEq, Repr

inductive SpecialAssessmentBasis where
  | labourCostShareOfAgreedPrice | minimumWageOnDecember31OfRelevantYear | commissionDeterminedLumpSum
  deriving DecidableEq, Repr

/-- A-3.001, s. 310. The relevant year is the year the work, activity or assistance occurred. -/
def specialAssessmentBasis : SpecialAssessmentEmployer → SpecialAssessmentBasis
  | .independentOperatorUnder9 => .labourCostShareOfAgreedPrice
  | .studentUnder10 => .commissionDeterminedLumpSum
  | .volunteerWorker | .governmentForPersonUnder11Or12 | .otherAuthorityUnder12 |
    .municipalFireSafetyAuthorityUnder12_0_1 | .confinedPersonUnder12_1 =>
    .minimumWageOnDecember31OfRelevantYear

/-- A-3.001, s. 311. A disaster measure affects all units or all employers. -/
def disasterAssessmentMeasureAuthorized
    (disasterCausedDeficit rateIncreaseForAllUnitsOrSupplementForAllEmployers : Bool) : Bool :=
  disasterCausedDeficit && rateIncreaseForAllUnitsOrSupplementForAllEmployers

def disasterSupplementTreatedAsRegularAssessment (supplementUnder311 : Bool) : Bool :=
  supplementUnder311

inductive AssessmentReservePurpose where
  | overlyLargeUnitRateIncrease | occupationalDisease | preventiveReassignmentUnderS2_1Section32
  | employersFailureToPayAssessment | other
  deriving DecidableEq, Repr

/-- A-3.001, s. 312. The Commission selects a fair allocation of the rate increase
or additional assessment for a reserve covering a listed purpose. -/
def assessmentReserveMeasureAuthorized (purpose : AssessmentReservePurpose)
    (commissionConsidersAllocationFair : Bool) : Bool :=
  purpose != .other && commissionConsidersAllocationFair

/-- A-3.001, s. 312.1. -/
def sectorAssociationSubsidyRateIncreaseAuthorized
    (sectorAssociationEstablishedUnderS2_1 subsidyCostExcludedFromSection304Rates
      rateIncreaseImposedByRegulation : Bool) : Bool :=
  sectorAssociationEstablishedUnderS2_1 && subsidyCostExcludedFromSection304Rates &&
    rateIncreaseImposedByRegulation

/-- A-3.001, s. 313. -/
def employerRecordManagementAdditionAuthorized
    (recordManagementCostUnfundedBy304And304_1 amountDeterminedByRegulation : Bool) : Bool :=
  recordManagementCostUnfundedBy304And304_1 && amountDeterminedByRegulation

/-- A-3.001, s. 314. -/
def employerRetrospectiveAssessmentAdjustmentRequired
    (meetsRegulatoryConditionsForAssessmentYear : Bool) : Bool :=
  meetsRegulatoryConditionsForAssessmentYear

def retrospectiveAssessmentAdjustmentInputsCompliant
    (prescribedElementsConsidered employerAssumptionOfBenefitCostsAccountedFor : Bool) : Bool :=
  prescribedElementsConsidered && employerAssumptionOfBenefitCostsAccountedFor

def finalAdjustmentInsurancePremiumDeterminationCompliant
    (annualRegulation actuarialValuationCompletedFirst : Bool) : Bool :=
  annualRegulation && actuarialValuationCompletedFirst

inductive RetrospectiveAssessmentSettlement where
  | commissionPaysEmployerLumpSum (amount : Nat)
  | employerPaysCommissionUnderDivisionV (amount : Nat)
  | noPayment
  deriving DecidableEq, Repr

/-- A-3.001, s. 314.2. The sign is from the employer's perspective. -/
def retrospectiveAssessmentSettlement (netAmountOwedToEmployer : Int) :
    RetrospectiveAssessmentSettlement :=
  if netAmountOwedToEmployer > 0 then
    .commissionPaysEmployerLumpSum netAmountOwedToEmployer.natAbs
  else if netAmountOwedToEmployer < 0 then
    .employerPaysCommissionUnderDivisionV netAmountOwedToEmployer.natAbs
  else .noPayment

/-- A-3.001, s. 314.3. The prescribed special procedure, if any, applies to
assessment reflecting the worker risk after the transaction. -/
def transactionExperienceAssessmentAuthorized
    (transactionDefinedByRegulation prescribedCaseAndConditionsMet
      experienceReflectsPostTransactionWorkerRisk applicableSpecialProcedureFollowed : Bool) :
    Bool :=
  transactionDefinedByRegulation && prescribedCaseAndConditionsMet &&
    experienceReflectsPostTransactionWorkerRisk && applicableSpecialProcedureFollowed

/-- A-3.001, s. 314.4. The notification duty follows the qualifying transaction. -/
def employerMustNotifyCommissionOfAssessmentTransaction
    (employerInvolvedInSection314_3Transaction : Bool) : Bool :=
  employerInvolvedInSection314_3Transaction

def employerAssessmentTransactionNoticeCompliant
    (commissionInformedAsRegulatoryStandardsPrescribe : Bool) : Bool :=
  commissionInformedAsRegulatoryStandardsPrescribe

end QuebecLaw.IndustrialAccidents
