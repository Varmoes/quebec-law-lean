namespace QuebecLaw.LabourStandards

inductive RetirementThresholdSource where
  | applicableGeneralLawOrSpecialAct
  | retirementPlanEmployeeContributesTo
  | applicableCollectiveAgreementSubstituteAwardOrDecree
  | commonEmployerPractice

def section84_1RightToRemainAtWork (_source : RetirementThresholdSource)
    (employeeReachedRetirementAgeOrServiceThreshold : Bool) : Bool :=
  employeeReachedRetirementAgeOrServiceThreshold

def section84_1RightDoesNotPreventEmploymentAction
    (dismissalSuspensionOrTransfer goodAndSufficientCause section122_1BarsAction : Bool) : Bool :=
  dismissalSuspensionOrTransfer && goodAndSufficientCause && !section122_1BarsAction

def section84_2ChildWorkProhibited
    (child workDisproportionateToCapacity likelyDetrimentalToEducationHealthOrDevelopment : Bool) :
    Bool :=
  child && (workDisproportionateToCapacity || likelyDetrimentalToEducationHealthOrDevelopment)

structure ChildWorkConsent where
  writtenByHolderOfParentalAuthorityOrTutor : Bool
  usesCommissionForm : Bool
  statesPrincipalTasksWeeklyMaximumAndAvailability : Bool
  renewedIfListedElementChanged : Bool
  preservedAsSection29_3Record : Bool

def section84_3UnderFourteenWorkComplies (ageYears : Nat) (regulatoryExceptionApplies : Bool)
    (consent : ChildWorkConsent) : Bool :=
  decide (14 ≤ ageYears) ||
    (regulatoryExceptionApplies && consent.writtenByHolderOfParentalAuthorityOrTutor &&
      consent.usesCommissionForm && consent.statesPrincipalTasksWeeklyMaximumAndAvailability &&
      consent.renewedIfListedElementChanged && consent.preservedAsSection29_3Record)

def section84_4WorkLimitsComply
    (childSubjectToCompulsoryAttendance worksDuringSchoolHours : Bool)
    (consecutiveDaysWithoutEducationalServices weeklyWorkMinutes weekdayWorkMinutes : Nat) :
    Bool :=
  !childSubjectToCompulsoryAttendance || decide (7 < consecutiveDaysWithoutEducationalServices) ||
    (!worksDuringSchoolHours &&
      decide (weeklyWorkMinutes ≤ 17 * 60 ∧ weekdayWorkMinutes ≤ 10 * 60))

def section84_5WorkScheduleComplies
    (childSubjectToCompulsoryAttendance canAttendSchoolDuringSchoolHours : Bool) : Bool :=
  !childSubjectToCompulsoryAttendance || canAttendSchoolDuringSchoolHours

def section84_6NightWorkProhibited
    (childWorksBetween23And06 noLongerSubjectToCompulsoryAttendance newspaperDelivery
      regulatoryExceptionApplies : Bool) : Bool :=
  childWorksBetween23And06 &&
    !(noLongerSubjectToCompulsoryAttendance || newspaperDelivery || regulatoryExceptionApplies)

def section84_7NightScheduleComplies
    (canBeAtFamilyHomeBetween23And06 noLongerSubjectToCompulsoryAttendance
      regulatoryExceptionApplies : Bool) : Bool :=
  canBeAtFamilyHomeBetween23And06 || noLongerSubjectToCompulsoryAttendance ||
    regulatoryExceptionApplies

end QuebecLaw.LabourStandards
