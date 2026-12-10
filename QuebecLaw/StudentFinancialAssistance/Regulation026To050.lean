/-! Partial models for A-13.3,R.1 archive positions 26–50. -/

namespace QuebecLaw.StudentFinancialAssistance.Regulation026To050

/-- Section 26. Six exclusion routes and first full-time month living expense exception. -/
def monthlyExpenseExclusion (applies : Prop) (ordinaryLastResortOrEmploymentBenefit otherGovernmentEducationAid unemploymentAndFederalTraining provincialEmploymentTraining inCustody : Prop) (cooperativeTrainingMonths : Nat) : Prop :=
  applies ∧ (ordinaryLastResortOrEmploymentBenefit ∨ otherGovernmentEducationAid ∨ unemploymentAndFederalTraining ∨ provincialEmploymentTraining ∨ inCustody ∨ 3 ≤ cooperativeTrainingMonths)

/-- Section 26. Six exclusion routes and first full-time month living expense exception. -/
def firstStudyMonthLivingExpenseException (applies : Prop) (ordinaryLastResortOrEmploymentBenefit firstFullTimeMonth notResidingOrDeemedWithParentsOrSponsor : Prop) : Prop :=
  applies ∧ (ordinaryLastResortOrEmploymentBenefit ∧ firstFullTimeMonth ∧ notResidingOrDeemedWithParentsOrSponsor)

/-- Section 26. Six exclusion routes and first full-time month living expense exception. -/
def firstStudyMonthLivingExpenseDollars : Nat :=
  348

/-- Section 27. Deemed enrollment routes up to four months. -/
def deemedEnrollmentEligible (applies : Prop) (seriousExceptionalSituation majorFunctionalDeficiency cohabitsWithChild qualifyingLimitedWorkCapacity verifiedEpisodicDisorder : Prop) (pregnancyWeeks deemedMonths : Nat) : Prop :=
  applies ∧ ((seriousExceptionalSituation ∨ majorFunctionalDeficiency ∨ cohabitsWithChild ∨ qualifyingLimitedWorkCapacity ∨ verifiedEpisodicDisorder ∨ 20 ≤ pregnancyWeeks) ∧ deemedMonths ≤ 4)

/-- Section 28. Election at beginning or end of allocation year. -/
def studentMayElectNoExpensePeriod (applies : Prop) (informedMinister consecutiveMonths beginningOrEndOfAllocationYear : Prop) : Prop :=
  applies ∧ (informedMinister ∧ consecutiveMonths ∧ beginningOrEndOfAllocationYear)

/-- Section 29. Fee cap and three-month threshold for materials allocation. -/
def schoolFeeCapMet (applies : Prop) (fourMonthPeriod : Prop) (feeDollars : Nat) : Prop :=
  applies ∧ (fourMonthPeriod ∧ feeDollars ≤ 6000)

/-- Section 29. Fee cap and three-month threshold for materials allocation. -/
def materialsAllocationPeriodEligible (applies : Prop) (fullTimeMonthsInPeriod : Nat) : Prop :=
  applies ∧ (3 ≤ fullTimeMonthsInPeriod)

/-- Section 29.1. Requested loan allocation of $500 per four-month period, separate from assistance computation. -/
def trainingMaterialsLoanEligible (applies : Prop) (requested loanEligible : Prop) : Prop :=
  applies ∧ (requested ∧ loanEligible)

/-- Section 29.1. Requested loan allocation of $500 per four-month period, separate from assistance computation. -/
def trainingMaterialsLoanDollars (fourMonthPeriods : Nat) : Nat :=
  500 * fourMonthPeriods

/-- Section 29.2. Loan threshold routes and credit-based multiplication. -/
def specialUniversityAllocationEligible (applies : Prop) (quebecUniversity firstPortionMatch recomputedContribution section54PortionMatches : Prop) : Prop :=
  applies ∧ (quebecUniversity ∧ ((¬ recomputedContribution ∧ firstPortionMatch) ∨ (recomputedContribution ∧ section54PortionMatches)))

/-- Section 29.2. Loan threshold routes and credit-based multiplication. -/
def specialUniversityAllocationCents (credits verifiedIndexedRateCents : Nat) : Nat :=
  credits * verifiedIndexedRateCents

/-- Section 29.3. Difference between special allocation and lower bursary for eligible student. -/
def compensatoryLoanEligible (applies : Prop) (quebecUniversity : Prop) (bursary specialAllocation : Nat) : Prop :=
  applies ∧ (quebecUniversity ∧ bursary < specialAllocation)

/-- Section 29.3. Difference between special allocation and lower bursary for eligible student. -/
def compensatoryLoanAmount (bursary specialAllocation : Nat) : Nat :=
  specialAllocation - bursary

/-- Section 30. Monthly living expenses based on actual or deemed residence and deemed enrollment. -/
def monthlyLivingExpenseClassification (applies : Prop) (monthInAllocationYear residenceStatusResolved deemedEnrollmentStatusResolved : Prop) : Prop :=
  applies ∧ (monthInAllocationYear ∧ residenceStatusResolved ∧ deemedEnrollmentStatusResolved)

/-- Section 31. Contribution and proximity or transit trigger deemed residence. -/
def deemedToResideWithParentsOrSponsor (applies : Prop) (deemedContribution sameMunicipality areaLinkedByPublicTransit statutoryException : Prop) : Prop :=
  applies ∧ (deemedContribution ∧ (sameMunicipality ∨ areaLinkedByPublicTransit) ∧ ¬ statutoryException)

/-- Section 32. Monthly standard rate and deemed-enrollment base plus 10 percent earnings up to $291. -/
def standardLivingExpenseDollars (withParentsOrSponsor : Bool) : Nat :=
  if withParentsOrSponsor then 663 else 1416

/-- Section 32. Monthly standard rate and deemed-enrollment base plus 10 percent earnings up to $291. -/
def deemedEnrollmentLivingExpenseDecicents (withParentsOrSponsor : Bool) (monthlyEmploymentIncomeCents : Nat) : Nat :=
  (if withParentsOrSponsor then 372000 else 1125000) + min monthlyEmploymentIncomeCents 291000

/-- Section 33. Single-parent addition and shared custody threshold. -/
def singleParentAdditionEligible (applies : Prop) (noSpouse cohabitsWithChild custodyShared : Prop) (custodyPercent : Nat) : Prop :=
  applies ∧ (noSpouse ∧ cohabitsWithChild ∧ (custodyShared → 25 ≤ custodyPercent))

/-- Section 33. Single-parent addition and shared custody threshold. -/
def singleParentAdditionDollars (childAdultOrNoFamilyAllowance : Bool) : Nat :=
  if childAdultOrNoFamilyAllowance then 594 else 215

/-- Section 34. Eligibility and monthly rate with annual cap. -/
def trainingLivingExpenseEligible (applies : Prop) (requiredTraining ordinaryResidenceUnavailable noSpouse : Prop) (consecutiveTrainingMonths : Nat) : Prop :=
  applies ∧ (requiredTraining ∧ ordinaryResidenceUnavailable ∧ ¬ (noSpouse ∧ 3 ≤ consecutiveTrainingMonths))

/-- Section 34. Eligibility and monthly rate with annual cap. -/
def trainingLivingExpenseDollars (trainingMonths : Nat) : Nat :=
  min (603 * trainingMonths) 2810

/-- Section 35. Actual residence and transit condition, $121 per eligible month. -/
def landTransportationEligible (applies : Prop) (actuallyResidesWithParentsOrSponsor cannotUsePublicTransit : Prop) : Prop :=
  applies ∧ (actuallyResidesWithParentsOrSponsor ∧ cannotUsePublicTransit)

/-- Section 35. Actual residence and transit condition, $121 per eligible month. -/
def landTransportationDollars (eligibleMonths : Nat) : Nat :=
  121 * eligibleMonths

/-- Section 36. Québec locations without road link. -/
def airTransportationEligible (applies : Prop) (domicileInQuebec institutionInQuebec noRoadLink : Prop) : Prop :=
  applies ∧ (domicileInQuebec ∧ institutionInQuebec ∧ noRoadLink)

/-- Section 36. Québec locations without road link. -/
def fundedEconomyReturnTrips (enrolledFourMonthPeriods : Nat) : Nat :=
  2 * min enrolledFourMonthPeriods 2

/-- Section 37. Adult child route and shared custody minimum. -/
def adultChildLivingExpensesEligible (applies : Prop) (qualifyingAdultChild fullTimeStudies noneOfActSection4Conditions hasNoChild cohabits deemedContribution : Prop) : Prop :=
  applies ∧ (qualifyingAdultChild ∧ fullTimeStudies ∧ noneOfActSection4Conditions ∧ hasNoChild ∧ (cohabits ∨ deemedContribution))

/-- Section 37. Adult child route and shared custody minimum. -/
def childExpenseMeetsCustodyThreshold (applies : Prop) (custodyShared : Prop) (custodyPercent : Nat) : Prop :=
  applies ∧ (custodyShared → 25 ≤ custodyPercent)

/-- Section 38. Age gate and 21.5 multiplier, in quarter-cent units before rounding. -/
def childDayCareAgeEligible (applies : Prop) (handicappedChildSupplementPaid : Prop) (age : Nat) : Prop :=
  applies ∧ (age < 12 ∨ (12 ≤ age ∧ age ≤ 17 ∧ handicappedChildSupplementPaid))

/-- Section 38. Age gate and 21.5 multiplier, in quarter-cent units before rounding. -/
def childDayCarePaymentQuarterCents (sharedCustody : Bool) (custodyPercent contributionCents : Nat) : Nat :=
  if sharedCustody then (if custodyPercent < 50 then 0 else if custodyPercent = 50 then 43 * contributionCents else 86 * contributionCents) else 86 * contributionCents

/-- Section 40. Two outlying area routes and $93 monthly / $742 annual caps. -/
def outlyingAreaExpenseEligible (applies : Prop) (institutionInOutlyingArea deemedContribution notDeemedResiding quebecInstitution parentsOrSponsorInOutlyingArea : Prop) : Prop :=
  applies ∧ ((institutionInOutlyingArea ∧ deemedContribution ∧ notDeemedResiding) ∨ (quebecInstitution ∧ parentsOrSponsorInOutlyingArea))

/-- Section 40. Two outlying area routes and $93 monthly / $742 annual caps. -/
def outlyingAreaExpenseDollars (eligibleMonths : Nat) : Nat :=
  min (93 * eligibleMonths) 742

/-- Section 41. Eligibility and per-person two-year allocation. -/
def orthesisExpenseEligible (applies : Prop) (visualOrthesisPurchased qualifyingBeneficiary notOtherwiseReimbursed : Prop) : Prop :=
  applies ∧ (visualOrthesisPurchased ∧ qualifyingBeneficiary ∧ notOtherwiseReimbursed)

/-- Section 41. Eligibility and per-person two-year allocation. -/
def orthesisPerPersonTwoYearAmountDollars : Nat :=
  235

/-- Section 42. Eligibility and two archived amount readings. -/
def medicalExpenseEligible (applies : Prop) (listedMedicine prescribedChiropractic qualifyingBeneficiary notOtherwiseReimbursed : Prop) : Prop :=
  applies ∧ ((listedMedicine ∨ prescribedChiropractic) ∧ qualifyingBeneficiary ∧ notOtherwiseReimbursed)

/-- Section 42. Eligibility and two archived amount readings. -/
def medicalExpenseFrenchCents (eligibleMonthlyExpenseCents : Nat) : Nat :=
  eligibleMonthlyExpenseCents - 1600

/-- Section 42. Eligibility and two archived amount readings. -/
def medicalExpenseEnglishLiteralCents (eligibleMonthlyExpenseCents : Nat) : Nat :=
  1600 - eligibleMonthlyExpenseCents

/-- Section 43. Eligible expenses paid during interruption move to full-time resumption month, subject to §§41–42. -/
def interruptPeriodExpensesMayCarryToResumption (applies : Prop) (fullTimeResumed qualifiedExpensesPaidDuringBreak : Prop) (interruptionMonths : Nat) : Prop :=
  applies ∧ (fullTimeResumed ∧ qualifiedExpensesPaidDuringBreak ∧ interruptionMonths ≤ 4)

/-- Section 44. Eligibility and supplement arithmetic in half-cent units before applicable rounding. -/
def interruptionSupplementEligible (applies : Prop) (priorProgramAid noStudentContribution resumedBeforeYearEnd section28ElectionEliminatesAnyMonth : Prop) (interruptionMonths : Nat) : Prop :=
  applies ∧ (priorProgramAid ∧ noStudentContribution ∧ resumedBeforeYearEnd ∧ ¬ section28ElectionEliminatesAnyMonth ∧ interruptionMonths ≤ 4)

/-- Section 44. Eligibility and supplement arithmetic in half-cent units before applicable rounding. -/
def interruptionSupplementTwiceCents (amountSections7To9 amountSections2To5 sections1Items2And3 employmentIncome : Nat) : Nat :=
  (2 * amountSections7To9 + amountSections2To5) - (2 * sections1Items2And3 + employmentIncome)

end QuebecLaw.StudentFinancialAssistance.Regulation026To050
