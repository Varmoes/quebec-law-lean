namespace QuebecLaw.AssemblyEmployment.Provisions001To092

/-- Applicability of the archived rule to the facts is supplied separately. -/
def inApplicableEdition (editionVerified rule : Prop) : Prop :=
  editionVerified ∧ rule

/-- C-52.1, s. 1. Archived base annual indemnity of $131,766. -/
def archivedIndemnityBaseDollars (baseDollars : Nat) : Prop :=
  baseDollars = 131766

/-- C-52.1, s. 6. Ordinary annual indemnity and allowance through statutory election interval. -/
def electionToDissolutionPay (wasElected memberAtDissolution dateInPrescribedInterval : Prop) : Prop :=
  wasElected ∧ memberAtDissolution ∧ dateInPrescribedInterval

/-- C-52.1, s. 7. Only higher supplemental indemnity where entitled to two. -/
def multipleSupplementaryIndemnities (first second : Nat) : Nat :=
  max first second

/-- C-52.1, s. 9. Salary characterization for C-25.01 art. 698. -/
def salaryTreatmentForSeizure (chapterOneIndemnityOrTransitionAllowance : Prop) : Prop :=
  chapterOneIndemnityOrTransitionAllowance

/-- C-52.1, s. 10. Archived $17,650 net allowance target before later adjustment. -/
def expenseAllowanceGrossUp (grossCents hypotheticalTaxCents : Nat) : Prop :=
  grossCents = 1765000 + hypotheticalTaxCents

/-- C-52.1, s. 11. January 1 rate calculated from the two December CPI values. -/
def expenseAllowanceAdjustmentRate (latestMonthCpi previousYearSameMonthCpi numerator denominator : Int) : Prop :=
  0 < previousYearSameMonthCpi ∧ numerator = latestMonthCpi - previousYearSameMonthCpi ∧ denominator = previousYearSameMonthCpi

/-- C-52.1, s. 11.1. Shared proportional reduction during qualifying incarceration. -/
def incarcerationReductionProportion (qualifyingPrisonTerm : Prop) (incarceratedDays annualDays affectedAmount reduction : Nat) : Prop :=
  qualifyingPrisonTerm ∧ 0 < annualDays ∧ incarceratedDays ≤ annualDays ∧ reduction * annualDays = affectedAmount * incarceratedDays

/-- C-52.1, s. 12. Transition allowance eligibility on defeat, non-candidacy or qualifying resignation. -/
def transitionAllowanceGrounds (defeated completedTermDidNotRun resigns seriousFamilyMatterOrMajorHealthIssue : Prop) : Prop :=
  defeated ∨ completedTermDidNotRun ∨ (resigns ∧ seriousFamilyMatterOrMajorHealthIssue)

/-- C-52.1, s. 12.1. Opportunity to be heard and written notice of decision. -/
def ethicsDecisionProcedure (heardOrOpportunityGiven sentWrittenDecisionToMemberAndSecretaryGeneral : Prop) : Prop :=
  heardOrOpportunityGiven ∧ sentWrittenDecisionToMemberAndSecretaryGeneral

/-- C-52.1, s. 13. Exact gross allowance before offsets, two monthly salaries per year of credited service, bounded by four and twelve months. -/
def grossTransitionAllowanceFormula (monthlySalaryCents serviceYearsNumerator serviceYearsDenominator amountCents : Nat) : Prop :=
  0 < serviceYearsDenominator ∧ amountCents * serviceYearsDenominator = min (12 * monthlySalaryCents * serviceYearsDenominator) (max (4 * monthlySalaryCents * serviceYearsDenominator) (2 * monthlySalaryCents * serviceYearsNumerator))

/-- C-52.1, s. 13.1. Covered income statement due within 60 days after payment period. -/
def incomeStatementDeadline (resignedWithFavourableDecision receivedOrWasEntitledToCoveredIncome : Prop) (daysSincePaymentPeriodEnded : Nat) : Prop :=
  resignedWithFavourableDecision ∧ receivedOrWasEntitledToCoveredIncome ∧ daysSincePaymentPeriodEnded ≤ 60

/-- C-52.1, s. 14. Use higher of two prescribed monthly averages. -/
def transitionMonthlySalary (recentTermAverage highestPaidYearsAverage : Nat) : Nat :=
  max recentTermAverage highestPaidYearsAverage

/-- C-52.1, s. 15. Prior credited service excluded after allowance paid for earlier departure. -/
def excludePreviouslyPaidService (serviceBeforeDeparture allowanceAlreadyReceivedForDeparture : Prop) : Prop :=
  serviceBeforeDeparture ∧ allowanceAlreadyReceivedForDeparture

/-- C-52.1, s. 16. Allowance payable on application, single payment or over no more than 36 months. -/
def transitionInstallmentCeiling (applicationAtTermEnd : Prop) (monthsOfPayments : Nat) : Prop :=
  applicationAtTermEnd ∧ monthsOfPayments ≤ 36

/-- C-52.1, s. 17. Payments cease on renewed membership date. -/
def transitionAllowanceStops (beneficiaryAgainBecomesMember : Prop) : Prop :=
  beneficiaryAgainBecomesMember

/-- C-52.1, s. 18. Offset equals §24 plan benefits received during concurrent eligibility. -/
def overlappingDisabilityOffset (benefitsDuringOverlap : Nat) : Nat :=
  benefitsDuringOverlap

/-- C-52.1, s. 19. Post-1991 default participation subject to opt-out. -/
def planParticipationDefault (memberAfter1991 optOutEffective : Prop) : Prop :=
  memberAfter1991 ∧ ¬ optOutEffective

/-- C-52.1, s. 20. Dissolution alone does not end membership for plan purposes, but failure to be re-elected does on election day. -/
def membershipEndsAtFollowingElection (dissolutionOccurred atFollowingElection reElected : Prop) : Prop :=
  dissolutionOccurred ∧ atFollowingElection ∧ ¬ reElected

/-- C-52.1, s. 21. Participation stops December 31 of year age 69 reached. -/
def planParticipationAgeCutoff (atOrAfterDecember31InAge69Year : Prop) : Prop :=
  atOrAfterDecember31InAge69Year

/-- C-52.1, s. 22. Nine percent withholding unless credited equivalent of 25 years. -/
def memberContributionWithholding (has25YearsEquivalent : Bool) (indemnityCents contributionCents : Nat) : Prop :=
  if has25YearsEquivalent then contributionCents = 0 else 100 * contributionCents = 9 * indemnityCents

/-- C-52.1, s. 23. Cap contribution and credit base at relevant income-tax-defined limit for full year. -/
def pensionIndemnityAnnualCap (computedIndemnity taxDefinedBenefitLimitIndemnity : Nat) : Nat :=
  min computedIndemnity taxDefinedBenefitLimitIndemnity

/-- C-52.1, s. 24. Deemed contributions until disability plan benefits end. -/
def deemedDisabilityContributions (ceasedByCoveredDisability stillReceivesPlanBenefits : Prop) : Prop :=
  ceasedByCoveredDisability ∧ stillReceivesPlanBenefits

/-- C-52.1, s. 25. Exact 1.75 percent annual credit for eligible period. -/
def annualPensionCredit (annualIndemnityCents pensionCreditCents : Nat) : Prop :=
  400 * pensionCreditCents = 7 * annualIndemnityCents

/-- C-52.1, s. 26. Credit gate for eligible prior Assembly or federal service. -/
def priorPensionCreditApplication (qualifyingPriorContributions noOtherPensionForPeriod applicationAndPrescribedPayment : Prop) : Prop :=
  qualifyingPriorContributions ∧ noOtherPensionForPeriod ∧ applicationAndPrescribedPayment

/-- C-52.1, s. 27. Redemption of nonparticipating years after application and prescribed payment. -/
def creditForOptOutPeriod (section19Notice excludedServicePeriod applied paidEquivalentContributionsWithInterest : Prop) : Prop :=
  section19Notice ∧ excludedServicePeriod ∧ applied ∧ paidEquivalentContributionsWithInterest

/-- C-52.1, s. 28. Restore earlier credit after repaying §34 amount with interest. -/
def restoreCashedOutCredit (availedOfSection34 applies paysPriorAmountPlusInterest : Prop) : Prop :=
  availedOfSection34 ∧ applies ∧ paysPriorAmountPlusInterest

/-- C-52.1, s. 29. January 1 indexing starts after credited year. -/
def pensionCreditIndexingYear (creditYear indexYear : Nat) : Prop :=
  creditYear < indexYear

/-- C-52.1, s. 30. Pension equals sum of pension credits. -/
def aggregateRetirementPension (credits : List Nat) : Nat :=
  credits.sum

/-- C-52.1, s. 31. Basic early retirement reduction is quarter of one percent per month before age 60. -/
def earlyPensionReductionExact (monthsBeforeAge60 baseCents reductionCents : Nat) : Prop :=
  400 * reductionCents = monthsBeforeAge60 * baseCents

/-- C-52.1, s. 32. Year of December 31 outer limit regardless of continued membership. -/
def latestPensionPaymentStart (age69Year paymentStartYear : Nat) : Prop :=
  paymentStartYear ≤ age69Year

/-- C-52.1, s. 33. Age-60-plus branch starts on cessation regardless of application date. -/
def ordinaryRetirementPaymentStart (ageAtCessation cessationDate proposedStart : Nat) (eligiblePension : Prop) : Prop :=
  60 ≤ ageAtCessation ∧ eligiblePension ∧ proposedStart = cessationDate

/-- C-52.1, s. 34. Actuarial floor for reduced pension. -/
def reducedPensionActuarialFloor (actuarialCents contributionsWithInterestCents : Nat) : Nat :=
  max actuarialCents contributionsWithInterestCents

/-- C-52.1, s. 35. Legacy pension entitlement cohort. -/
def pre1983ServiceTransitionEligibility (memberBefore1983 memberOnJan1_1992 : Prop) : Prop :=
  memberBefore1983 ∧ memberOnJan1_1992

/-- C-52.1, s. 36. Earlier of cessation or age-69 year end for pre-1983 member. -/
def pre1983ServicePensionTiming (memberBefore1983 : Prop) (dateOfCessation age69YearEnd proposedStart : Nat) : Prop :=
  memberBefore1983 ∧ proposedStart = min dateOfCessation age69YearEnd

/-- C-52.1, s. 37. Lifetime pension continuation for pre-1983 cohort. -/
def legislaturePensionContinues (memberBefore1983 ceasedBefore1992 receivingLegislaturePensionDec31_1991 : Prop) : Prop :=
  memberBefore1983 ∧ ceasedBefore1992 ∧ receivingLegislaturePensionDec31_1991

/-- C-52.1, s. 38. Lifetime continuation of then-current pension for distinct transition cohort. -/
def formerPlanPensionContinues (servedAfter1982 ceasedBefore1992 receivedPensionDec31_1991 : Prop) : Prop :=
  servedAfter1982 ∧ ceasedBefore1992 ∧ receivedPensionDec31_1991

/-- C-52.1, s. 39. Marital/civil union or qualifying de facto spouse with three-year or one-year history. -/
def survivorSpouseEligibility (marriedOrCivilUnion neitherMarriedNorCivilUnion deFactoAtDeath childIssuedOrWillIssue : Prop) (yearsPubliclyRecognized : Nat) : Prop :=
  marriedOrCivilUnion ∨ (neitherMarriedNorCivilUnion ∧ deFactoAtDeath ∧ (3 ≤ yearsPubliclyRecognized ∨ (childIssuedOrWillIssue ∧ 1 ≤ yearsPubliclyRecognized)))

/-- C-52.1, s. 40. Exact 60 percent survivor pension. -/
def survivingSpousePensionAmount (basePensionCents survivorCents : Nat) : Prop :=
  5 * survivorCents = 3 * basePensionCents

/-- C-52.1, s. 41. Age and education eligibility at death for child pension. -/
def survivingChildAgeAndStudyGate (ageYears : Nat) (attendsCollegeOrUniversityFullTime : Prop) : Prop :=
  ageYears < 18 ∨ (ageYears < 21 ∧ attendsCollegeOrUniversityFullTime)

/-- C-52.1, s. 42. Commencement event for survivor benefits. -/
def survivorPensionStart (memberDiedWhileServing : Bool) (dateOfDeath pensionPaymentsCeased : Nat) : Nat :=
  if memberDiedWhileServing then dateOfDeath else pensionPaymentsCeased

/-- C-52.1, s. 43. Continuation of spouse and child legacy Legislature Act pensions. -/
def legislatureSurvivorPensionContinues (receivedSpouseOrChildPensionUnderLegislatureActDec31_1991 : Prop) : Prop :=
  receivedSpouseOrChildPensionUnderLegislatureActDec31_1991

/-- C-52.1, s. 44. Continuation of spouse’s December 1991 pension under former Act. -/
def oldActSpousePensionContinues (spouseReceivedPensionUnderThisActDec31_1991 : Prop) : Prop :=
  spouseReceivedPensionUnderThisActDec31_1991

/-- C-52.1, s. 45. Saves L-1 §103.11 and C-52.1 §52 as on December 31, 1991 where previously invoked. -/
def savedLegacyPensionOption (availedOfListedPriorProvisionBefore1992 : Prop) : Prop :=
  availedOfListedPriorProvisionBefore1992

/-- C-52.1, s. 47. Periodic payment on schedule determined under R-10. -/
def pensionPeriodicityCompliance (periodic usesRetirementPlanR10Timing : Prop) : Prop :=
  periodic ∧ usesRetirementPlanR10Timing

/-- C-52.1, s. 48. Twice applicable basis points for post-1999 portion: larger of rate less three percentage points and half growth. -/
def post1999IndexingRateTwice (pensionIndexIncreaseBasisPoints : Int) : Int :=
  max (2 * (pensionIndexIncreaseBasisPoints - 300)) pensionIndexIncreaseBasisPoints

/-- C-52.1, s. 49. Retirement pension stops upon new membership subject to age exception. -/
def pensionSuspendedWhileMember (againBecomesMember preventedFromParticipatingBySection21 : Prop) : Prop :=
  againBecomesMember ∧ ¬ preventedFromParticipatingBySection21

/-- C-52.1, s. 50. At most half of pension payment can be seized for support debt. -/
def supportSeizureCap (pensionPaymentCents seizedCents : Nat) : Prop :=
  2 * seizedCents ≤ pensionPaymentCents

/-- C-52.1, s. 51. Spouse first and successors if no spouse for payment through statutory month cutoff. -/
def lastPensionPaymentRecipient (hasSpouse claimantIsSpouse claimantIsSuccessor : Prop) : Prop :=
  (hasSpouse ∧ claimantIsSpouse) ∨ (¬ hasSpouse ∧ claimantIsSuccessor)

/-- C-52.1, s. 52. Refund application by legacy pensioner without entitlement under this plan. -/
def legacyPensionContributionRefundEligibility (pre1983PlanPensioner paidContributionsToThisPlan notEntitledToThisPlanPension applicationMade : Prop) : Prop :=
  pre1983PlanPensioner ∧ paidContributionsToThisPlan ∧ notEntitledToThisPlanPension ∧ applicationMade

/-- C-52.1, s. 53. Positive difference between indexed guarantee and actual benefits. -/
def pensionPaymentDeficiency (contributionGuaranteeWithInterest amountsAlreadyPaid : Nat) : Nat :=
  contributionGuaranteeWithInterest - amountsAlreadyPaid

/-- C-52.1, s. 54. Refund principal of twice contributions where no spouse or children at death. -/
def noSurvivorRefundPrincipal (contributionsCents : Nat) : Nat :=
  2 * contributionsCents

/-- C-52.1, s. 55. Deemed commencement on cessation and qualification for listed outside plan rules. -/
def deemedRetirementForListedPlans (coveredExternalPlanRule ceasedAsMember qualifiesForPension : Prop) : Prop :=
  coveredExternalPlanRule ∧ ceasedAsMember ∧ qualifiesForPension

/-- C-52.1, s. 55.0.1. Application for credit of earlier unpaid absence under last eligible prior plan. -/
def priorUnpaidAbsenceCreditApplication (coveredMember preMembershipUnpaidAbsence participatedInListedPlan applicationMade : Prop) : Prop :=
  coveredMember ∧ preMembershipUnpaidAbsence ∧ participatedInListedPlan ∧ applicationMade

/-- C-52.1, s. 56. Entitlement to statement in covered litigation, mediation or civil union procedure. -/
def maritalBenefitsStatementEligibility (coveredProceeding mediationOrNotarialCivilUnionDissolution prescribedApplication : Prop) : Prop :=
  prescribedApplication ∧ (coveredProceeding ∨ mediationOrNotarialCivilUnionDissolution)

/-- C-52.1, s. 57. Partition uses regulatory valuation rules and applicable date. -/
def partitionValuationCompliance (usesRegulatoryBenefitAndActuarialRules usesApplicableStatutoryValuationDate : Prop) : Prop :=
  usesRegulatoryBenefitAndActuarialRules ∧ usesApplicableStatutoryValuationDate

/-- C-52.1, s. 58. Office pays spouse award upon prescribed application. -/
def spouseAwardPaymentDuty (sumsAwardedToSpouse prescribedApplication : Prop) : Prop :=
  sumsAwardedToSpouse ∧ prescribedApplication

/-- C-52.1, s. 59. Protects award, interest and purchased benefits from assignment or seizure. -/
def spouseAwardProtection (awardSum interestOnAward purchasedBenefit : Prop) : Prop :=
  awardSum ∨ interestOnAward ∨ purchasedBenefit

/-- C-52.1, s. 60. Member pension amounts reduced following spouse payment. -/
def pensionReductionAfterSpousePayment (awardPaidToSpouse sumRelatesToMemberParticipation : Prop) : Prop :=
  awardPaidToSpouse ∧ sumRelatesToMemberParticipation

/-- C-52.1, s. 61. Partition extinguishes other claims as spouse, unless cohabitation resumes. -/
def separationExtinguishesOtherSpousalClaims (partitionIncludesMemberRights followingLegalSeparation spousesResumeLivingTogether : Prop) : Prop :=
  partitionIncludesMemberRights ∧ followingLegalSeparation ∧ ¬ spousesResumeLivingTogether

/-- C-52.1, s. 62. Office may delegate administration on its conditions. -/
def pensionAdministrationDelegation (officeDelegates approvedAdministrator conditionsMet : Prop) : Prop :=
  officeDelegates ∧ approvedAdministrator ∧ conditionsMet

/-- C-52.1, s. 63. Interest regulation authority for listed sections. -/
def interestRateRegulationAuthority (sectionLabel : String) : Prop :=
  sectionLabel ∈ ["27", "28", "34", "52", "53", "54"]

/-- C-52.1, s. 64. Member receives annual statement of contributions and benefits. -/
def annualMemberStatementRequired (currentMember : Prop) : Prop :=
  currentMember

/-- C-52.1, s. 65. Chapter receipts go to Consolidated Revenue Fund. -/
def chapterReceiptsPaidToFund (sumCollectedUnderChapter : Prop) : Prop :=
  sumCollectedUnderChapter

/-- C-52.1, s. 66. Supplementary benefits accrue for credited periods of eligible members. -/
def supplementaryBenefitsPrimaryEligibility (memberAfterDec31_1991 qualifiesForPensionCreditInPeriod : Prop) : Prop :=
  memberAfterDec31_1991 ∧ qualifiesForPensionCreditInPeriod

/-- C-52.1, s. 67. Combined amount at most four percent of applicable indemnity. -/
def supplementaryAnnualBenefitsCap (baseIndemnityCents pensionCreditCents supplementaryCents : Nat) : Prop :=
  100 * (pensionCreditCents + supplementaryCents) ≤ 4 * baseIndemnityCents

/-- C-52.1, s. 68. Exact maximum supplementary-adjusted reduction numerator at scale 1,200. -/
def supplementaryReductionCapIn1200ths (months55To60 months50To55 monthsBelow50 : Nat) : Nat :=
  months55To60 + 2 * months50To55 + 3 * monthsBelow50

/-- C-52.1, s. 69. Combined Chapters II and III benefits capped at highest indemnity on cessation. -/
def combinedBenefitCeiling (totalBenefitsCents highestIndemnityCents : Nat) : Prop :=
  totalBenefitsCents ≤ highestIndemnityCents

/-- C-52.1, s. 70. Supplementary pension accumulated during marriage or civil union enters family patrimony. -/
def supplementaryFamilyPatrimonyInclusion (accumulatedDuringMarriageOrCivilUnion suppliedBySupplementaryPlan : Prop) : Prop :=
  accumulatedDuringMarriageOrCivilUnion ∧ suppliedBySupplementaryPlan

/-- C-52.1, s. 71. Maximum 12-month retroactive reach of chapter regulation. -/
def supplementaryRegulationRetroactivityLimit (monthsBeforeAdoption : Nat) : Prop :=
  monthsBeforeAdoption ≤ 12

/-- C-52.1, s. 72. Actuarial valuation by designated actuaries at least every three years. -/
def supplementaryActuarialValuationTiming (designatedActuaries : Prop) (yearsSinceLastValuation : Nat) : Prop :=
  designatedActuaries ∧ yearsSinceLastValuation ≤ 3

/-- C-52.1, s. 73. Office may delegate supplementary plan administration on conditions. -/
def supplementaryAdministrationDelegation (officeDelegates approvedAdministrator conditionsMet : Prop) : Prop :=
  officeDelegates ∧ approvedAdministrator ∧ conditionsMet

/-- C-52.1, s. 74. Sums needed for administering Act charged to Consolidated Revenue Fund. -/
def actFundingFromRevenueFund (requiredToCarryOutAct : Prop) : Prop :=
  requiredToCarryOutAct

end QuebecLaw.AssemblyEmployment.Provisions001To092
