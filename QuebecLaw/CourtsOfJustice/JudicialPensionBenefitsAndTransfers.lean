import Std.Internal.Rat

namespace QuebecLaw.CourtsOfJustice.JudicialPensionBenefitsAndTransfers

open Std.Internal (Rat mkRat)

/-- T-16, s. 224.6. Service and the alternative transfer are classified under the plan. -/
def deferredPensionEligible (ceased qualifiesUnder224_3 electedTransfer : Prop)
    (creditedYears : Rat) : Prop :=
  ceased ∧ 2 ≤ creditedYears ∧ ¬ qualifiesUnder224_3 ∧ ¬ electedTransfer

def deferredPensionPayable (eligible : Prop) (age : Nat) : Prop := eligible ∧ 65 ≤ age

def deferredPensionCancelled (pensionableReappointment : Prop) : Prop :=
  pensionableReappointment

/-- T-16, s. 224.7(1)–(1.1), for qualifying office or statutory leave. -/
def serviceCredited (qualifyingOfficeOrLeave contributionsPaid fiscalRulesMet
    isPresidingJustice : Prop) (serviceDate : Nat) : Prop :=
  qualifyingOfficeOrLeave ∧ contributionsPaid ∧ fiscalRulesMet ∧
    (isPresidingJustice → 20161231 < serviceDate)

/-- T-16, s. 224.8. Statutory defined-benefit limit for the retirement year is an input. -/
def annualPension (averageSalary creditedYears definedBenefitLimit : Rat) : Rat :=
  let accrual := averageSalary * creditedYears * 15 / 1000
  let ceiling := definedBenefitLimit * creditedYears
  if accrual ≤ ceiling then accrual else ceiling

def combinedBenefitWithinCap (pension supplementary averageSalary : Rat) : Prop :=
  pension + supplementary ≤ averageSalary * 65 / 100

/-- T-16, s. 224.9. Takes selected complete annual salaries, including qualifying remuneration. -/
def averageSelectedSalary (selectedSalaries : List Rat) : Option Rat :=
  match selectedSalaries with
  | [] => none
  | salary :: other => some ((salary + other.sum) / mkRat (Int.ofNat (other.length + 1)) 1)

/-- T-16, s. 224.10. Federal minimum reduction amount is externally determined. -/
def paragraphFourReduction (basicPension federalMinimum : Rat) (months : Nat) : Rat :=
  let monthlyReduction := basicPension * mkRat (Int.ofNat months) 200
  if federalMinimum ≤ monthlyReduction then monthlyReduction else federalMinimum

/-- T-16, s. 224.11. The age-69 deadline and application date are supplied as calendar dates. -/
def pensionPaymentStarts (continuesAfterDeadline : Bool) (ordinaryStart applicationDate : Nat) :
    Nat :=
  if continuesAfterDeadline then applicationDate else ordinaryStart

def ordinaryPaymentTimely (ordinaryStart age69YearEnd : Nat) : Prop :=
  ordinaryStart ≤ age69YearEnd

inductive InterimDeathPayee where
  | spouse
  | heirs
  deriving DecidableEq

/-- T-16, s. 224.12, after retirement and until the first day of the following month. -/
def interimDeathPayee (hasSpouse : Bool) : InterimDeathPayee :=
  if hasSpouse then .spouse else .heirs

/-- T-16, s. 224.13. Ordinary spouse life pension. -/
def ordinarySpousePension (judgePensionBasis : Rat) : Rat := judgePensionBasis / 2

def inOfficeDeathRefundEligible (diedInOffice alreadyEntitled hasSpouse hasQualifyingChild :
    Prop) : Prop :=
  diedInOffice ∧ ¬ alreadyEntitled ∧ ¬ hasSpouse ∧ ¬ hasQualifyingChild

/-- T-16, s. 224.14. The child condition is a classified statutory alternative. -/
def spouseAtDeath (marriedOrInCivilUnion judgeUnmarriedAndNotInCivilUnion qualifyingChild :
    Prop) (cohabitationYears : Rat) : Prop :=
  marriedOrInCivilUnion ∨
    (judgeUnmarriedAndNotInCivilUnion ∧
      (3 ≤ cohabitationYears ∨ (1 ≤ cohabitationYears ∧ qualifyingChild)))

/-- T-16, s. 224.15. Gate for applying the first paragraph of s. 224.10. -/
def reduceHypotheticalSpouseBasis (ageAtDeath : Nat) (eligibleUnderParagraphThree : Prop) :
    Prop :=
  ageAtDeath < 65 ∧ ¬ eligibleUnderParagraphThree

inductive SpousePensionElection where
  | sixtyPercent
  | twoThirds

/-- T-16, s. 224.16. Returns the reduced judge pension and the elected spouse pension. -/
def electedPensionAmounts (amount : Rat) (election : SpousePensionElection) : Rat × Rat :=
  match election with
  | .sixtyPercent =>
    let reduced := amount * 965 / 1000
    (reduced, reduced * 3 / 5)
  | .twoThirds =>
    let reduced := amount * 943 / 1000
    (reduced, reduced * 2 / 3)

def spouseElectionDeemedNeverMade (diedInOffice alreadyEntitled hasEligibleSpouse : Prop) :
    Prop :=
  diedInOffice ∧ ¬ alreadyEntitled ∧ ¬ hasEligibleSpouse

/-- T-16, s. 224.17. In the spouse-death branch the basis includes the required indexation. -/
def pensionPerEligibleChild (basis : Rat) (spouseReceivesPension : Bool)
    (children : Nat) : Option Rat :=
  let individual := basis * (if spouseReceivesPension then 1 else 2) / 10
  match children with
  | 0 => none
  | count + 1 =>
    some (if 4 < count + 1 then individual * 4 / mkRat (Int.ofNat (count + 1)) 1 else individual)

/-- T-16, ss. 224.18 and 224.19. Student and incapacity facts are legally classified. -/
def childInitiallyEligible (dependentAtDeath designatedFullTimeStudent qualifyingIncapacity :
    Prop) (age : Nat) : Prop :=
  dependentAtDeath ∧
    (age < 18 ∨ (18 ≤ age ∧ age < 25 ∧ designatedFullTimeStudent) ∨ qualifyingIncapacity)

def childLaterEligible (wouldHaveBeenDependent satisfiesOrAgainSatisfiesStatutoryCondition :
    Prop) (age : Nat) : Prop :=
  age < 25 ∧ wouldHaveBeenDependent ∧ satisfiesOrAgainSatisfiesStatutoryCondition

def adultChildPensionContinues (fullTimeStudent qualifyingIncapacity : Prop) (age : Nat) :
    Prop :=
  (age < 25 ∧ fullTimeStudent) ∨ qualifyingIncapacity

/-- T-16, ss. 224.20 and 224.21. Dates and the legally relevant event are classified inputs. -/
def childInitialPaymentStart (spouseActualOrHypotheticalStart : Nat) : Nat :=
  spouseActualOrHypotheticalStart

def survivorPaymentEnds (firstDayOfMonthAfterLoss : Nat) : Nat := firstDayOfMonthAfterLoss

/-- T-16, s. 224.22. Contributions include applicable interest to the first payment. -/
def refundAfterLastPension (lastPensionCeased : Bool)
    (contributionsWithInterest totalPaidIncludingSupplementary : Rat) : Option Rat :=
  if lastPensionCeased && decide (totalPaidIncludingSupplementary < contributionsWithInterest)
  then some (contributionsWithInterest - totalPaidIncludingSupplementary)
  else none

/-- T-16, s. 224.23, first paragraph. Rate from the Québec Pension Plan Act. -/
def annuallyIndexedPension (pension indexIncreaseRate : Rat) : Rat :=
  pension + pension * indexIncreaseRate

/-- T-16, s. 224.24. Exemption during qualifying salary replacement. -/
def deemedPaidForRefund (exempt qualifyingSalaryReplacement : Prop) : Prop :=
  exempt ∧ qualifyingSalaryReplacement

/-- T-16, s. 224.25. Government-authorized exercise of judicial functions after retirement. -/
def retiredJudicialPensionContinuesWithoutIncrease (retired authorized : Prop) : Prop :=
  retired ∧ authorized

def salaryDeductionForCoveredOffice (pension supplementary : Rat) : Rat :=
  pension + supplementary

/-- T-16, s. 224.26. The ordinary partition provisions also apply to qualifying refunds. -/
def partitionRulesApplyAfterRefund (qualifyingRefund : Prop) (refundDate : Nat) : Prop :=
  qualifyingRefund ∧ 20001231 < refundDate

/-- T-16, s. 224.27. Section 245 arbitration. -/
def pensionDisputeArbitrable (arisesFromApplicationOfPart : Prop) : Prop :=
  arisesFromApplicationOfPart

/-- T-16, s. 224.28. The exception retains protection for half the amount. -/
def unseizableAmount (paidOrRefunded : Rat) (qualifyingException : Bool) : Rat :=
  if qualifyingException then paidOrRefunded / 2 else paidOrRefunded

/-- T-16, s. 224.29. The interest regulation may cover contributions paid or transferred. -/
def interestRulemakingApplies (contributionPaid contributionTransferred : Prop) : Prop :=
  contributionPaid ∨ contributionTransferred

/-- T-16, s. 224.30. The application and date of qualifying credited service are distinct. -/
def presidingJusticeTransferEligible (heldOfficeOnReferenceDate managementPlanService : Prop)
    (serviceDate applicationReceiptDate : Nat) : Prop :=
  heldOfficeOnReferenceDate ∧ managementPlanService ∧
    20040630 ≤ serviceDate ∧ applicationReceiptDate ≤ 20200316

def managementPlanActuarialFloor (contributionsWithInterest alternativeValuation : Rat) : Rat :=
  if contributionsWithInterest ≤ alternativeValuation then alternativeValuation
  else contributionsWithInterest

/-- T-16, s. 224.30.1. The deferred annuity at age 65 follows an eligible transfer. -/
def otherManagementBenefitsTransferEligible (creditedUnder224_30 excludedOfficeBenefits : Prop)
    (applicationDate : Nat) : Prop :=
  creditedUnder224_30 ∧ ¬ excludedOfficeBenefits ∧ applicationDate ≤ 20200316

/-- T-16, s. 224.31, in addition to the same conditions as for the deceased. -/
def spouseMaySubstituteTransferApplication (isSpouse sameConditions priorApplication : Prop)
    (deathDate : Nat) : Prop :=
  isSpouse ∧ sameConditions ∧ ¬ priorApplication ∧ 20161231 < deathDate ∧ deathDate < 20200317

/-- T-16, s. 224.32. All components are the qualifying amounts actually transferred. -/
def transferredContributionTotal (paid exempt accruedInterest : Rat) : Rat :=
  paid + exempt + accruedInterest

/-- T-16, s. 224.33. Credits under the equivalent Montréal plan as of 31 March 2024. -/
def montrealPriorServiceCredited (inOfficeOnReferenceDate creditedInEquivalentPlan : Prop) :
    Prop :=
  inOfficeOnReferenceDate ∧ creditedInEquivalentPlan

/-- T-16, s. 224.34. Only contributions paid or excused before 1 April 2024. -/
def montrealContributionDeemedPaid (judgeOfMontrealCourt equivalentPlan paidOrExempt : Prop)
    (contributionDate : Nat) : Prop :=
  judgeOfMontrealCourt ∧ equivalentPlan ∧ paidOrExempt ∧ contributionDate < 20240401

end QuebecLaw.CourtsOfJustice.JudicialPensionBenefitsAndTransfers
