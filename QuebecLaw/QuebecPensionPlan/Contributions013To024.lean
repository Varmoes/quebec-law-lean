import Std.Internal.Rat

namespace QuebecLaw.QuebecPensionPlan.Contributions013To024

open Std.Internal

/-- The caller verifies the edition and any governing transitional rules for the facts. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

/-- R-9, r. 2, s. 9. Deduction on a covered transfer uses the destination establishment for the full pay period. -/
def midPeriodTransferDeduction (law : Applicability)
    (duringPayPeriod sameEmployer crossesQuebecBoundary similarOutsidePlan : Prop)
    (destinationFullPeriodDeduction actual : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (duringPayPeriod ∧ sameEmployer ∧ crossesQuebecBoundary ∧ similarOutsidePlan ∧ actual = destinationFullPeriodDeduction)

/-- R-9, r. 2, s. 10. Conditions for taking account of required deductions from the previous employer. -/
def priorEmployerDeductionsMayBeCounted (law : Applicability)
    (transferUnderSection81h currentCalculationUnder8Or83 sameYearRemuneration correctContributionCategory usedRequiredPriorDeduction : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (transferUnderSection81h ∧ currentCalculationUnder8Or83 ∧ sameYearRemuneration ∧ correctContributionCategory ∧ usedRequiredPriorDeduction)

/-- R-9, r. 2, s. 11. Prescribed annual return for covered wages subject to payment or deduction. -/
def employerAnnualReturnRequired (law : Applicability)
    (section50FourthParagraphWages owesEmployerContribution mustDeductContribution filedAnnuallyInPrescribedForm : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((section50FourthParagraphWages ∧ (owesEmployerContribution ∨ mustDeductContribution)) → filedAnnuallyInPrescribedForm)

/-- R-9, r. 2, s. 11.1. Prescribed return for either covered health remuneration category. -/
def healthRemunerationAnnualReturn (law : Applicability)
    (remunerationUnderGovernanceAct remunerationUnderSection303 filedAnnuallyInPrescribedForm : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((remunerationUnderGovernanceAct ∨ remunerationUnderSection303) → filedAnnuallyInPrescribedForm)

/-- R-9, r. 2, s. 11.2. Applies Title XL of the Taxation regulation with necessary modifications. -/
def returnSubjectToTaxRegulation (law : Applicability)
    (returnUnderThisDivision followsAdaptedTitleXL : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (returnUnderThisDivision → followsAdaptedTitleXL)

/-- R-9, r. 2, s. 13. First publication of the specified revised June statistic triggers prompt computation. -/
def maximumEarningsComputationTrigger (law : Applicability)
    (publishedByStatisticsCanada firstRevision precedingYearJune promptComputation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((publishedByStatisticsCanada ∧ firstRevision ∧ precedingYearJune) → promptComputation)

/-- R-9, r. 2, s. 14. Arithmetic mean of the period's monthly statistics, requiring a nonempty period. -/
def meanMonthlyWages (law : Applicability)
    (monthlyAverages : List Rat)
    (average : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (monthlyAverages.length > 0 ∧ average = monthlyAverages.foldl (· + ·) 0 / (mkRat (Int.ofNat monthlyAverages.length) 1))

/-- R-9, r. 2, s. 16. Half-up rounding of a nonnegative amount in cents. -/
def roundedMoneyAmount (law : Applicability)
    (wholeCents rounded : Nat)
    (fractionalCent : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (0 ≤ fractionalCent ∧ fractionalCent < 1 ∧ rounded = wholeCents + (if fractionalCent < 1/2 then 0 else 1))

/-- R-9, r. 2, s. 17. Fourth-digit rounding for a ratio expressed in thousandths, including carry. -/
def roundedRatioThousandths (law : Applicability)
    (wholeThousandths fourthDigit rounded : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (fourthDigit ≤ 9 ∧ rounded = wholeThousandths + (if 4 < fourthDigit then 1 else 0))

end QuebecLaw.QuebecPensionPlan.Contributions013To024
