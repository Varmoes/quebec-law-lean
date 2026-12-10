namespace QuebecLaw.HighwaySafety.LicenceConditions

structure RefusalGrounds where
  classRequirementsUnmet : Prop
  medicalIncompatibilityEstablished : Prop
  activeOrPendingRestriction : Prop
  incorporatedFormalitiesUnmet : Prop
  secondParagraphOf67Unmet : Prop
  photographOrSignatureRefused : Prop

/-- Section 83. A qualifying subsection 83(2) exception does not displace other grounds. -/
def mustRefuseLicence (facts : RefusalGrounds) (medicalExceptionGranted : Prop) : Prop :=
  facts.classRequirementsUnmet ∨
    (facts.medicalIncompatibilityEstablished ∧ ¬ medicalExceptionGranted) ∨
    facts.activeOrPendingRestriction ∨ facts.incorporatedFormalitiesUnmet ∨
    facts.secondParagraphOf67Unmet ∨ facts.photographOrSignatureRefused

/-- Section 83.1. The Société determines whether safe compensatory abilities or conditions
have been established. -/
def medicalExceptionMayBeGranted (safeCompensatoryAbilitiesEstablished
    safeDrivingWithFunctionalConditionsEstablished : Prop) : Prop :=
  safeCompensatoryAbilitiesEstablished ∨ safeDrivingWithFunctionalConditionsEstablished

/-- Sections 85–86. Categories and reciprocity are classified under the foreign licence. -/
def visitingLicenceRequirementsMet (validReciprocalLicence classAuthorized conditionsComplied
    rightToObtainQuebecLicenceSuspended : Prop) : Prop :=
  validReciprocalLicence ∧ classAuthorized ∧ conditionsComplied ∧
    ¬ rightToObtainQuebecLicenceSuspended

def ordinaryNonresidentRoute (nonresident noMoreThanSixConsecutiveMonths
    visitingLicenceRequirements : Prop) : Prop :=
  nonresident ∧ noMoreThanSixConsecutiveMonths ∧ visitingLicenceRequirements

def studyOrTrainingRoute (foreignStudentCooperantOrTrainee stayingDuringStudyOrTraining
    passengerVehicle visitingLicenceRequirements : Prop) : Prop :=
  foreignStudentCooperantOrTrainee ∧ stayingDuringStudyOrTraining ∧ passengerVehicle ∧
    visitingLicenceRequirements

/-- Sections 87–89. Independent licence recognition routes. -/
def professionalNonresidentRoute (nonresident drivingIsMainOccupation
    validExternalLicenceAuthorizesVehicle : Prop) : Prop :=
  nonresident ∧ drivingIsMainOccupation ∧ validExternalLicenceAuthorizesVehicle

def internationalPermitRoute (nonresident permitValid underlyingLicenceAuthorizesVehicle :
    Prop) : Prop :=
  nonresident ∧ permitValid ∧ underlyingLicenceAuthorizesVehicle

def newResidentDrivingRoute (validExternallyIssuedLicence withinSixMonthsAfterSettlement
    passengerVehicle : Prop) : Prop :=
  validExternallyIssuedLicence ∧ withinSixMonthsAfterSettlement ∧ passengerVehicle

inductive ExternalLicenceStatus where
  | valid | expiredLessThanThreeYears | other
  deriving DecidableEq

def recognizedLicenceStatus : ExternalLicenceStatus → Bool
  | .other => false
  | _ => true

inductive VehicleClass where
  | passenger | motorcycle | commercial | emergency | bus | minibus | other
  deriving DecidableEq

/-- Section 90. Basic domestic settlement route, subject to special class powers. -/
def domesticLicenceRoute (settlesInQuebec issuedByOtherCanadianAuthority requiredAmountsPaid :
    Prop) (status : ExternalLicenceStatus) : Prop :=
  settlesInQuebec ∧ issuedByOtherCanadianAuthority ∧ requiredAmountsPaid ∧
    recognizedLicenceStatus status = true

def domesticSpecialClass : VehicleClass → Bool
  | .commercial | .emergency | .bus | .minibus => true
  | _ => false

/-- Section 91. The title and its validity must be verifiable directly by technology. -/
def foreignVerifiedLicenceRoute (settlesInQuebec licenceIssuedOutsideCanada
    directlyVerifiableByTechnology : Prop) (status : ExternalLicenceStatus) : Prop :=
  settlesInQuebec ∧ licenceIssuedOutsideCanada ∧ directlyVerifiableByTechnology ∧
    recognizedLicenceStatus status = true

def foreignSpecialClassRequiresExam (vehicleClass : VehicleClass) : Bool :=
  vehicleClass == .motorcycle || domesticSpecialClass vehicleClass

/-- Sections 91.1 and 91.2. Exchange agreement route and statutory charges and timing. -/
def foreignAgreementExchangeRoute (settlesInQuebec validForeignPassengerLicence
    agreementUnder629 requestsExchange : Prop) : Prop :=
  settlesInQuebec ∧ validForeignPassengerLicence ∧ agreementUnder629 ∧ requestsExchange

def exchangeConditionsMet (requestedWithinRegulatoryTime paidDutiesFeesAndInsurance : Prop) :
    Prop :=
  requestedWithinRegulatoryTime ∧ paidDutiesFeesAndInsurance

/-- Section 91.3. The exemption removes the learner-licence prerequisite for a passenger
vehicle; the regulation governs the application deadline, retakes and special terms. -/
def learnerPrerequisiteExemption (settlesInQuebec atLeastOneYearLicensed
    noEligibleExchangeRoute passengerVehicle notMotorcycle regulatoryConditionsMet : Prop) :
    Prop :=
  settlesInQuebec ∧ atLeastOneYearLicensed ∧ noEligibleExchangeRoute ∧
    passengerVehicle ∧ notMotorcycle ∧ regulatoryConditionsMet

/-- Section 91.4. A former Québec licence must cover the same vehicle categories. -/
def priorQuebecLicenceExamExemption (foreignLicence previouslyLicensedInQuebecForSameCategories :
    Prop) (status : ExternalLicenceStatus) : Prop :=
  foreignLicence ∧ previouslyLicensedInQuebecForSameCategories ∧
    recognizedLicenceStatus status = true

structure AssignmentLicenceFacts where
  qualifyingPersonOrFamilyMember : Prop
  duringAssignment : Prop
  validCorrespondingLicence : Prop
  registeredWithInternationalRelations : Prop
  canadianCitizenOrPermanentResident : Prop
  quebecBusinessOrEmploymentConditionsMet : Prop
  requiredFeesAndInsurancePaid : Prop

/-- Section 92. The exam exemption and the exception to the duties exemption are separate. -/
def assignmentLicenceExamExemption (facts : AssignmentLicenceFacts) : Prop :=
  facts.qualifyingPersonOrFamilyMember ∧ facts.duringAssignment ∧
    facts.validCorrespondingLicence ∧ facts.registeredWithInternationalRelations ∧
    ¬ facts.canadianCitizenOrPermanentResident ∧ facts.quebecBusinessOrEmploymentConditionsMet ∧
    facts.requiredFeesAndInsurancePaid

def assignmentLicenceDutyExemption (examExemptionConditions serviceStaffOrCoveredFamily :
    Prop) : Prop :=
  examExemptionConditions ∧ ¬ serviceStaffOrCoveredFamily

inductive ProbationaryRoute where
  | section90 | section91 | section91_1 | section91_3 | section92 | other
  deriving DecidableEq

/-- Section 92.0.1. Applies only in the five named routes. -/
def exchangedLicenceMustBeProbationary (route : ProbationaryRoute)
    (heldValidLicenceLessThanTwoYears : Prop) : Prop :=
  route ≠ .other ∧ heldValidLicenceLessThanTwoYears

/-- Section 93. Holder signature for paper licences, and Société identification for all. -/
def licenceSignatureRequirementsMet (isPaper signedByHolder hasSocieteMarkOrAuthorizedSignature :
    Prop) : Prop :=
  (isPaper → signedByHolder) ∧ hasSocieteMarkOrAuthorizedSignature

/-- Section 93.1. The no-driving consequence begins after the due date. -/
def drivingBarredAfterPaymentDefault (coveredLicence dueDatePassed paymentMade
    timelyPreauthorizedDebitNotification exemptionForCancellationOrNonrenewal : Prop) : Prop :=
  coveredLicence ∧ dueDatePassed ∧ ¬ paymentMade ∧
    ¬ timelyPreauthorizedDebitNotification ∧ ¬ exemptionForCancellationOrNonrenewal

def probationaryExpiryRequirementsMet (paidSection69InTime timelyDeclinedFirstLicence : Prop) :
    Prop :=
  paidSection69InTime ∨ timelyDeclinedFirstLicence

/-- Section 94. Counts are for Société licences of one particular class. -/
def quebecSameClassHoldingsComply (learner probationary driver : Nat) : Prop :=
  learner + probationary + driver ≤ 1

/-- Section 94, subparagraphs 1–5 of the final paragraph. Subparagraphs 3–5 are marked
in force on 1 January 1989 in both archived editions. -/
def multipleLicenceHoldingsProhibited (assessmentDate : Nat)
    (regulatoryException drivingInQuebec quebecDriversLicence : Prop)
    (validCanadianLicencesTotal validOtherCanadianLicences validUSLicences : Nat) : Prop :=
  ¬ regulatoryException ∧
    ((quebecDriversLicence ∧ 0 < validOtherCanadianLicences) ∨
      (drivingInQuebec ∧ 0 < validOtherCanadianLicences ∧
        1 < validCanadianLicencesTotal) ∨
      (19890101 ≤ assessmentDate ∧
        ((quebecDriversLicence ∧ 0 < validUSLicences) ∨
          (drivingInQuebec ∧ 0 < validOtherCanadianLicences ∧ 0 < validUSLicences) ∨
          (drivingInQuebec ∧ 1 < validUSLicences))))

/-- Sections 95 and 95.1. Change reporting and urgent owner notification are distinct duties. -/
def licenceInformationChangeNoticeMeetsThirtyDays (daysFromChange : Nat) : Prop :=
  daysFromChange ≤ 30

def ownerNotificationRequired (emergencyVehicleClass classOrLicenceModifiedSuspendedOrCancelled :
    Prop) : Prop :=
  emergencyVehicleClass ∧ classOrLicenceModifiedSuspendedOrCancelled

/-- Sections 96–98. Personal use, carrying the licence and complying with conditions. -/
def licenceLendingOrBorrowingProhibited (allowedAnotherToUseOwn usedLicenceIssuedToAnother :
    Prop) : Prop :=
  allowedAnotherToUseOwn ∨ usedLicenceIssuedToAnother

def mustCarryLicence (driving hasCareOrControl : Prop) : Prop := driving ∨ hasCareOrControl

def holderCompliesWithLicenceConditions (allAttachedConditionsMet : Prop) : Prop :=
  allAttachedConditionsMet

end QuebecLaw.HighwaySafety.LicenceConditions
