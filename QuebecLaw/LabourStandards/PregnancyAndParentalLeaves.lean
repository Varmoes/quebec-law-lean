namespace QuebecLaw.LabourStandards

def section81_4LeaveAvailable (pregnantEmployee : Bool) : Bool :=
  pregnantEmployee

def section81_4CountedWeeks (consecutiveWeeks : Nat) (beganInDeliveryWeek : Bool) : Nat :=
  if beganInDeliveryWeek then consecutiveWeeks - 1 else consecutiveWeeks

def section81_4DurationPermitted (consecutiveWeeks : Nat)
    (beganInDeliveryWeek employeeRequestedLongerLeave employerConsentedToLongerLeave : Bool) :
    Bool :=
  decide (section81_4CountedWeeks consecutiveWeeks beganInDeliveryWeek ≤ 18) ||
    (employeeRequestedLongerLeave && employerConsentedToLongerLeave)

def section81_4_1PostDeliveryLeaveMinimum (deliveryAfterExpectedDate : Bool) : Option Nat :=
  if deliveryAfterExpectedDate then some 2 else none

/-- The dates are represented by consistently indexed calendar weeks. -/
def section81_5OrdinaryLeaveWithinWindow
    (expectedDeliveryWeek actualDeliveryWeek leaveStartWeek leaveEndWeek : Nat) : Bool :=
  decide (leaveStartWeek ≤ leaveEndWeek ∧ expectedDeliveryWeek ≤ leaveStartWeek + 16 ∧
    leaveEndWeek ≤ actualDeliveryWeek + 20)

def section81_5_1SpecialLeaveAvailable
    (pregnancyCausedQualifyingRisk requiresWorkStoppage
      medicalCertificateAttestsRiskAndExpectedDeliveryDate : Bool) : Bool :=
  pregnancyCausedQualifyingRisk && requiresWorkStoppage &&
    medicalCertificateAttestsRiskAndExpectedDeliveryDate

def section81_5_1DeemedOrdinaryLeave
    (statutoryTransitionApplies : Bool) (expectedDeliveryWeek consideredWeek : Nat) : Bool :=
  statutoryTransitionApplies && decide (expectedDeliveryWeek ≤ consideredWeek + 4)

def section81_5_2EarlyTerminationSpecialLeaveAvailable
    (terminationBeforeApplicableTwentiethWeekThreshold : Bool) : Bool :=
  terminationBeforeApplicableTwentiethWeekThreshold

def section81_5_2EarlyTerminationDurationValid
    (medicalCertificateEstablishesNeedForExtendedLeave : Bool) (weeks : Nat) : Bool :=
  decide (weeks ≤ 3) || medicalCertificateEstablishesNeedForExtendedLeave

def section81_5_2LaterTerminationOrdinaryLeaveAvailable
    (terminationAtOrAfterApplicableTwentiethWeekThreshold : Bool) : Bool :=
  terminationAtOrAfterApplicableTwentiethWeekThreshold

def section81_5_3EventNoticeComplete
    (prematureBirthOrTerminationOccurred writtenNoticeAsSoonAsPossible specifiesEventAndReturnDate
      medicalCertificateAttestsEvent : Bool) : Bool :=
  !prematureBirthOrTerminationOccurred ||
    (writtenNoticeAsSoonAsPossible && specifiesEventAndReturnDate && medicalCertificateAttestsEvent)

inductive PregnancyLeaveNoticeEvidence where
  | certificateAttestsPregnancyAndExpectedDeliveryDate (requiresAcceleratedStoppage : Bool)
  | signedReportFromAuthorizedPregnancyCareProfessional

def section81_6NoticeRequirements (evidence : PregnancyLeaveNoticeEvidence)
    (writtenWithLeaveAndReturnDates : Bool) (leadWeeks : Nat) : Bool :=
  writtenWithLeaveAndReturnDates &&
    match evidence with
    | .certificateAttestsPregnancyAndExpectedDeliveryDate accelerated =>
      decide (3 ≤ leadWeeks) || accelerated
    | .signedReportFromAuthorizedPregnancyCareProfessional => decide (3 ≤ leadWeeks)

def section81_8FitToWorkCertificateMayBeRequired
    (pregnantEmployeeStillWorking demandMadeInWriting : Bool)
    (expectedDeliveryWeek currentWeek : Nat) : Bool :=
  pregnantEmployeeStillWorking && demandMadeInWriting &&
    decide (expectedDeliveryWeek ≤ currentWeek + 6)

def section81_8EmployerMayRequireImmediateLeave
    (validWrittenDemand employeeRefusedOrFailedToProduceWithinEightDays
      writtenNoticeGivingReasonsSent : Bool) : Bool :=
  validWrittenDemand && employeeRefusedOrFailedToProduceWithinEightDays &&
    writtenNoticeGivingReasonsSent

def section81_9EarlyReturnAvailable (beforeExpiryOfSection81_4Leave : Bool) : Bool :=
  beforeExpiryOfSection81_4Leave

def section81_9EmployerMayRequireFitnessCertificate
    (returningWithinTwoWeeksAfterDelivery : Bool) : Bool :=
  returningWithinTwoWeeksAfterDelivery

inductive ParentalLeaveGround where
  | parentOfNewborn
  | parentOfNewbornInSurrogacyProject
  | adoption

def section81_10ParentalLeaveAvailable (_ground : ParentalLeaveGround) (consecutiveWeeks : Nat) :
    Bool :=
  decide (consecutiveWeeks ≤ 65)

inductive ParentalLeaveTiming where
  | birth (birthWeek : Nat)
  | surrogacy (entrustmentWeek : Nat) (weekLeftForQualifyingTravelOutsideQuebec : Option Nat)
  | adoption (entrustmentWeek : Nat) (weekLeftForQualifyingTravelOutsideQuebec : Option Nat)

def section81_11EarliestStartWeek : ParentalLeaveTiming → Nat
  | .birth week => week
  | .surrogacy week travel | .adoption week travel => min week (travel.getD week)

def section81_11OrdinaryLatestEndWeek : ParentalLeaveTiming → Nat
  | .birth week | .surrogacy week _ | .adoption week _ => week + 85

def section81_11EndPermitted
    (ordinaryEndLimitSatisfied qualifiesForRegulatedExtension within104WeekLimit : Bool) : Bool :=
  ordinaryEndLimitSatisfied || (qualifiesForRegulatedExtension && within104WeekLimit)

inductive ParentalLeaveShortNoticeReason where
  | newbornNeedsEmployeeForHealth
  | entrustedSurrogacyChildNeedsEmployeeForHealth
  | newlyAdoptedChildNeedsEmployeeForHealth
  | personWhoGaveBirthNeedsEmployeeForHealth

def section81_12ParentalNoticeComplies (noticeStatesLeaveAndReturnDates : Bool)
    (leadWeeks : Nat) (shortNoticeGround : Option ParentalLeaveShortNoticeReason) : Bool :=
  noticeStatesLeaveAndReturnDates && (decide (3 ≤ leadWeeks) || shortNoticeGround.isSome)

inductive LeaveNoticeSource where
  | section81_2_1
  | section81_6
  | section81_12

def section81_13EarlyReturnNoticeComplies (_source : LeaveNoticeSource)
    (writtenWithNewReturnDate : Bool) (leadWeeks : Nat) : Bool :=
  writtenWithNewReturnDate && decide (3 ≤ leadWeeks)

def section81_13PartTimeOrIntermittentReturnAllowed
    (duringParentalLeave employerConsents : Bool) : Bool :=
  duringParentalLeave && employerConsents

def section81_14ResignationPresumed (returnDateStatedInNotice failedToReportThatDay : Bool) : Bool :=
  returnDateStatedInNotice && failedToReportThatDay

inductive ProtectedFamilyLeave where
  | section81_2
  | section81_4
  | section81_10
  deriving DecidableEq

def section81_14_1DivisionIntoWeeksRequired (leave : ProtectedFamilyLeave)
    (requested childHospitalized entitledToSpecifiedCrossReferencedAbsence
      prescribedRegulatoryCaseAndConditionsMet employerConsents : Bool) : Bool :=
  requested && (childHospitalized || entitledToSpecifiedCrossReferencedAbsence ||
    prescribedRegulatoryCaseAndConditionsMet || (leave != .section81_4 && employerConsents))

def section81_14_2SuspensionDuringHospitalizationAllowed (_leave : ProtectedFamilyLeave)
    (childHospitalizedDuringLeave employerAgreedToReturnDuringHospitalization : Bool) : Bool :=
  childHospitalizedDuringLeave && employerAgreedToReturnDuringHospitalization

def section81_14_2MedicalExtensionAvailable (leave : ProtectedFamilyLeave)
    (noticeAndMedicalCertificateSentBeforeExpiry certificateAttestsChildNeedsExtension
      certificateAttestsEmployeeNeedsExtension : Bool) : Bool :=
  noticeAndMedicalCertificateSentBeforeExpiry &&
    (certificateAttestsChildNeedsExtension ||
      (leave == .section81_4 && certificateAttestsEmployeeNeedsExtension))

def section81_15InsuranceAndPensionParticipationProtected
    (recognizedWorkplacePlans regularContributionsPaid : Bool) : Bool :=
  recognizedWorkplacePlans && regularContributionsPaid

def section81_15EmployerPaysUsualPart (contributionsPayableUnderRecognizedPlans : Bool) : Bool :=
  contributionsPayableUnderRecognizedPlans

inductive ProtectedLeaveReinstatementDuty where
  | formerPositionWithSameBenefitsAndApplicableWages
  | recognizeRightsAndPrivilegesOnEliminationOfPosition
  deriving DecidableEq

def section81_15_1DutyOnReturn (_leave : ProtectedFamilyLeave) (formerPositionExists : Bool) :
    ProtectedLeaveReinstatementDuty :=
  if formerPositionExists then .formerPositionWithSameBenefitsAndApplicableWages
  else .recognizeRightsAndPrivilegesOnEliminationOfPosition

end QuebecLaw.LabourStandards
