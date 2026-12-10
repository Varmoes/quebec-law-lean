import Std.Internal.Rat

namespace QuebecLaw.TaxationAct.Provisions2691To2710

open Std.Internal (Rat)

structure Context where
  sectionApplies : String → Prop

/-- Section 693. The order applies to the applicable titles and sections in this list. -/
def statutoryDeductionOrder : List String :=
  ["Title I.0.0.1", "694.0.1", "694.0.2", "737.17", "737.18.12",
    "726.29", "726.43", "726.43.1", "726.43.2", "Title V", "Title VI.8", "Title V.1",
    "Title VI.2", "Title VI.3", "Title VI.3.1", "Title VI.3.2", "Title VI.3.2.1",
    "Title VI.3.2.2", "Title VI.3.2.3", "Title VII", "Title VII.0.1", "Title VI.5",
    "Title VI.5.1", "725.1.2", "737.16", "737.18.10", "737.18.11", "737.18.17.5",
    "737.18.17.17", "737.18.40", "737.18.44", "737.21", "737.22.0.0.3", "737.22.0.0.7",
    "737.22.0.3", "737.22.0.4.7", "737.22.0.7", "737.22.0.10", "737.22.0.13",
    "737.25", "737.28", "726.28", "726.42"]

def deductionsFollowStatutoryOrder (c : Context) (appliedProvisions : List String) : Prop :=
  c.sectionApplies "693" ∧ appliedProvisions.Sublist statutoryDeductionOrder

def separateReturnDeductionCap (c : Context)
    (sameIndividual qualifyingSeparateReturn sameCalendarYear : Prop)
    (totalClaimed withoutSeparateReturns : Nat) : Prop :=
  c.sectionApplies "693.1" ∧ sameIndividual ∧ qualifyingSeparateReturn ∧
    sameCalendarYear ∧ totalClaimed ≤ withoutSeparateReturns

/-- Section 693.2(b), ordinary rule. The ordered proportions are verified for the relevant periods. -/
def interposedPartnershipAmount (c : Context)
    (interpositionAndFiscalPeriodsQualify titleSixEleven section693Point3ExcludesRule
      corporateSection714Alternative : Prop)
    (directMemberProportion givenPartnershipAmount deemedShare : Rat)
    (interposedProportions : List Rat) : Prop :=
  c.sectionApplies "693.2" ∧ interpositionAndFiscalPeriodsQualify ∧ ¬ titleSixEleven ∧
    ¬ section693Point3ExcludesRule ∧ ¬ corporateSection714Alternative ∧
    interposedProportions ≠ [] ∧
    deemedShare = (interposedProportions.foldl (· * ·) directMemberProportion) * givenPartnershipAmount

def partnershipInterpositionRuleExcluded (c : Context)
    (ministerOpinionOnArrangement ministerOpinionOnPurposeOfLargerDeduction : Prop) : Prop :=
  c.sectionApplies "693.3" ∧ ministerOpinionOnArrangement ∧ ministerOpinionOnPurposeOfLargerDeduction

/-- Section 693.4(a), replacement without a different date specified by the new document. -/
def certificateReplacementEffect (c : Context)
    (qualifyingReplacement excludedTitle moreSpecificRule newDocumentProvidesOtherwise : Prop)
    (originalEffective originalIssue newDeemedEffective newDeemedIssue : Nat) : Prop :=
  c.sectionApplies "693.4" ∧ qualifyingReplacement ∧ ¬ excludedTitle ∧ ¬ moreSpecificRule ∧
    ¬ newDocumentProvidesOtherwise ∧ newDeemedEffective = originalEffective ∧
    newDeemedIssue = originalIssue

/-- Section 693.5, before the prescribed rounding of the factor. -/
def rawIndexingFactor (currentIndex previousIndex : Rat) : Rat :=
  currentIndex / previousIndex - 1

def indexedDeductionBaseBeforeDollarRounding (c : Context)
    (verifiedIndexingFactor : Prop) (taxationYear : Nat) (priorUnroundedBase factor updatedBase : Rat) : Prop :=
  c.sectionApplies "693.5" ∧ 2014 < taxationYear ∧ verifiedIndexingFactor ∧
    updatedBase = priorUnroundedBase + priorUnroundedBase * factor

/-- Section 693.5, averaging the twelve monthly Canadian CPI values before rounding. -/
def twelveMonthCpi (monthlyIndices : List Rat) : Rat :=
  monthlyIndices.foldl (· + ·) 0 / 12

private def roundNonnegativeToThousandth (amount : Rat) : Rat :=
  Std.Internal.mkRat (1000 * amount + 1 / 2).floor 1000

/-- Positive CPI and nonnegative indexing factor branch of the prescribed rounding rules. -/
def indexedDeductionBaseWithRounding (c : Context)
    (verifiedCanadianMonthlyIndices : Prop) (taxationYear : Nat)
    (currentMonths previousMonths : List Rat) (priorUnroundedBase : Rat) (roundedBase : Int) : Prop :=
  let currentIndex := roundNonnegativeToThousandth (twelveMonthCpi currentMonths)
  let previousIndex := roundNonnegativeToThousandth (twelveMonthCpi previousMonths)
  let factor := roundNonnegativeToThousandth (rawIndexingFactor currentIndex previousIndex)
  c.sectionApplies "693.5" ∧ 2014 < taxationYear ∧ verifiedCanadianMonthlyIndices ∧
    currentMonths.length = 12 ∧ previousMonths.length = 12 ∧ 0 < previousIndex ∧
    previousIndex ≤ currentIndex ∧ 0 ≤ priorUnroundedBase ∧
    roundedBase = (priorUnroundedBase + priorUnroundedBase * factor + 1 / 2).floor

def priorFederalDeductionDeemedGranted (c : Context)
    (priorYear federalDeductionGranted noQuebecPartTaxLiability correspondingProvision : Prop) : Prop :=
  c.sectionApplies "694" ∧ priorYear ∧ federalDeductionGranted ∧
    noQuebecPartTaxLiability ∧ correspondingProvision

/-- Section 694.0.0.1, the ordinary inclusion before any election for preceding eligible years. -/
def childCareBenefitOrdinaryInclusion (c : Context) (hasYearEndSpouse : Bool)
    (individualIncome spouseIncome : Int) (individualBenefits spouseBenefits inclusion : Nat) : Prop :=
  c.sectionApplies "694.0.0.1" ∧
    inclusion =
      (if !hasYearEndSpouse || individualIncome ≤ spouseIncome then individualBenefits else 0) +
      (if hasYearEndSpouse && individualIncome < spouseIncome then spouseBenefits else 0)

def bankruptcyRuleExcludedForBenefitIncome (c : Context)
    (yearEndSpouse individualBankruptDuringYear spouseBankruptDuringYear : Prop) : Prop :=
  c.sectionApplies "694.0.0.2" ∧ yearEndSpouse ∧
    (individualBankruptDuringYear ∨ spouseBankruptDuringYear)

def disabilitySavingsPaymentInclusion (c : Context)
    (registeredPlanPaymentReceivedDuringYear : Prop) (extentUnder905Point0Point14 inclusion : Nat) : Prop :=
  c.sectionApplies "694.0.0.3" ∧ registeredPlanPaymentReceivedDuringYear ∧
    inclusion = extentUnder905Point0Point14

/-- Section 694.0.1 uses a $300 threshold. Monetary amounts are in cents. -/
def priorYearDeductionInclusion (c : Context)
    (qualifyingDeductionForEligiblePrecedingYears : Prop) (attributableCents inclusionCents : Nat) : Prop :=
  c.sectionApplies "694.0.1" ∧ qualifyingDeductionForEligiblePrecedingYears ∧
    30000 ≤ attributableCents ∧ inclusionCents = attributableCents

def repaymentPreviouslyRelievedInclusion (c : Context)
    (deductedRepaymentOfPriorIncludedAmount : Prop) (qualifyingPortion inclusion : Nat) : Prop :=
  c.sectionApplies "694.0.2" ∧ deductedRepaymentOfPriorIncludedAmount ∧
    inclusion = qualifyingPortion

end QuebecLaw.TaxationAct.Provisions2691To2710
