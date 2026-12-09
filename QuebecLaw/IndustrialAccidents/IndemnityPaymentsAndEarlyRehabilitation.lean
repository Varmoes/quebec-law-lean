namespace QuebecLaw.IndustrialAccidents

inductive Section132Cessation where
  | notificationDate (day : Nat)
  | underSection48
  | neitherTriggerRecorded
  deriving Repr, DecidableEq

/-- Dates are chronological day numbers. The consolidation-report date is
the date of receipt, once its substantive conditions have been established. -/
def section132Cessation (informedOfReturnToSameOrEquivalentJob
    receivedQualifyingConsolidationReport : Option Nat)
    (returnToWorkPeriodExpiredAtConsolidation : Bool) : Section132Cessation :=
  if returnToWorkPeriodExpiredAtConsolidation then .underSection48
  else
    match informedOfReturnToSameOrEquivalentJob, receivedQualifyingConsolidationReport with
    | some a, some b => .notificationDate (min a b)
    | some day, none | none, some day => .notificationDate day
    | none, none => .neitherTriggerRecorded

def section132ReportQualifies (receivedFromHealthProfessionalInCharge
    statesConsolidationDateAndNoResultingFunctionalLimitation
    noRehabilitationNeededForSameOrEquivalentEmployment : Bool) : Bool :=
  receivedFromHealthProfessionalInCharge && statesConsolidationDateAndNoResultingFunctionalLimitation &&
    noRehabilitationNeededForSameOrEquivalentEmployment

def section133IncomeReplacementRecovery (workerInformedOfConsolidationAndNoFunctionalLimitation
    failedToInformEmployerImmediatelyUnder274 : Bool)
    (amountReceivedWithoutEntitlementSinceConsolidation : Amount) : Option Amount :=
  if workerInformedOfConsolidationAndNoFunctionalLimitation && failedToInformEmployerImmediatelyUnder274
    then some amountReceivedWithoutEntitlementSinceConsolidation else none

def section134OrdinaryPaymentDate (finalityDate endOfSection101PaymentPeriod : Nat) : Nat :=
  max finalityDate endOfSection101PaymentPeriod

def section134EarlierPaymentAvailable (beforeEndOfSection101PaymentPeriod decisionFinal
    commissionConsidersUsefulForSpousesRehabilitation : Bool) : Bool :=
  beforeEndOfSection101PaymentPeriod && decisionFinal &&
    commissionConsidersUsefulForSpousesRehabilitation

structure Section135InterestTerms (Date Rate : Type) where
  accruesFrom : Date
  regulatedRate : Rate
  capitalizedDaily : Bool
  formsPartOfCompensation : Bool
  deriving Repr, DecidableEq

def section135DeathCompensationInterestTerms (dateOfDeath : Date) (regulatedRate : Rate) :
    Section135InterestTerms Date Rate :=
  ⟨dateOfDeath, regulatedRate, true, true⟩

/-- Months use a sequential ordinal, including across calendar-year boundaries. -/
def section136Section101CeasesInMonth (entitledSpouseDeathMonth : Nat) : Nat :=
  entitledSpouseDeathMonth + 1

def section137PayCustodian (hasCustodyOfEntitledChild : Bool) : Bool :=
  hasCustodyOfEntitledChild

def section137Section102FirstParagraphCeasesInMonth (monthOfChildDeathOrMajority : Nat) :
    Nat :=
  monthOfChildDeathOrMajority + 1

inductive SchoolBenefitTiming (Date : Type) where
  | withinSchoolTerm (schoolTermEnd : Date)
  | betweenSchoolTerms (endOfThreeMonthsAfterEvent : Date)
  deriving Repr, DecidableEq

def section138Section102SecondParagraphPaymentDate : SchoolBenefitTiming Date → Date
  | .withinSchoolTerm termEnd | .betweenSchoolTerms termEnd => termEnd

inductive Section139Benefit where
  | section101_1AdultChildInFullTimeEducation
  | section104
  deriving Repr, DecidableEq

def section139PaymentDate (_benefit : Section139Benefit)
    (timingRelativeToWorkersDeath : SchoolBenefitTiming Date) : Date :=
  section138Section102SecondParagraphPaymentDate timingRelativeToWorkersDeath

def section140PaymentCondition (decisionFinal certificateFromEducationalInstitutionReceived
    certifiesFullTimeRegistrationAndRegularAttendanceForRelevantTerm : Bool) : Bool :=
  decisionFinal && certificateFromEducationalInstitutionReceived &&
    certifiesFullTimeRegistrationAndRegularAttendanceForRelevantTerm

inductive Section141PaymentRecipient (Person : Type) where
  | tutor (person : Person)
  | mandatary (person : Person)
  | commissionDesigneeWithTutorsPowersAndDuties (person : Person)
  deriving Repr, DecidableEq

inductive Section141ExistingRepresentative (Person : Type) where
  | tutor (person : Person)
  | mandatary (person : Person)
  deriving Repr, DecidableEq

def section141Recipient (beneficiaryLegallyIncapable : Bool)
    (tutorOrMandatary : Option (Section141ExistingRepresentative Person))
    (commissionDesignee : Option Person) :
    Option (Section141PaymentRecipient Person) :=
  if !beneficiaryLegallyIncapable then none
  else
    match tutorOrMandatary with
    | some (.mandatary person) => some (.mandatary person)
    | some (.tutor person) => some (.tutor person)
    | none => commissionDesignee.map .commissionDesigneeWithTutorsPowersAndDuties

def section141PublicCuratorMustBeNotified : Section141PaymentRecipient Person → Bool
  | .mandatary _ => false
  | _ => true

inductive Section142WorkerGround where
  | impedesOrFailsMedicalExam (usuallyEntailsSeriousDangerAccordingToTreatingProfessional : Bool)
  | actPreventsOrDelaysCure (qualifyingProfessionalOpinion : Bool)
  | failsTreatment (qualifyingNonSurgicalTreatmentDeemedNecessary : Bool)
  | failsRehabilitationMeasureOrPlan
  | failsRequiredTemporaryAssignmentUnder179 (employerPaysOrOffers180WagesAndBenefits : Bool)
  | failsNoticeToEmployerUnder274
  deriving Repr, DecidableEq

inductive Section142Ground where
  | beneficiarySuppliesInaccurateInformation
  | beneficiaryFailsToProvideRequiredInformationOrAuthorization
  | workerConduct (withoutValidReason : Bool) (conduct : Section142WorkerGround)
  deriving Repr, DecidableEq

def section142MayReduceOrSuspend : Section142Ground → Bool
  | .beneficiarySuppliesInaccurateInformation
  | .beneficiaryFailsToProvideRequiredInformationOrAuthorization => true
  | .workerConduct withoutValidReason conduct =>
      withoutValidReason &&
        match conduct with
        | .impedesOrFailsMedicalExam danger => !danger
        | .actPreventsOrDelaysCure qualifying
        | .failsTreatment qualifying
        | .failsRequiredTemporaryAssignmentUnder179 qualifying => qualifying
        | .failsRehabilitationMeasureOrPlan | .failsNoticeToEmployerUnder274 => true

def section143RetroactivePaymentFrom (groundForReductionOrSuspensionNoLongerExists : Bool)
    (dateReducedOrSuspended : Date) : Option Date :=
  if groundForReductionOrSuspensionNoLongerExists then some dateReducedOrSuspended else none

def section144IndemnityUnassignableAndNontaxable (indemnityUnderAct : Bool) : Bool :=
  indemnityUnderAct

def section144SeizurePermitted (incomeReplacementIndemnity alimentaryDebt : Bool)
    (indemnityAmount proposedSeizureAmount : Nat) : Bool :=
  incomeReplacementIndemnity && alimentaryDebt && decide (2 * proposedSeizureAmount ≤ indemnityAmount)

inductive Section144Deduction where
  | repayableAssistanceUnderA_13_1_1Section90 (ministerRequested : Bool)
  | recoverableQuebecPensionPlanDisabilityOrRetirementPension (retraiteQuebecRequested
      fromIncomeReplacementIndemnity : Bool)
  deriving Repr, DecidableEq

inductive Section144Recipient where
  | employmentAndSocialSolidarityMinister
  | retraiteQuebec
  deriving Repr, DecidableEq

def section144DeductionRecipient : Section144Deduction → Option Section144Recipient
  | .repayableAssistanceUnderA_13_1_1Section90 true => some .employmentAndSocialSolidarityMinister
  | .recoverableQuebecPensionPlanDisabilityOrRetirementPension true true => some .retraiteQuebec
  | _ => none

inductive Section144_1Order where
  | labourStandardsAct123_15
  | collectiveAgreementOrderOnSameMatter
  deriving Repr, DecidableEq

def section144_1Paragraph2DeductionRemittedToPayingEmployer (_order : Section144_1Order)
    (coversSamePeriodAsIncomeReplacementIndemnity : Bool) (amountWorkerReceived : Amount) :
    Option Amount :=
  if coversSamePeriodAsIncomeReplacementIndemnity then some amountWorkerReceived else none

def section144_1Paragraph6EmployerReimbursement (_order : Section144_1Order)
    (amountEmployerPaid expensesEmployeeEntitledToUnderAct : Nat) : Nat :=
  min amountEmployerPaid expensesEmployeeEntitledToUnderAct

def section145EarlyReintegrationMeasureAvailable (employmentInjuryClaimAccepted
    beforeConsolidation adaptedToHealthAndFavoursReintegration chapterAndRegulationConditionsMet :
    Bool) : Bool :=
  employmentInjuryClaimAccepted && beforeConsolidation && adaptedToHealthAndFavoursReintegration &&
    chapterAndRegulationConditionsMet

def section145WorkplaceReinstatementMeasuresAvailable (eligibleEarlyMeasure
    collaborationWithWorkerAndEmployer : Bool) : Bool :=
  eligibleEarlyMeasure && collaborationWithWorkerAndEmployer

def section145_1EarlyNonReintegrationMeasureAvailable (beforeConsolidation
    commissionConsidersPersonalProgramLikelyDueToInjuryNature requiredByHealth
    otherPurposeThanVocationalReintegration chapterAndRegulationConditionsMet : Bool) : Bool :=
  beforeConsolidation && commissionConsidersPersonalProgramLikelyDueToInjuryNature &&
    requiredByHealth && otherPurposeThanVocationalReintegration && chapterAndRegulationConditionsMet

def section145_2SubmissionBeforeGrantOrImplementationRequired (measureAffectsHealth : Bool) : Bool :=
  measureAffectsHealth

def section145_2HealthProfessionalMustApprove (measureSubmitted
    professionalConsidersAppropriateToWorkersHealth : Bool) : Bool :=
  measureSubmitted && professionalConsidersAppropriateToWorkersHealth

def section145_3EarlyMeasureCessationDate (consolidation completion
    determinationNoLongerNecessaryOrAppropriate : Option Nat) : Option Nat :=
  ([consolidation, completion, determinationNoLongerNecessaryOrAppropriate].filterMap id).min?

def section145_3MayCarryIntoPersonalProgram (measureGrantedUnderDivision
    maintainedOrIncludedInSection146PersonalProgram : Bool) : Bool :=
  measureGrantedUnderDivision && maintainedOrIncludedInSection146PersonalProgram

def section145_4MeasureMustBeInterrupted (employerTemporarilyAssignedWorkDuringMeasures
    measureCompromisesAssignment : Bool) : Bool :=
  employerTemporarilyAssignedWorkDuringMeasures && measureCompromisesAssignment

def section145_5EmployerMaySelectSection180Option (commissionImplementedMeasuresUnder145SecondParagraph
    regulatoryRulesFollowed : Bool) : Bool :=
  commissionImplementedMeasuresUnder145SecondParagraph && regulatoryRulesFollowed

end QuebecLaw.IndustrialAccidents
