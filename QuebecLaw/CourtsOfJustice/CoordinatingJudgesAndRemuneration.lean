import Std.Internal.Rat

open Std.Internal (Rat)

namespace QuebecLaw.CourtsOfJustice.CoordinatingJudgesAndRemuneration

/-- §§104, 105.3 and 105.6. The maximum applies to each term. -/
def termWithinLimit (years : Nat) : Prop := years ≤ 3

/-- §§104, 105.3 and 105.7. Expiry alone does not end service. -/
def remainsAfterTermExpiry (replaced designatedForNewTerm : Prop) : Prop :=
  ¬(replaced ∨ designatedForNewTerm)

/-- §105. These functions accompany the chief judge's additional assignments. -/
def coordinatorDutiesMet (advisedAndAssistedOnCasesAndSittings
    advisedAndAssistedOnJudgesFunctions performedOtherAssignedFunctions : Prop) : Prop :=
  advisedAndAssistedOnCasesAndSittings ∧ advisedAndAssistedOnJudgesFunctions ∧
    performedOtherAssignedFunctions

def activityReportingCompliant (reportsInYear : Nat)
    (monthlyByDivisionAndDistrict requiredParticularsIncluded : Prop) : Prop :=
  2 ≤ reportsInYear ∧ monthlyByDivisionAndDistrict ∧ requiredParticularsIncluded

def associateCoordinationDesignationPermitted (circumstancesRequire governmentApproved
    chiefJudgeDesignatedCourtJudgesAndFixedTerms : Prop) (numberDesignated : Nat) : Prop :=
  circumstancesRequire ∧ governmentApproved ∧ chiefJudgeDesignatedCourtJudgesAndFixedTerms ∧
    numberDesignated ≤ 12

def associateFunctionsProperlyAssigned (determinedByChiefJudge : Prop) : Prop :=
  determinedByChiefJudge

def coordinatingReplacementRequired (coordinatorOrAssociateAbsentOrUnable : Prop) : Prop :=
  coordinatorOrAssociateAbsentOrUnable

def temporaryReplacementMayContinue (substituteDesignated incumbentResumed incumbentReplaced :
    Prop) : Prop :=
  substituteDesignated ∧ ¬(incumbentResumed ∨ incumbentReplaced)

def professionalDevelopmentDesignationCompliant (governmentApproved chiefJudgeDesignatedCourtJudge
    chiefJudgeDeterminedFunctions : Prop) (termYears : Nat) : Prop :=
  governmentApproved ∧ chiefJudgeDesignatedCourtJudge ∧ chiefJudgeDeterminedFunctions ∧
    termWithinLimit termYears

def professionalDevelopmentReplacementPermitted (incumbentAbsentOrUnable : Prop) : Prop :=
  incumbentAbsentOrUnable

/-- §106. These chapter identifiers are the listed textual references. -/
def designationRestrictedChapters : List String :=
  ["A-3.001", "B-1.1", "C-27", "D-2", "E-12.001", "F-1.1", "F-5", "I-12.1", "I-13.01",
    "M-6", "N-1.1", "R-20", "S-2.1"]

def mayExerciseCourtJurisdiction (matterWithinCourtJurisdiction designatedByChiefJudge : Prop)
    (chapter : String) : Prop :=
  matterWithinCourtJurisdiction ∧
    (chapter ∈ designationRestrictedChapters → designatedByChiefJudge)

def outsideDivisionDutyTriggered (chiefJudgeRequested matterOutsideAssignedDivision
    mayExerciseCourtJurisdiction : Prop) : Prop :=
  chiefJudgeRequested ∧ matterOutsideAssignedDivision ∧ mayExerciseCourtJurisdiction

def divisionAssignmentProperlyMade (determinedByChiefJudge : Prop) : Prop :=
  determinedByChiefJudge

def residenceDecisionMayBeMade (governmentActs chiefJudgeRecommended appealDeadlineExpired
    appealFiled recommendationConfirmed : Prop) : Prop :=
  governmentActs ∧ chiefJudgeRecommended ∧
    ((¬appealFiled ∧ appealDeadlineExpired) ∨ (appealFiled ∧ recommendationConfirmed))

def residenceRecommendationPermitted (judgeConsented circumstancesRequire
    judgeOfferedOpportunityToPresentViews : Prop) : Prop :=
  judgeConsented ∨ (circumstancesRequire ∧ judgeOfferedOpportunityToPresentViews)

def reassignmentPermitted (chiefJudgeActs administrationOfJusticeRequires
    consultedConcernedAssociateChiefJudges judgeOfferedOpportunity : Prop) : Prop :=
  chiefJudgeActs ∧ administrationOfJusticeRequires ∧ consultedConcernedAssociateChiefJudges ∧
    judgeOfferedOpportunity

def councilAppealTimely (notice filed : Int) : Prop :=
  notice ≤ filed ∧ filed ≤ notice + 15

/-- The caller computes the one-year anniversary under applicable date rules. -/
def residenceChangeTimely (amendment moved anniversary : Int) : Prop :=
  amendment ≤ moved ∧ moved ≤ anniversary

def monthlyAssignmentReportingCompliant (chiefJudgeReportedCoveredAssignmentsToMinister : Prop) :
    Prop :=
  chiefJudgeReportedCoveredAssignmentsToMinister

def judgeCompensationProperlyFixed (fixedByGovernmentOrder : Prop) : Prop :=
  fixedByGovernmentOrder

/-- §116. Amounts use one currency unit and exclude any negative supplement. -/
def retainedCompensation (heldQualifyingOffice : Bool) (years priorTotal currentSalary : Nat) :
    Nat :=
  if heldQualifyingOffice && 7 ≤ years then priorTotal - currentSalary else 0

def temporaryAdditionalRemunerationEntitled (qualifyingReplacement withinReplacementPeriod :
    Prop) : Prop :=
  qualifyingReplacement ∧ withinReplacementPeriod

def retiredJudgeDailyPay (authorizedAndAssigned : Bool) (annualSalary : Rat)
    (workingDaysInYear : Nat) : Option Rat :=
  if authorizedAndAssigned && 0 < workingDaysInYear then
    some (annualSalary / (Int.ofNat workingDaysInYear : Rat))
  else none

def travellingIndemnityEntitlement (mustTravelInDuties : Prop) : Prop := mustTravelInDuties

def movingIndemnityEntitlement (residenceChangedUnderSection113 withinPrescribedTime : Prop) :
    Prop :=
  residenceChangedUnderSection113 ∧ withinPrescribedTime

end QuebecLaw.CourtsOfJustice.CoordinatingJudgesAndRemuneration
