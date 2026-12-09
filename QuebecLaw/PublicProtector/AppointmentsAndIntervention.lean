namespace QuebecLaw.PublicProtector

def nationalAssemblyTwoThirdsApproval (votesFor assemblyMembers : Nat) : Bool :=
  decide (0 < assemblyMembers ∧ votesFor ≤ assemblyMembers ∧ 2 * assemblyMembers ≤ 3 * votesFor)

def section1AppointmentValid (onPrimeMinistersMotion appointedByNationalAssembly : Bool)
    (votesFor assemblyMembers : Nat) : Bool :=
  onPrimeMinistersMotion && appointedByNationalAssembly &&
    nationalAssemblyTwoThirdsApproval votesFor assemblyMembers

def section1SalarySetByNationalAssembly : Bool := true

def section2TermYears : Nat := 5

def section2HoldsOfficeAfterExpiry (reappointedOrReplaced : Bool) : Bool :=
  !reappointedOrReplaced

def section3ResignationComplies (writtenNoticeToPresidentOfNationalAssembly : Bool) : Bool :=
  writtenNoticeToPresidentOfNationalAssembly

def section3DismissalPermitted (assemblyResolution : Bool) (votesFor assemblyMembers : Nat) : Bool :=
  assemblyResolution && nationalAssemblyTwoThirdsApproval votesFor assemblyMembers

inductive DeputyPortfolio where
  | healthAndSocialServicesOmbudsmanFunctions
  | publicProtectorActFunctions
  | publicIntegrityDisclosureAndReprisalFunctions
  deriving DecidableEq

def section4DeputyAppointmentsComply
    (governmentAppointed recommendedByPublicProtector : Bool)
    (portfolios : List DeputyPortfolio) : Bool :=
  governmentAppointed && recommendedByPublicProtector &&
    decide (portfolios.length = 3) &&
    portfolios.contains .healthAndSocialServicesOmbudsmanFunctions &&
    portfolios.contains .publicProtectorActFunctions &&
    portfolios.contains .publicIntegrityDisclosureAndReprisalFunctions

def section4DeputySalaryComplies (governmentFixed : Bool) (previousGovernmentSetSalary currentSalary : Nat) : Bool :=
  governmentFixed && decide (previousGovernmentSetSalary ≤ currentSalary)

def section4DeputyTermComplies (termYears : Nat) : Bool :=
  decide (termYears ≤ 5)

def section4DeputyHoldsOfficeAfterExpiry (reappointedOrReplaced : Bool) : Bool :=
  !reappointedOrReplaced

def section4DeputyEarlyDismissalPermitted (dismissedByGovernment cause : Bool) : Bool :=
  dismissedByGovernment && cause

inductive PublicProtectorOffice where
  | publicProtector
  | deputy
  deriving DecidableEq

def section5OathComplies (office : PublicProtectorOffice)
    (scheduledOath beforeAssumingDuties beforeAssemblyPresident beforePublicProtector : Bool) : Bool :=
  scheduledOath && beforeAssumingDuties &&
    (if office = .publicProtector then beforeAssemblyPresident else beforePublicProtector)

def section6OtherPositionPermitted (office : PublicProtectorOffice)
    (authorizedByAssembly authorizedByPublicProtector : Bool) : Bool :=
  if office = .publicProtector then authorizedByAssembly else authorizedByPublicProtector

def section6ExclusiveServiceComplies (office : PublicProtectorOffice)
    (exclusivelyDevotedToOffice otherPositionHeld authorizedByAssembly authorizedByPublicProtector :
      Bool) : Bool :=
  exclusivelyDevotedToOffice &&
    (!otherPositionHeld || section6OtherPositionPermitted office authorizedByAssembly
      authorizedByPublicProtector)

inductive ProtectorTemporaryReplacement where
  | governmentDesignatedDeputy
  | governmentTemporaryAppointee
  deriving DecidableEq

def section7TemporaryReplacement (ceasedDutiesOrUnableToAct availableDeputy : Bool) :
    Option ProtectorTemporaryReplacement :=
  if !ceasedDutiesOrUnableToAct then none
  else if availableDeputy then some .governmentDesignatedDeputy
  else some .governmentTemporaryAppointee

def section7TemporaryReplacementContinues
    (anotherProtectorAppointed incumbentResumedDuties : Bool) : Bool :=
  !anotherProtectorAppointed && !incumbentResumedDuties

inductive ProtectorAppointmentTrigger where
  | cessationWhileAssemblyInSession
  | openingOfNextSessionAfterCessationWhileAssemblyNotInSession

def section7PermanentReplacementTimely (_trigger : ProtectorAppointmentTrigger)
    (appointmentUnderSection1 : Bool) (daysAfterTrigger : Nat) : Bool :=
  appointmentUnderSection1 && decide (daysAfterTrigger ≤ 30)

def section7GovernmentMayFixTemporaryRemuneration
    (temporaryAppointeeRatherThanDeputy remunerationNeedsFixing : Bool) : Bool :=
  temporaryAppointeeRatherThanDeputy && remunerationNeedsFixing

/-- Statutory tier as the numerator of a fraction of final salary with denominator four. -/
def section8PensionTierQuarters (yearsServed : Nat)
    (acceptedDisabilityResignationDuringFiveYearTerm : Option Nat) : Nat :=
  if 15 ≤ yearsServed || acceptedDisabilityResignationDuringFiveYearTerm == some 3 then 3
  else if 10 ≤ yearsServed || acceptedDisabilityResignationDuringFiveYearTerm == some 2 then 2
  else if 5 ≤ yearsServed || acceptedDisabilityResignationDuringFiveYearTerm == some 1 then 1
  else 0

def section8DisabilityEstablished (office : PublicProtectorOffice)
    (permanentIncapacityPreventsUsefulPerformance assemblyPresidentSatisfied governmentSatisfied :
      Bool) : Bool :=
  permanentIncapacityPreventsUsefulPerformance &&
    (if office = .publicProtector then assemblyPresidentSatisfied else governmentSatisfied)

/-- Exact annual amount, before any payment rounding. -/
structure PensionRatio where
  numerator : Nat
  denominator : Nat
  deriving DecidableEq

def section8AnnualPension (finalSalary tierQuarters : Nat) : PensionRatio :=
  ⟨finalSalary * tierQuarters, 4⟩

/-- Apply where early resignation is for another cause, or the office holder is dismissed. -/
def section8ReducedAnnualPension (pensionOnCompletingTerm : PensionRatio)
    (monthsRemaining monthsInRelevantPeriod : Nat) : Option PensionRatio :=
  if 0 < monthsInRelevantPeriod && monthsRemaining ≤ monthsInRelevantPeriod then
    some ⟨pensionOnCompletingTerm.numerator * (monthsInRelevantPeriod - monthsRemaining),
      pensionOnCompletingTerm.denominator * monthsInRelevantPeriod⟩
  else none

inductive SurvivingProtectorSpouse where
  | married
  | civilUnion
  | other
  deriving DecidableEq

def section8SurvivorPension (relationship : SurvivingProtectorSpouse)
    (widowhood onOrAfterFirstDayOfMonthFollowingDeath : Bool) (receivedOrEntitledAnnualPension : PensionRatio) :
    Option PensionRatio :=
  if decide (relationship ≠ .other) && widowhood && onOrAfterFirstDayOfMonthFollowingDeath then
    some ⟨receivedOrEntitledAnnualPension.numerator, 2 * receivedOrEntitledAnnualPension.denominator⟩
  else none

def section8OrdinaryPensionForLife : Bool := true

def section8EqualMonthlyConsolidatedRevenueFundPayments : Bool := true

def section8PensionAlienableOrSeizable : Bool := false

def section9Section8DisplacedAndServiceCountsForJudicialPension
    (officeHolderIsOrBecomesCourtOfQuebecJudge : Bool) : Bool :=
  officeHolderIsOrBecomesCourtOfQuebecJudge

def section10PensionSuspended (formerPublicProtectorOrDeputy receivesSection8Pension
    holdsTemporaryOrPermanentPositionPaidByGovernmentOrCoveredAgency : Bool) : Bool :=
  formerPublicProtectorOrDeputy && receivesSection8Pension &&
    holdsTemporaryOrPermanentPositionPaidByGovernmentOrCoveredAgency

inductive SpousalPensionRegulation where
  | applyAdaptedRetirementPlanChapterVII_1Measures
  | establishOrAssessAccruedBenefits
  | reduceBenefitsForPaymentOfAmountsAwardedToSpouse

def section10_1SpousalPensionRegulationPermitted (_measure : SpousalPensionRegulation)
    (forPartitionAndAssignmentOfBenefitsBetweenSpouses : Bool) : Bool :=
  forPartitionAndAssignmentOfBenefitsBetweenSpouses

def section11StaffAppointmentAndNumberComply
    (appointedByPublicProtector staffingNumberDeterminedByGovernment : Bool) : Bool :=
  appointedByPublicProtector && staffingNumberDeterminedByGovernment

def section11StaffDismissalPermitted (dismissedByGovernment recommendedByPublicProtector : Bool) :
    Bool :=
  dismissedByGovernment && recommendedByPublicProtector

def section11StaffTermsComply (setByPublicProtector followsGovernmentConditions
    respectsApplicableCollectiveAgreement : Bool) : Bool :=
  setByPublicProtector && followsGovernmentConditions && respectsApplicableCollectiveAgreement

def section11StaffOathComplies (scheduledOath beforeAssumingDuties beforePublicProtector : Bool) :
    Bool :=
  scheduledOath && beforeAssumingDuties && beforePublicProtector

inductive ProtectorDelegationPower where
  | section26_1 | section26_2 | section27 | section27_3 | section27_4 | section28 | other
  deriving DecidableEq

def section12DelegationPermitted (power : ProtectorDelegationPower)
    (toDeputyPublicServantOrEmployee madeInWriting : Bool) : Bool :=
  decide (power = .other) && toDeputyPublicServantOrEmployee && madeInWriting

def section12PublicProtectorDefinesDutiesAndDirectsWork : Bool := true

inductive InterventionInitiation where
  | ownInitiative
  | requestOnOwnBehalf
  | requestOnAnothersBehalf

def section13InterventionRequired (_initiation : InterventionInitiation)
    (reasonableGroundsOfActualOrQualifyingLikelyPrejudice
      publicBodyOrCoveredOfficeHoldersActOrOmission causedOrThreatensPrejudice
      barredBySections18Through19_1 : Bool) : Bool :=
  reasonableGroundsOfActualOrQualifyingLikelyPrejudice &&
    publicBodyOrCoveredOfficeHoldersActOrOmission && causedOrThreatensPrejudice &&
    !barredBySections18Through19_1

inductive AdditionalProtectorFunction where
  | disclosureOfWrongdoingsAct
  | disclosureReprisalsAct
  | healthAndSocialServicesOmbudsmanAct
  deriving DecidableEq

def section13AssignedAdditionalFunctionMustBeExercised (_function : AdditionalProtectorFunction)
    (assignedUnderApplicableAct : Bool) : Bool :=
  assignedUnderApplicableAct

end QuebecLaw.PublicProtector
