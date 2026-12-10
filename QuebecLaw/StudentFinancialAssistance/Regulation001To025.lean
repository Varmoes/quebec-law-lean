import Std.Internal.Rat

namespace QuebecLaw.StudentFinancialAssistance.Regulation001To025

open Std.Internal (Rat mkRat)

private def lesser (a b : Rat) : Rat := if a ≤ b then a else b

private def positivePart (amount : Rat) : Rat := if amount ≤ 0 then 0 else amount

/-- Verify the applicable edition and section for the allocation year. -/
structure Context where
  sectionApplies : Nat → Prop

/-- Section 1. Employment percentage and omission when the initial assistance is at or below the loan threshold. -/
def studentContribution (c : Context) (priorAid belowLoanThreshold : Bool) (employmentAfterExemptions otherIncome scholarships amount : Rat) : Prop :=
  c.sectionApplies 1 ∧
    (amount = (if belowLoanThreshold then 0 else (if priorAid then 1/2 else 2/5) * employmentAfterExemptions) + otherIncome + scholarships)

/-- Section 2. Monthly amount for verified eligible months. -/
def maximumIncomeProtection (c : Context) (eligibleMonths : Nat) (amount : Rat) : Prop :=
  c.sectionApplies 2 ∧
    (amount = 1800 * (mkRat eligibleMonths 1))

/-- Section 3. Employment income exemption capped at 30 percent of protection. -/
def basicEmploymentExemption (c : Context) (employment protection amount : Rat) : Prop :=
  c.sectionApplies 3 ∧
    (amount = lesser employment (3/10 * protection))

/-- Section 4. Additional exemption and 70 percent cap. -/
def additionalEmploymentExemption (c : Context) (qualifyingCircumstance : Prop) (employment protection amount : Rat) : Prop :=
  c.sectionApplies 4 ∧
    (qualifyingCircumstance ∧ amount = lesser (7/20 * protection + 7/20 * employment) (7/10 * protection))

/-- Section 5. Alternative five-percent exemption and protection cap. -/
def alternativeEmploymentExemption (c : Context) (qualifiesUnderFour : Prop) (employment protection amount : Rat) : Prop :=
  c.sectionApplies 5 ∧
    (¬ qualifiesUnderFour ∧ amount = lesser (employment / 20) (protection / 20))

/-- Section 6. Scholarships above $7,500, excluding education savings plans. -/
def scholarshipIncome (c : Context) (verifiedScholarshipsExcludingEducationSavings amount : Rat) : Prop :=
  c.sectionApplies 6 ∧
    (amount = positivePart (verifiedScholarshipsExcludingEducationSavings - 7500))

/-- Section 7. University-credit rate and conditional supplement. -/
def universityCreditReduction (c : Context) (recognizedWithinPriorFourMonths : Prop) (eligibleAwaySupplement : Bool) (credits : Nat) (amount : Rat) : Prop :=
  c.sectionApplies 7 ∧
    (recognizedWithinPriorFourMonths ∧ amount = 255 * (mkRat credits 1) + (if eligibleAwaySupplement then 120 * (mkRat credits 1) else 0))

/-- Section 8. Amount by which the section 7 reduction decreases, with cap before multiplying by units. -/
def employmentReductionAdjustment (c : Context) (employment protection units amount : Rat) : Prop :=
  c.sectionApplies 8 ∧
    (amount = lesser (employment / 40) protection * units)

/-- Section 9. Worker reduction with lesser-of month and employment measures. -/
def awayWorkerReduction (c : Context) (qualifyingWorkerWithoutSectionFourExemption : Prop) (adjustedEligibleMonths employment amount : Rat) : Prop :=
  c.sectionApplies 9 ∧
    (qualifyingWorkerWithoutSectionFourExemption ∧ amount = 380 * lesser adjustedEligibleMonths (employment / 1800))

/-- Section 10. Reduction by one eighth per qualifying pre-May month. -/
def mayEnrollmentReduction (c : Context) (ceasesEnrollmentAsOfMay : Prop) (eligibleEarlierMonths : Nat) (contribution reduction : Rat) : Prop :=
  c.sectionApplies 10 ∧
    (ceasesEnrollmentAsOfMay ∧ reduction = contribution * (mkRat eligibleEarlierMonths 1) / 8)

/-- Section 11. Contribution exclusion for eligible ministerial training students. -/
def trainingContributionExclusion (c : Context) (ministerialTraining qualifyingInstitutionAndStudies : Prop) : Prop :=
  c.sectionApplies 11 ∧
    (ministerialTraining ∧ qualifyingInstitutionAndStudies)

/-- Section 12. Combined parental income for contribution computation. -/
def combinedParentIncome (c : Context) (firstParent secondParent combined : Rat) : Prop :=
  c.sectionApplies 12 ∧
    (combined = firstParent + secondParent)

/-- Section 13. Current or last resident parent, with student designation when neither. -/
def separatedParentsIncome (c : Context) (separated livedWithEitherSinceSeparation : Prop) (residedWithParentIncome designatedParentIncome amount : Rat) : Prop :=
  c.sectionApplies 13 ∧
    (separated ∧ ((livedWithEitherSinceSeparation ∧ amount = residedWithParentIncome) ∨ (¬ livedWithEitherSinceSeparation ∧ amount = designatedParentIncome)))

/-- Section 14. Sponsor contribution route when parents do not reside in Canada at allocation-year start. -/
def sponsorContributionRoute (c : Context) (parentsDoNotResideInCanadaAtStart : Prop) : Prop :=
  c.sectionApplies 14 ∧
    (parentsDoNotResideInCanadaAtStart)

/-- Section 15. Assessed income, applicable retirement adjustments and qualifying parental or sponsor benefits. -/
def adjustedFamilyIncome (c : Context) (assessedIncome transferredRetirement deductibleLockedInTransfer qualifyingChildOrFamilyBenefits amount : Rat) : Prop :=
  c.sectionApplies 15 ∧
    (amount = assessedIncome - transferredRetirement - deductibleLockedInTransfer + qualifyingChildOrFamilyBenefits)

/-- Section 16. Current-year income replaces prior income on decrease of at least ten percent for positive baseline. -/
def currentYearIncomeSwitch (c : Context) (prior current : Rat) : Prop :=
  c.sectionApplies 16 ∧
    (0 < prior ∧ 10 * current ≤ 9 * prior)

/-- Section 17. Per qualifying child and major-functional-deficiency exemptions. -/
def parentOrSponsorExemptions (c : Context) (qualifyingOtherChildren : Nat) (majorFunctionalDeficiency : Bool) (amount : Rat) : Prop :=
  c.sectionApplies 17 ∧
    (amount = 3804 * (mkRat qualifyingOtherChildren 1) + (if majorFunctionalDeficiency then 3231 else 0))

/-- Section 18. Spousal contribution exemption for a student with a major functional deficiency. -/
def spouseExemption (c : Context) (majorFunctionalDeficiency : Prop) (amount : Rat) : Prop :=
  c.sectionApplies 18 ∧
    (majorFunctionalDeficiency ∧ amount = 3231)

/-- Section 19. Division by positive count verified under parent, sponsor or spouse rule. -/
def familyContributionDivision (c : Context) (studentCount : Nat) (contribution perStudent : Rat) : Prop :=
  c.sectionApplies 19 ∧
    (0 < studentCount ∧ perStudent = contribution / (mkRat studentCount 1))

/-- Section 20. Contribution weighted at 12.5 percent per month for enrollment of at most seven months. -/
def shortEnrollmentFamilyContribution (c : Context) (enrolledMonths : Nat) (base amount : Rat) : Prop :=
  c.sectionApplies 20 ∧
    (enrolledMonths ≤ 7 ∧ amount = base * (mkRat enrolledMonths 1) / 8)

/-- Section 21. Selected exclusions for non-adoption decision or placement and tutorship. -/
def placementOrTutorshipContributionExclusion (c : Context) (placement adoption tutorship : Prop) : Prop :=
  c.sectionApplies 21 ∧
    (((placement ∧ ¬ adoption) ∨ tutorship))

/-- Section 22. Québec university study route including reduced-credit deficiency threshold. -/
def quebecUniversityNoFamilyContribution (c : Context) (years credits : Nat) (sameCourse quebecStudies deemedFullTimeByDeficiency : Prop) : Prop :=
  c.sectionApplies 22 ∧
    (quebecStudies ∧ sameCourse ∧ 3 ≤ years ∧ ((deemedFullTimeByDeficiency ∧ 45 ≤ credits) ∨ (¬ deemedFullTimeByDeficiency ∧ 90 ≤ credits)))

/-- Section 23. Seven categories of allowable expense. -/
def allowableExpenseClass (c : Context) (school living transportation childLiving childCare outlyingArea prescribedHealth : Prop) : Prop :=
  c.sectionApplies 23 ∧
    (school ∨ living ∨ transportation ∨ childLiving ∨ childCare ∨ outlyingArea ∨ prescribedHealth)

/-- Section 24. First full-time month cut-off at the 16th day. -/
def expenseAllocationFirstStudyMonth (c : Context) (firstMonth : Bool) (studyStartDay : Nat) (otherwiseEligible : Prop) : Prop :=
  c.sectionApplies 24 ∧
    (otherwiseEligible ∧ (firstMonth = false ∨ studyStartDay < 16))

/-- Section 25. Adjacent-year full-time study windows. -/
def adjacentYearExpenseWindow (c : Context) (onlyPriorJulyAndAugustFullTime onlyFollowingSeptemberAndOctoberFullTime : Prop) : Prop :=
  c.sectionApplies 25 ∧
    (onlyPriorJulyAndAugustFullTime ∨ onlyFollowingSeptemberAndOctoberFullTime)

end QuebecLaw.StudentFinancialAssistance.Regulation001To025
