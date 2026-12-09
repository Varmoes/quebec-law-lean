namespace QuebecLaw.IndustrialAccidents

inductive ComplaintReinstatementEmployment where
  | former
  | equivalent
  | suitable (availableAndPreviouslyDeterminedByCommission : Bool)

def ComplaintReinstatementEmployment.qualifies : ComplaintReinstatementEmployment → Bool
  | .former | .equivalent => true
  | .suitable qualified => qualified

/-- Section 256. The interim order includes rights, privileges, wages and benefits
    until the Commission decides the complaint. -/
def commissionMayOrderInterimComplaintReinstatement
    (presumptionFavoursWorker : Bool) (employment : ComplaintReinstatementEmployment) : Bool :=
  presumptionFavoursWorker && employment.qualifies

inductive FinalWorkerComplaintRemedy where
  | reinstate (employment : ComplaintReinstatementEmployment)
  | cancelSanction
  | ceaseDiscriminationOrReprisals
  | restoreLostWagesAndBenefits

/-- Section 257. -/
def commissionMayOrderFinalWorkerComplaintRemedy
    (decidingComplaintUnderSection32 : Bool) (remedy : FinalWorkerComplaintRemedy) : Bool :=
  decidingComplaintUnderSection32 && match remedy with
    | .reinstate employment => employment.qualifies
    | _ => true

inductive WorkerComplaintCompensationEnd where
  | orderCarriedOut
  | workerFailedToTakeDesignatedEmploymentAfterProperRecall
  | other

/-- Section 260. The start is when the employer should have reinstated,
    maintained or assigned employment. An endpoint is supplied as a classified event. -/
def workerComplaintCompensationWindowHasStatutoryEndpoints
    (startsWhenEmployerShouldHaveActed : Bool) (endpoint : WorkerComplaintCompensationEnd) : Bool :=
  startsWhenEmployerShouldHaveActed && match endpoint with
    | .other => false
    | _ => true

def workerComplaintCompensationAfterDeductions
    (lostWagesAndBenefits wagesEarnedInOtherEmployment incomeReplacementReceived : Nat) : Nat :=
  lostWagesAndBenefits - wagesEarnedInOtherEmployment - incomeReplacementReceived

def employerMustReimburseCommissionForDeductedIncomeReplacement
    (workerReceivedIncomeReplacementDeductedFromAward : Bool) : Bool :=
  workerReceivedIncomeReplacementDeductedFromAward

/-- Section 261. Interest, if ordered, runs from complaint filing at the regulated rate
    and is capitalized daily. -/
def commissionMayOrderInterestOnLostWagesAndBenefits (orderedLostWagesAndBenefitsPayment : Bool) :
    Bool :=
  orderedLostWagesAndBenefitsPayment

/-- Section 262. The effective date remains subject to section 263. -/
def commissionComplaintDecisionWithinThirtyDays (daysFromComplaint : Nat) : Bool :=
  decide (daysFromComplaint ≤ 30)

def commissionComplaintDecisionEffectiveDespiteTribunalContest : Bool := true

/-- Section 263. -/
def employerOrderComplianceWithinEightDays (daysSinceNotification : Nat) : Bool :=
  decide (daysSinceNotification ≤ 8)

inductive CommissionComplaintDecisionSource where
  | interimSection256
  | finalUnderSection257Or261
  | other

/-- Section 264. The office is in the district of the employer's establishment. -/
def workerMayFileCommissionComplaintDecision
    (source : CommissionComplaintDecisionSource)
    (workerConcerned superiorCourtOfficeInCorrectDistrict : Bool) (daysSinceNotification : Nat) :
    Bool :=
  workerConcerned && superiorCourtOfficeInCorrectDistrict && match source with
    | .interimSection256 => decide (daysSinceNotification ≤ 15)
    | .finalUnderSection257Or261 => true
    | .other => false

def filedComplaintDecisionEnforceableAsFinalSuperiorCourtDecision
    (filedUnderSection264 : Bool) : Bool :=
  filedUnderSection264

/-- Section 265. Give notice before leaving if possible, otherwise as soon as possible. -/
def employmentInjuryNoticeMeetsSection265
    (workerOrRepresentativeIfDeceasedOrUnable immediateSuperiorOrFallbackEmployerRepresentative
      noticeBeforeLeavingPossible noticeGivenBeforeLeaving noticeOtherwiseGivenPromptly : Bool) :
    Bool :=
  workerOrRepresentativeIfDeceasedOrUnable && immediateSuperiorOrFallbackEmployerRepresentative &&
    (if noticeBeforeLeavingPossible then noticeGivenBeforeLeaving else noticeOtherwiseGivenPromptly)

/-- Section 266. The employer must assist with notification. -/
def employmentInjuryNoticeHasSufficientContent
    (correctlyIdentifiesWorker describesPlaceAndCircumstancesInOrdinaryLanguage : Bool) : Bool :=
  correctlyIdentifiesWorker && describesPlaceAndCircumstancesInOrdinaryLanguage

def employerMustHelpGiveInjuryNotification : Bool := true

inductive InjuryMedicalCertificateRecipient where
  | employer
  | commission
  deriving DecidableEq

/-- Section 267. Applies where incapacity extends beyond the injury day. -/
def injuryMedicalCertificateRecipient
    (unableBeyondInjuryDay employerRequiredToPayUnderSection60 : Bool) :
    Option InjuryMedicalCertificateRecipient :=
  if !unableBeyondInjuryDay then none
  else if employerRequiredToPayUnderSection60 then some .employer
  else some .commission

structure EmployerInitialIndemnityClaimForm where
  prescribedFormAndCommissionNotified : Bool
  workerIdentityAddressAndInsuranceNumbers : Bool
  employerAndEstablishmentNamesAddressesAndCommissionNumbers : Bool
  disabilityOnsetOrDeathDate : Bool
  applicableAccidentPlaceAndCircumstances : Bool
  contractualGrossIncome : Bool
  amountPayableUnderSection60 : Bool
  designatedHealthProfessionalNameAndAddress : Bool
  applicableContestationGrounds : Bool

/-- Section 268. The form also carries the employer's written reimbursement claim. -/
def EmployerInitialIndemnityClaimForm.meetsSection268
    (form : EmployerInitialIndemnityClaimForm) : Bool :=
  form.prescribedFormAndCommissionNotified && form.workerIdentityAddressAndInsuranceNumbers &&
    form.employerAndEstablishmentNamesAddressesAndCommissionNumbers &&
    form.disabilityOnsetOrDeathDate && form.applicableAccidentPlaceAndCircumstances &&
    form.contractualGrossIncome && form.amountPayableUnderSection60 &&
    form.designatedHealthProfessionalNameAndAddress && form.applicableContestationGrounds

inductive EmployerClaimTransmissionTrigger where
  | workerReturnsWithinFourteenFullDays
  | fourteenFullDaysExpireWithoutReturn
  deriving DecidableEq

/-- Section 269. Two days are measured from the applicable return or expiry event. -/
def employerClaimTransmissionMeetsSection269
    (_trigger : EmployerClaimTransmissionTrigger) (formAndMedicalCertificateCopySent
      workerReceivedCompletedSignedFormCopy : Bool) (daysSinceTrigger : Nat) : Bool :=
  formAndMedicalCertificateCopySent && workerReceivedCompletedSignedFormCopy &&
    decide (daysSinceTrigger ≤ 2)

/-- Section 269.1. -/
def beneficiaryClaimBarredBySection91_1Prescription (beneficiaryRightsPrescribed : Bool) : Bool :=
  beneficiaryRightsPrescribed

inductive OccupationalInjuryClaimGround where
  | longerIncapacityOrPermanentImpairment
  | deathOfWorkerFromInjury
  | noIncapacityAfterAppearanceDayOrNoSection60Employer
  | occupationalDiseaseKnownToWorker
  | occupationalDiseaseDeathKnownToBeneficiary

inductive OccupationalClaimDeadlineUnit where
  | months
  | years
  deriving DecidableEq

inductive OccupationalClaimDeadlineOrigin where
  | injury
  | death
  | workerKnowsOccupationalDisease
  | beneficiaryKnowsOccupationalDiseaseDeath
  | qualifiedTribunalDecision
  deriving DecidableEq

/-- Sections 270–272. The sexual-violence extension in the disease and death routes
    is described for the worker's claim, not the beneficiary's. -/
def occupationalClaimOrdinaryDeadline (ground : OccupationalInjuryClaimGround)
    (injuryOrDiseaseResultedFromSexualViolenceAgainstWorker : Bool) :
    OccupationalClaimDeadlineOrigin × OccupationalClaimDeadlineUnit × Nat :=
  match ground with
  | .deathOfWorkerFromInjury => (.death, .months, 6)
  | .occupationalDiseaseDeathKnownToBeneficiary =>
    (.beneficiaryKnowsOccupationalDiseaseDeath, .months, 6)
  | .occupationalDiseaseKnownToWorker =>
    if injuryOrDiseaseResultedFromSexualViolenceAgainstWorker then
      (.workerKnowsOccupationalDisease, .years, 2)
    else (.workerKnowsOccupationalDisease, .months, 6)
  | .longerIncapacityOrPermanentImpairment | .noIncapacityAfterAppearanceDayOrNoSection60Employer =>
    if injuryOrDiseaseResultedFromSexualViolenceAgainstWorker then (.injury, .years, 2)
    else (.injury, .months, 6)

def section270EmployerAssistanceAndClaimCopyRequirementsMet
    (employerAssistsAndProvidesNecessaryInformation claimantGivesEmployerSignedCompletedCopy :
      Bool) : Bool :=
  employerAssistsAndProvidesNecessaryInformation && claimantGivesEmployerSignedCompletedCopy

def occupationalDiseaseClaimFormAndTransmissionMeetSection272
    (namesAndAddressesOfAllRelevantEmployers copiesSentToListedEmployers : Bool) : Bool :=
  namesAndAddressesOfAllRelevantEmployers && copiesSentToListedEmployers

/-- Section 272.1. Applies to the specified Tribunal decision in a harassment
    proceeding under the labour standards statute or another Act or agreement. -/
def reservedHarassmentDecisionChangesOccupationalClaimDeadlineOrigin
    (tribunalFoundInjuryProbableAndReservedDecisionInQualifyingRecourse
      claimOrElectionAlreadyFiledForInjury : Bool) : Bool :=
  tribunalFoundInjuryProbableAndReservedDecisionInQualifyingRecourse &&
    !claimOrElectionAlreadyFiledForInjury

def section31_1ExcludedForClaimOrElectionFiledUnderSection272_1
    (filedUnderFirstOrSecondParagraphOfSection272_1 : Bool) : Bool :=
  filedUnderFirstOrSecondParagraphOfSection272_1

end QuebecLaw.IndustrialAccidents
