import Std

namespace QuebecLaw.QuebecPensionPlan.Provisions217To288

/-- R-9, s. 105.1. Models accident-indemnity comparison and the payable difference. -/
def automobileDisabilityPensionDifference (verifiedApplicableVersion : Prop)
    (otherwisePayable indemnity pension : Nat) : Prop :=
  verifiedApplicableVersion ∧ (indemnity < otherwisePayable ∧ pension + indemnity = otherwisePayable)

/-- R-9, s. 105.2. Models the short-month exception to the indemnity exclusion. -/
def shortIndemnityNonExclusion (verifiedApplicableVersion : Prop)
    (monthBefore65OrDeathMonth : Prop) (indemnityDays : Nat) : Prop :=
  verifiedApplicableVersion ∧ (indemnityDays < 16 ∧ ¬ monthBefore65OrDeathMonth)

/-- R-9, s. 105.3. Models the preserved application of sections 105.1 and 105.2. -/
def preserveIndemnityTreatmentWhenNotRecoverable (verifiedApplicableVersion : Prop)
    (reducedOrCancelled priorBenefitsNonRecoverable applyAsUnchanged : Prop) : Prop :=
  verifiedApplicableVersion ∧ (reducedOrCancelled ∧ priorBenefitsNonRecoverable → applyAsUnchanged)

/-- R-9, s. 106. Models contribution-count tests for verified windows, including the two-year case through the two-payment test. -/
def ordinaryDisabilityContributionGate (verifiedApplicableVersion : Prop)
    (disabled : Prop) (age periodYears paidYears paidLastThree paidLastTen paidLastSix : Nat) : Prop :=
  verifiedApplicableVersion ∧ (disabled ∧ age < 65 ∧ ((age < 60 ∧ ((2 ≤ paidLastThree) ∨ (5 ≤ paidLastTen) ∨ (2 ≤ paidYears ∧ periodYears ≤ 2 * paidYears))) ∨ (60 ≤ age ∧ 3 ≤ paidLastSix)))

/-- R-9, s. 106.1. Models the historical age and date gates. -/
def legacyDisabilityAgeAndDate (verifiedApplicableVersion : Prop)
    (ceasedGainfulWorkOrBecameIncapableBeforeJuly1993 : Prop) (age : Nat) : Prop :=
  verifiedApplicableVersion ∧ (60 ≤ age ∧ age < 65 ∧ ceasedGainfulWorkOrBecameIncapableBeforeJuly1993)

/-- R-9, s. 106.2. Models the bar when a similar plan pays a retirement pension. -/
def similarPlanRetirementBarsDisability (verifiedApplicableVersion : Prop)
    (similarRetirementPensionPayable disabilityPensionQualified : Prop) : Prop :=
  verifiedApplicableVersion ∧ (similarRetirementPensionPayable → ¬ disabilityPensionQualified)

/-- R-9, s. 106.3. Models the statutory qualifying age. -/
def retirementPensionAge (verifiedApplicableVersion : Prop)
    (age : Nat) : Prop :=
  verifiedApplicableVersion ∧ (60 ≤ age)

/-- R-9, s. 107. Models ordinary qualifying year-count branches. -/
def ordinarySurvivorContributionGate (verifiedApplicableVersion : Prop)
    (periodYears paidYears : Nat) : Prop :=
  verifiedApplicableVersion ∧ ((3 ≤ paidYears ∧ periodYears ≤ 3 * paidYears) ∨ 10 ≤ paidYears)

/-- R-9, s. 107.0.1. Models the post-2012 death and post-1997 contribution year gates where contributions are in a later year than the last contributory year. -/
def survivorLateContributionSubstitutionWindow (verifiedApplicableVersion : Prop)
    (ordinaryCountInsufficient : Prop) (deathYear paymentYear lastContributoryYear : Nat) : Prop :=
  verifiedApplicableVersion ∧ (ordinaryCountInsufficient ∧ 2012 < deathYear ∧ 1997 < paymentYear ∧ lastContributoryYear < paymentYear)

/-- R-9, s. 107.1. Models the entry conditions for potential family-benefit relief. -/
def familyBenefitContributionReliefTrigger (verifiedApplicableVersion : Prop)
    (receivedFamilyBenefits missingRequiredContributions verifiedRelevantBenefitClass : Prop) : Prop :=
  verifiedApplicableVersion ∧ (receivedFamilyBenefits ∧ missingRequiredContributions ∧ verifiedRelevantBenefitClass)

/-- R-9, s. 108. Models separate benefit count limits per deceased contributor. -/
def oneBenefitPerDeceasedContributor (verifiedApplicableVersion : Prop)
    (spousePensions deathBenefits : Nat) : Prop :=
  verifiedApplicableVersion ∧ (spousePensions ≤ 1 ∧ deathBenefits ≤ 1)

/-- R-9, s. 108.1. Models prevention of a second concurrent survivor pension under this Act. -/
def concurrentSpousePensionBar (verifiedApplicableVersion : Prop)
    (existingSpousePensionUnderThisOrSimilarPlan secondSpousePensionPayable : Prop) : Prop :=
  verifiedApplicableVersion ∧ (existingSpousePensionUnderThisOrSimilarPlan → ¬ secondSpousePensionPayable)

/-- R-9, s. 108.2. Models comparison on application for two pensions under this Act. -/
def greaterSpousePensionElection (verifiedApplicableVersion : Prop)
    (otherwiseEligibleForBoth applicationMade : Prop) (firstAmount secondAmount chosenAmount : Nat) : Prop :=
  verifiedApplicableVersion ∧ (otherwiseEligibleForBoth ∧ applicationMade ∧ chosenAmount = max firstAmount secondAmount)

/-- R-9, s. 108.3. Models restored eligibility for a verified month after the cutoff. -/
def historicRemarriageSurvivorRestoration (verifiedApplicableVersion : Prop)
    (ceasedByRemarriageByEndOf1983 otherwiseMeetsConditionsInLaterMonth : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ceasedByRemarriageByEndOf1983 ∧ otherwiseMeetsConditionsInLaterMonth)

/-- R-9, s. 108.4. Models computation as though entitlement had continued. -/
def computeRestoredPensionWithoutBreak (verifiedApplicableVersion : Prop)
    (underSection108point3 computedAsContinuous : Prop) : Prop :=
  verifiedApplicableVersion ∧ (underSection108point3 → computedAsContinuous)

/-- R-9, s. 114. Models the bar applicable when death occurs within one year and neither exception is established. -/
def shortMarriageSurvivorException (verifiedApplicableVersion : Prop)
    (deathWithinYear agencySatisfiedHealthOrDeFactoException payable : Prop) : Prop :=
  verifiedApplicableVersion ∧ (deathWithinYear ∧ ¬ agencySatisfiedHealthOrDeFactoException → ¬ payable)

/-- R-9, s. 116. Models the boundary between basic and adjusted benefits. -/
def basicBenefitBeforeIndexing (verifiedApplicableVersion : Prop)
    (calculatedUnderDivision beforeSection119Adjustment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (calculatedUnderDivision ∧ beforeSection119Adjustment)

/-- R-9, s. 116.1. Models the monthly base earnings scaling relation before rounding. -/
def baseEarningsAdjustedRatio (verifiedApplicableVersion : Prop)
    (unadjusted averageMPE monthMPE adjusted : Nat) : Prop :=
  verifiedApplicableVersion ∧ (0 < monthMPE ∧ adjusted * monthMPE = unadjusted * averageMPE)

/-- R-9, s. 116.1.1. Models first additional earnings scaling before rounding. -/
def firstAdditionalEarningsAdjustedRatio (verifiedApplicableVersion : Prop)
    (unadjusted averageMPE monthMPE adjusted : Nat) : Prop :=
  verifiedApplicableVersion ∧ (0 < monthMPE ∧ adjusted * monthMPE = unadjusted * averageMPE)

/-- R-9, s. 116.1.2. Models second additional earnings scaling before rounding. -/
def secondAdditionalEarningsAdjustedRatio (verifiedApplicableVersion : Prop)
    (unadjusted averageMPE monthMPE adjusted : Nat) : Prop :=
  verifiedApplicableVersion ∧ (0 < monthMPE ∧ adjusted * monthMPE = unadjusted * averageMPE)

/-- R-9, s. 116.2. Models the larger-of divisor and exact average before rounding. -/
def averageBaseMonthlyEarnings (verifiedApplicableVersion : Prop)
    (includedMonths statutoryBasicMonths earningsTotal average : Nat) : Prop :=
  verifiedApplicableVersion ∧ (0 < max includedMonths statutoryBasicMonths ∧ average * max includedMonths statutoryBasicMonths = earningsTotal)

/-- R-9, s. 116.2.1. Models the standard denominator before rounding. -/
def ordinaryFirstAdditionalMonthlyAverage (verifiedApplicableVersion : Prop)
    (computedTotal average : Nat) : Prop :=
  verifiedApplicableVersion ∧ (480 * average = computedTotal)

/-- R-9, s. 116.2.2. Models the standard denominator before rounding. -/
def ordinarySecondAdditionalMonthlyAverage (verifiedApplicableVersion : Prop)
    (computedTotal average : Nat) : Prop :=
  verifiedApplicableVersion ∧ (480 * average = computedTotal)

/-- R-9, s. 116.3. Models the earnings comparison, benefit and minimum period guards for eligible exclusion categories. -/
def lowEarningsBaseMonthExclusion (verifiedApplicableVersion : Prop)
    (qualifyingExclusionCategory benefitsBeneficiary : Prop) (earnings priorAverage remainingMonths basicMonths : Nat) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingExclusionCategory ∧ benefitsBeneficiary ∧ earnings < priorAverage ∧ basicMonths ≤ remainingMonths)

/-- R-9, s. 116.3.1. Models the definition’s reduction cross-reference and age boundary. -/
def partialIndemnityDefinition (verifiedApplicableVersion : Prop)
    (industrialAccidentIncomeReplacement reducedUnderSection49Paragraph1 : Prop) (receiptAge : Nat) : Prop :=
  verifiedApplicableVersion ∧ (industrialAccidentIncomeReplacement ∧ reducedUnderSection49Paragraph1 ∧ receiptAge < 65)

/-- R-9, s. 116.3.2. Models the two base classes of income replacement month. -/
def wholeCalendarMonthIncomeReplacement (verifiedApplicableVersion : Prop)
    (allMonthPartialIndemnity indemnityMonthOutsideIndemnityPeriod : Prop) : Prop :=
  verifiedApplicableVersion ∧ (allMonthPartialIndemnity ∨ indemnityMonthOutsideIndemnityPeriod)

/-- R-9, s. 116.3.3. Models the ordinary minimum series length. -/
def ordinaryIncomeReplacementPeriod (verifiedApplicableVersion : Prop)
    (consecutiveReplacementMonths : Nat) : Prop :=
  verifiedApplicableVersion ∧ (24 ≤ consecutiveReplacementMonths)

/-- R-9, s. 116.4. Models the capped 15% exclusion count with fractions rounded up. -/
def dropoutMonthCount (verifiedApplicableVersion : Prop)
    (includedMonths excludedMonths : Nat) : Prop :=
  verifiedApplicableVersion ∧ (120 < includedMonths ∧ excludedMonths = min ((15 * includedMonths + 99) / 100) (includedMonths - 120))

/-- R-9, s. 116.5. Models the historical earnings-year window. -/
def historicalPostPeriodEarningsSubstitutionWindow (verifiedApplicableVersion : Prop)
    (verifiedPostPeriodCoveredEarnings : Prop) (earningsYear : Nat) : Prop :=
  verifiedApplicableVersion ∧ (verifiedPostPeriodCoveredEarnings ∧ 1997 < earningsYear ∧ earningsYear < 2008)

/-- R-9, s. 116.6. Models annual average MPE multiplied by 25% and divided by 12 before rounding. -/
def maximumBaseRetirementPension (verifiedApplicableVersion : Prop)
    (averageMPE maximumMonthlyBase : Nat) : Prop :=
  verifiedApplicableVersion ∧ (48 * maximumMonthlyBase = averageMPE)

/-- R-9, s. 117. Models the 1967 Index mean using the 12 verified monthly values ending 30 June 1966. -/
def initialPensionIndexAverage (verifiedApplicableVersion : Prop)
    (cpiSum index1967 : Nat) : Prop :=
  verifiedApplicableVersion ∧ (12 * index1967 = cpiSum)

/-- R-9, s. 118. Models permission trigger for using the data available on 1 December. -/
def incompleteCPIDataPermission (verifiedApplicableVersion : Prop)
    (dataIncompleteOnDecemberFirst : Prop) : Prop :=
  verifiedApplicableVersion ∧ (dataIncompleteOnDecemberFirst)

/-- R-9, s. 119. Models the ordinary index ratio before other adjustments and rounding. -/
def ordinaryBenefitIndexRatio (verifiedApplicableVersion : Prop)
    (amount previousIndex followingIndex adjusted : Nat) : Prop :=
  verifiedApplicableVersion ∧ (0 < previousIndex ∧ adjusted * previousIndex = amount * followingIndex)

/-- R-9, s. 119.1. Models publication requirements. Both editions list the 2026 index of 163.6 and adjustment of 2.0%. -/
def annualPensionIndexPublishing (verifiedApplicableVersion : Prop)
    (publishedIndexAndAdjustmentInGazette beforeJanuaryFirst : Prop) : Prop :=
  verifiedApplicableVersion ∧ (publishedIndexAndAdjustmentInGazette ∧ beforeJanuaryFirst)

/-- R-9, s. 120. Models the 25%, 8.33% and 33.33% components before rounding. -/
def basicRetirementPensionComponents (verifiedApplicableVersion : Prop)
    (base firstAdditional secondAdditional monthlyBasic : Nat) : Prop :=
  verifiedApplicableVersion ∧ (10000 * monthlyBasic = 2500 * base + 833 * firstAdditional + 3333 * secondAdditional)

/-- R-9, s. 120.1. Models the statutory entry condition for age-based adjustment. -/
def retirementAgeAdjustmentTrigger (verifiedApplicableVersion : Prop)
    (payableOnSixtyFifthBirthday : Prop) : Prop :=
  verifiedApplicableVersion ∧ (¬ payableOnSixtyFifthBirthday)

/-- R-9, s. 120.3. Models onset on 1 January of the following year. -/
def postPeriodAdditionalRetirementPensionStart (verifiedApplicableVersion : Prop)
    (verifiedPostPeriodEarnings startsJanuaryFirst : Prop) (earningsYear paymentYear : Nat) : Prop :=
  verifiedApplicableVersion ∧ (verifiedPostPeriodEarnings ∧ 2007 < earningsYear ∧ paymentYear = earningsYear + 1 ∧ startsJanuaryFirst)

/-- R-9, s. 120.4. Models the base earnings exclusion branch for section 98 amounts from 2013. -/
def excludeSpecifiedBaseUnadjustedEarnings (verifiedApplicableVersion : Prop)
    (year : Nat) (excludedFromVerifiedYearBaseEarnings : Prop) : Prop :=
  verifiedApplicableVersion ∧ (2013 ≤ year → excludedFromVerifiedYearBaseEarnings)

/-- R-9, s. 123. Models under-60 flat amount plus 75% of the variable total before rounding. -/
def under60DisabilityMonthlyComponents (verifiedApplicableVersion : Prop)
    (age flat componentTotal basicMonthly : Nat) : Prop :=
  verifiedApplicableVersion ∧ (age < 60 ∧ 4 * basicMonthly = 4 * flat + 3 * componentTotal)

/-- R-9, s. 124. Models ordinary $25 scaling with index inputs before rounding. -/
def ordinaryIndexBasedFlatDisabilityBenefit (verifiedApplicableVersion : Prop)
    (referenceIndex benefitYearIndex flat : Nat) : Prop :=
  verifiedApplicableVersion ∧ (0 < referenceIndex ∧ flat * referenceIndex = 25 * benefitYearIndex)

/-- R-9, s. 125. Models the positive difference on transition using the previous payable amount as adjusted when necessary. -/
def disabilityTransitionDifferenceAt60 (verifiedApplicableVersion : Prop)
    (previousAdjusted totalNew difference : Nat) : Prop :=
  verifiedApplicableVersion ∧ (totalNew < previousAdjusted ∧ totalNew + difference = previousAdjusted)

/-- R-9, s. 127. Models closing of the contribution periods at the end of the disability onset month. -/
def disabilityContributoryEndMonthUnder60 (verifiedApplicableVersion : Prop)
    (age disabilityMonth closingMonth : Nat) : Prop :=
  verifiedApplicableVersion ∧ (age < 60 ∧ closingMonth = disabilityMonth)

/-- R-9, s. 128. Models the ordinary $2,500 death benefit after 1997. -/
def ordinaryDeathBenefitSince1998 (verifiedApplicableVersion : Prop)
    (deathYear benefit : Nat) (qualifiedOnlyUnderSpecialBranch : Prop) : Prop :=
  verifiedApplicableVersion ∧ (1998 ≤ deathYear ∧ ¬ qualifiedOnlyUnderSpecialBranch ∧ benefit = 2500)

/-- R-9, s. 132. Models the need to recompute upon a change. -/
def recalculateSurvivorPensionOnChange (verifiedApplicableVersion : Prop)
    (beneficiarySituationChanged monthlyBasicRecalculated : Prop) : Prop :=
  verifiedApplicableVersion ∧ (beneficiarySituationChanged → monthlyBasicRecalculated)

/-- R-9, s. 133. Models the weighted amount given an independently established flat benefit. -/
def survivorUnder65WithoutOtherPension (verifiedApplicableVersion : Prop)
    (age : Nat) (otherPensionPayable : Prop) (base firstAdditional secondAdditional flat basicMonthly : Nat) : Prop :=
  verifiedApplicableVersion ∧ (age < 65 ∧ ¬ otherPensionPayable ∧ 8 * basicMonthly = 3 * base + 4 * firstAdditional + 4 * secondAdditional + 8 * flat)

/-- R-9, s. 133.1. Models the two ordinary dependent-child routes. -/
def dependentChildResidenceOrMaintenance (verifiedApplicableVersion : Prop)
    (residesWithChild maintainedUnderPrescribedConditions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (residesWithChild ∨ maintainedUnderPrescribedConditions)

/-- R-9, s. 134. Models shares for qualified spouses from age 65 without retirement pension before rounding. -/
def survivor65WithoutRetirementPension (verifiedApplicableVersion : Prop)
    (age : Nat) (retirementPayable : Prop) (base firstAdditional secondAdditional basicMonthly : Nat) : Prop :=
  verifiedApplicableVersion ∧ (65 ≤ age ∧ ¬ retirementPayable ∧ 10 * basicMonthly = 6 * base + 5 * firstAdditional + 5 * secondAdditional)

/-- R-9, s. 135. Models aggregation using independently verified E and F inputs. -/
def survivorWithDisabilityPensionTotal (verifiedApplicableVersion : Prop)
    (disabilityPayable retirementPayable : Prop) (computedE computedF firstAdditional secondAdditional basicMonthly : Int) : Prop :=
  verifiedApplicableVersion ∧ (disabilityPayable ∧ ¬ retirementPayable ∧ 2 * basicMonthly = 2 * min computedE computedF + firstAdditional + secondAdditional)

/-- R-9, s. 136. Models aggregation using independently verified G and H inputs. -/
def survivorUnder65WithRetirementPensionTotal (verifiedApplicableVersion : Prop)
    (age : Nat) (retirementPaid : Prop) (computedG computedH firstAdditional secondAdditional basicMonthly : Int) : Prop :=
  verifiedApplicableVersion ∧ (age < 65 ∧ retirementPaid ∧ 2 * basicMonthly = 2 * min computedG computedH + firstAdditional + secondAdditional)

/-- R-9, s. 136.1. Models capped aggregation and nested min/max from verified inputs. -/
def survivor65WithRetirementPensionTotal (verifiedApplicableVersion : Prop)
    (age : Nat) (retirementPayable : Prop) (computedCap computedE computedF firstAdditional secondAdditional basicMonthly : Int) : Prop :=
  verifiedApplicableVersion ∧ (65 ≤ age ∧ retirementPayable ∧ 2 * basicMonthly = 2 * min computedCap (max computedE computedF) + firstAdditional + secondAdditional)

/-- R-9, s. 137. Models excluded parts when the deceased contributor’s retirement pension was payable. -/
def baseSurvivorPortionExclusion (verifiedApplicableVersion : Prop)
    (retirementPayableAtDeath excludedFirstAndSecondAdditionalParts : Prop) : Prop :=
  verifiedApplicableVersion ∧ (retirementPayableAtDeath → excludedFirstAndSecondAdditionalParts)

/-- R-9, s. 137.1. Models component isolation when the retirement pension was payable. -/
def firstAdditionalSurvivorPortionExclusion (verifiedApplicableVersion : Prop)
    (retirementPayableAtDeath excludedBaseAndSecondAdditionalParts : Prop) : Prop :=
  verifiedApplicableVersion ∧ (retirementPayableAtDeath → excludedBaseAndSecondAdditionalParts)

/-- R-9, s. 137.2. Models component isolation when the retirement pension was payable. -/
def secondAdditionalSurvivorPortionExclusion (verifiedApplicableVersion : Prop)
    (retirementPayableAtDeath excludedBaseAndFirstAdditionalParts : Prop) : Prop :=
  verifiedApplicableVersion ∧ (retirementPayableAtDeath → excludedBaseAndFirstAdditionalParts)

end QuebecLaw.QuebecPensionPlan.Provisions217To288
