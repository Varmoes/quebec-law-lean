namespace QuebecLaw.AutomobileInsurance.LaterContributionPayments

/-- Verify the archived version and any savings applicable to the facts. -/
structure HistoricalContext where
  archivedVersionApplies : Prop

def revocationDateYYYYMMDD : Nat := 20181001

/-- Section 28. Models the eligibility gate for deducting unused contribution. -/
def driverCreditAvailable (ctx : HistoricalContext)
    (priorLicenceRevoked entitledToRefund didNotSeekRefund withinThreeYears : Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (priorLicenceRevoked ∧ entitledToRefund ∧ didNotSeekRefund ∧
    withinThreeYears)

/-- Section 29. Models an already established monthly amount and subtraction of the final month. -/
def learnerIssueContribution (ctx : HistoricalContext)
    (monthlyCents billableCalendarMonths : Nat) (chargeCents : Nat) : Prop :=
  ctx.archivedVersionApplies ∧ (chargeCents = monthlyCents * (billableCalendarMonths - 1))

/-- Section 30. Models the sum of class-based and interlock contributions from independently calculated inputs. -/
def probationaryIssueContribution (ctx : HistoricalContext)
    (classContribution interlockContribution totalContribution : Nat) : Prop :=
  ctx.archivedVersionApplies ∧ (totalContribution = classContribution + interlockContribution)

/-- Section 31. Models proration for the component for licences bearing classes 4A, 4B, 4C or 5 and no motorcycle class specified in paragraph 1(a). -/
def probationary92_0_1ClassCharge (ctx : HistoricalContext)
    (monthlyCents authorizedMonthsIncludingParts totalCents : Nat) : Prop :=
  ctx.archivedVersionApplies ∧ (totalCents = monthlyCents * (authorizedMonthsIncludingParts -
    1))

/-- Section 32. Models when the recalculation regime applies. -/
def postSection180ProbationaryIssue (ctx : HistoricalContext)
    (previousProbationaryLicenceRevokedOrRightSuspendedUnder180 laterObtainsProbationaryLicence
    : Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (previousProbationaryLicenceRevokedOrRightSuspendedUnder180 ∧
    laterObtainsProbationaryLicence)

/-- Section 33. Models the trigger for applying section 32 without first-paragraph subparagraph 2. -/
def usesSection32ExcludingParagraph2 (ctx : HistoricalContext)
    (cancellationAtRequest revocationUnder187_1Or191_2 laterProbationaryLicence : Prop) : Prop
    :=
  ctx.archivedVersionApplies ∧ ((cancellationAtRequest ∨ revocationUnder187_1Or191_2) ∧
    laterProbationaryLicence)

/-- Section 34. Models the credit conditions for a later probationary licence. -/
def probationaryCreditAvailable (ctx : HistoricalContext)
    (previousProbationaryLicenceRevoked entitledToRefund didNotSeekRefund withinThreeYears :
    Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (previousProbationaryLicenceRevoked ∧ entitledToRefund ∧
    didNotSeekRefund ∧ withinThreeYears)

/-- Section 35. Models the printed base contribution in cents before indexation. The result is a numerator over 12. -/
def interlockRestrictedChargeExact (ctx : HistoricalContext)
    (authorizationMonthsIncludingParts totalCentsNumerator : Nat) : Prop :=
  ctx.archivedVersionApplies ∧ (totalCentsNumerator = 11551 * (authorizationMonthsIncludingParts
    - 1))

/-- Section 36. Models proration for a qualifying classes 1–5 restricted licence. -/
def livelihoodClassCharge (ctx : HistoricalContext)
    (monthlyCents authorizedMonthsIncludingParts totalCents : Nat) : Prop :=
  ctx.archivedVersionApplies ∧ (totalCents = monthlyCents * (authorizedMonthsIncludingParts -
    1))

/-- Section 37. Models the sum of month-specific contributions excluding the last month. -/
def livelihoodMotorcycleCharge (ctx : HistoricalContext)
    (monthlyContributionsBeforeFinalMonth : List Nat) (totalCents : Nat) : Prop :=
  ctx.archivedVersionApplies ∧ (totalCents = monthlyContributionsBeforeFinalMonth.sum)

/-- Section 38. Models component addition and the demerit cap in the motorcycle calculation. -/
def combinedLivelihoodRestrictedCharge (ctx : HistoricalContext)
    (classCharge motorcycleCharge demeritPoints pointsUsed totalCents : Nat) : Prop :=
  ctx.archivedVersionApplies ∧ (pointsUsed = min demeritPoints 3 ∧ totalCents = classCharge +
    motorcycleCharge)

/-- Section 39. Models a credit on issue of a restricted licence. -/
def restrictedIssueCreditAvailable (ctx : HistoricalContext)
    (previousLicenceRevoked entitledToRefund didNotSeekRefund withinThreeYears : Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (previousLicenceRevoked ∧ entitledToRefund ∧ didNotSeekRefund ∧
    withinThreeYears)

/-- Section 40. Models the entitlement to request a refund, subject to licence exclusions. -/
def mayRequestPartialLicenceRefund (ctx : HistoricalContext)
    (holderOrHeirOrLegatee qualifyingCancellationRevocationOrSuspension excludedLicence : Prop)
    : Prop :=
  ctx.archivedVersionApplies ∧ (holderOrHeirOrLegatee ∧
    qualifyingCancellationRevocationOrSuspension ∧ ¬ excludedLicence)

/-- Section 41. Models the sum of motorcycle contributions over qualifying full months. -/
def motorcycleOnlyRefund (ctx : HistoricalContext)
    (wholeUnusedMonthContributions : List Nat) (refundCents : Nat) : Prop :=
  ctx.archivedVersionApplies ∧ (refundCents = wholeUnusedMonthContributions.sum)

/-- Section 42. Models the sum of refund components. -/
def combinedLicenceRefund (ctx : HistoricalContext)
    (classes1Through5Refund motorcycleRefund totalRefund : Nat) : Prop :=
  ctx.archivedVersionApplies ∧ (totalRefund = classes1Through5Refund + motorcycleRefund)

/-- Section 43. Models the refund gate when classes 1–5 are removed from a mixed licence. -/
def mayRequestRefundForClasses1Through5 (ctx : HistoricalContext)
    (mixedLicence notLearner classCancellationRequestedOrSuspended : Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (mixedLicence ∧ notLearner ∧
    classCancellationRequestedOrSuspended)

/-- Section 44. Models the refund gate when motorcycle classes are removed from a mixed licence. -/
def mayRequestRefundForMotorcycleClasses (ctx : HistoricalContext)
    (mixedLicence notLearner motorcycleClassCancellationRequestedOrSuspended : Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (mixedLicence ∧ notLearner ∧
    motorcycleClassCancellationRequestedOrSuspended)

/-- Section 45. Models rounding by the third decimal place. -/
def roundsContributionToCents (ctx : HistoricalContext)
    (thousandthsOfDollar roundedCents : Nat) : Prop :=
  ctx.archivedVersionApplies ∧ (roundedCents = (thousandthsOfDollar + 5) / 10)

/-- Section 46. Models the default annual start year and a guard for the statutory exceptions. -/
def generalIndexationStarts (ctx : HistoricalContext)
    (year : Nat) (inGeneralList exceptionApplies : Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (2017 ≤ year ∧ inGeneralList ∧ ¬ exceptionApplies)

/-- Section 47. Models the start year for rates in sections 8, 9, 10, 17 and 27. -/
def specifiedRateIndexationStarts (ctx : HistoricalContext)
    (year : Nat) (inSpecifiedSections : Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (2016 ≤ year ∧ inSpecifiedSections)

/-- Section 48. Models applying the section 49 rounded ratio and rounding the resulting cents. -/
def indexedContributionMatches (ctx : HistoricalContext)
    (baseCents ratioThousandths indexedCents : Nat) : Prop :=
  ctx.archivedVersionApplies ∧ (indexedCents = (baseCents * ratioThousandths + 500) / 1000)

/-- Section 49. Models the year of the September cutoff for averaging monthly data. -/
def cpiReferenceYearMatches (ctx : HistoricalContext)
    (indexYear referenceSeptemberYear : Nat) : Prop :=
  ctx.archivedVersionApplies ∧ (referenceSeptemberYear + 1 = indexYear)

/-- Section 50. Models the printed 2017 cap for specified motorcycles. -/
def motorcycle2017CapComplies (ctx : HistoricalContext)
    (dueYear amountCents : Nat) (specifiedCombustionOrElectricMotorcycle : Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (dueYear = 2017 → specifiedCombustionOrElectricMotorcycle →
    amountCents ≤ 37871)

/-- Section 51. Models disregarding the 2017 cap for the subsequent indexation base. -/
def subsequentMotorcycleIndexUsesUncappedBase (ctx : HistoricalContext)
    (year baseCents amountComputedWithoutCap : Nat) (specifiedMotorcycle : Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (2018 ≤ year ∧ specifiedMotorcycle ∧ baseCents =
    amountComputedWithoutCap)

/-- Section 52. Models the annual Gazette Part 1 publication duty. -/
def publicationDutyComplies (ctx : HistoricalContext)
    (indexedContributionsPublishedInGazettePart1 : Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (indexedContributionsPublishedInGazettePart1)

/-- Section 53. Models the four saving cases for r. 3.1 as it read September 30, 2015. -/
def formerRegulationSaved (ctx : HistoricalContext)
    (driveRetentionDueBefore2016 registrationAndRightObtainedBefore2016
    holderContributionDueBefore2016 licenceEffectiveBefore2016 : Prop) : Prop :=
  ctx.archivedVersionApplies ∧ (driveRetentionDueBefore2016 ∨
    registrationAndRightObtainedBefore2016 ∨ holderContributionDueBefore2016 ∨
    licenceEffectiveBefore2016)

end QuebecLaw.AutomobileInsurance.LaterContributionPayments
