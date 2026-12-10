namespace QuebecLaw.EnvironmentQuality.HistoricalMunicipalRecyclingCompensation

/-- Claims about a historical event require the version and transition applicable to that event. -/
def historicalRule (verifiedApplicableVersionOrTransition : Prop) (rule : Prop) : Prop :=
  verifiedApplicableVersionOrTransition ∧ rule

inductive Contributor where
  | markOwnerOrUser | firstSupplier | franchisorOrGroupOwner | transactionalWebsiteOperator
  | seller | retailPackagingAdder
  deriving DecidableEq

private def affiliatedContributor (affiliated localFranchisor : Bool) : Contributor :=
  if affiliated && localFranchisor then .franchisorOrGroupOwner else .firstSupplier

inductive MunicipalityGroup where
  | nearbySmall | nearbyMedium | nearbyLarge | distantSmall | distantMedium | distantLarge
  deriving DecidableEq

def municipalityGroup (inhabitants : Nat) (lessThan100KmFromEitherCity : Bool) :
    MunicipalityGroup :=
  if lessThan100KmFromEitherCity then
    if inhabitants < 3000 then .nearbySmall
    else if inhabitants ≤ 25000 then .nearbyMedium else .nearbyLarge
  else
    if inhabitants < 3000 then .distantSmall
    else if inhabitants ≤ 25000 then .distantMedium else .distantLarge

/-- Section 1. Statutory purpose and compensation regime parameters. -/
def regimePurpose
    (municipalCompensationParameter preventionOrReductionOfResidualMaterialImpact : Prop) : Prop :=
  municipalCompensationParameter ∧ preventionOrReductionOfResidualMaterialImpact

/-- Section 2. Packaging class with handling pallet and other-class exclusions. Newspaper and printed-matter classes below. -/
def packagingClass
    (qualifyingPackagingUse qualifyingShortTermPackagingDesign handlingPallet assignedToAnotherClass : Prop) : Prop :=
   (qualifyingPackagingUse ∨ qualifyingShortTermPackagingDesign) ∧ ¬ handlingPallet ∧ ¬ assignedToAnotherClass

/-- Section 3. Brand owner/user, eligible first nonmanufacturer supplier or local franchise/group owner. -/
def markedPackagingContributor
    (markOwnerOrUserInQuebec affiliated localFranchisor : Bool) (quebecFirstNonManufacturerSupplierVerified : Prop) (contributor : Contributor) : Prop :=
   (markOwnerOrUserInQuebec = true ∧ contributor = .markOwnerOrUser) ∨ (markOwnerOrUserInQuebec = false ∧ quebecFirstNonManufacturerSupplierVerified ∧ contributor = affiliatedContributor affiliated localFranchisor)

/-- Section 3.1. Unmarked packaging first-supplier and franchisor allocation. -/
def unmarkedPackagingContributor
    (affiliated localFranchisor : Bool) (firstNonManufacturerSupplierQualified : Prop) (contributor : Contributor) : Prop :=
  firstNonManufacturerSupplierQualified ∧ contributor = affiliatedContributor affiliated localFranchisor

/-- Section 3.2. Own-use purchases outside Québec under Québec law, payer allocated to transactional website operator or seller. -/
def outsideQuebecContributor
    (coveredOwnUseSaleGovernedByQuebecLaw websiteEnablesNonQuebecSeller : Prop) (contributor : Contributor) : Prop :=
  coveredOwnUseSaleGovernedByQuebecLaw ∧ ((websiteEnablesNonQuebecSeller ∧ contributor = .transactionalWebsiteOperator) ∨ (¬ websiteEnablesNonQuebecSeller ∧ contributor = .seller))

/-- Section 4. Local group owner or point-of-sale adder; unaffiliated outlets below 929 m² exempt. -/
def retailPackagingContributor
    (affiliated localFranchisor : Bool) (outletAreaSquareMetres : Nat) (contributor : Contributor) : Prop :=
   (affiliated = true ∧ contributor = (if localFranchisor then .franchisorOrGroupOwner else .retailPackagingAdder)) ∨ (affiliated = false ∧ 929 ≤ outletAreaSquareMetres ∧ contributor = .retailPackagingAdder)

/-- Section 5. Existing recovery/reclamation systems can exempt contribution for their material. -/
def packagingContributionExempt
    (requiredUnderEnvironmentRegulation participatingUnderRecognizedDepositSystem showsEstablishedRegularQuebecProgramParticipation : Prop) : Prop :=
  requiredUnderEnvironmentRegulation ∨ participatingUnderRecognizedDepositSystem ∨ showsEstablishedRegularQuebecProgramParticipation

/-- Section 6. Marked newspapers or printed matter contributor hierarchy. -/
def markedPrintContributor
    (markOwnerOrUserInQuebec affiliated localFranchisor : Bool) (quebecFirstSupplierQualified : Prop) (contributor : Contributor) : Prop :=
   (markOwnerOrUserInQuebec = true ∧ contributor = .markOwnerOrUser) ∨ (markOwnerOrUserInQuebec = false ∧ quebecFirstSupplierQualified ∧ contributor = affiliatedContributor affiliated localFranchisor)

/-- Section 6.1. First Québec supplier or affiliated Québec franchisor/group owner for unmarked print. -/
def unmarkedPrintContributor
    (affiliated localFranchisor : Bool) (quebecFirstSupplierVerified : Prop) (contributor : Contributor) : Prop :=
  quebecFirstSupplierVerified ∧ contributor = affiliatedContributor affiliated localFranchisor

/-- Section 6.2. June 30 declaration on prior-year quantities and net costs, signed with external auditor opinion. -/
def annualDeclarationCompliant
    (compensationYear submissionDate : Nat) (statesPriorYearQuantityAndNetCost auditorSignedAndOpined : Prop) : Prop :=
  submissionDate ≤ compensationYear * 10000 + 630 ∧ statesPriorYearQuantityAndNetCost ∧ auditorSignedAndOpined

/-- Section 6.3. Qualifying post-cutoff contracts require specific documentation and adapted auditor condition. -/
def supplementaryContractDocumentationCompliant
    (enteredDate effectiveDate : Nat) (contractUnderSection18 newContractsCopied comparable2022ContractsCopied costsAndServicesDocumented adaptedAuditorRequirementsMet : Prop) : Prop :=
  20200924 < enteredDate ∧ 20221231 < effectiveDate ∧ contractUnderSection18 ∧ newContractsCopied ∧ comparable2022ContractsCopied ∧ costsAndServicesDocumented ∧ adaptedAuditorRequirementsMet

/-- Section 6.4. Ordinary correction deadline of June 30 next year for original filing before September 1; adjustments next year. -/
def ordinaryCorrectionTimely
    (year originalDate correctionDate : Nat) (auditorConditionsMet : Prop) : Prop :=
  originalDate < year * 10000 + 901 ∧ correctionDate ≤ (year + 1) * 10000 + 630 ∧ auditorConditionsMet

/-- Section 6.4.1. Starting 2025, same-year December 31 correction with same-year adjustments. -/
def laterCorrectionTimely
    (year originalDate correctionDate : Nat) (auditorConditionsMet : Prop) : Prop :=
  2025 ≤ year ∧ originalDate < year * 10000 + 901 ∧ correctionDate ≤ year * 10000 + 1231 ∧ auditorConditionsMet

/-- Section 6.5. 2022 and 2023 calculation subdivision. -/
def earlierCompensationPeriod
    (year : Nat) : Prop :=
  year = 2022 ∨ year = 2023

/-- Section 7. Prior-year net cost less 6.45%, represented exactly. -/
def baseEligibleCostExact
    (declaredNetCost calculatedNumerator denominator : Nat) : Prop :=
  0 < denominator ∧ 10000 * calculatedNumerator = 9355 * declaredNetCost * denominator

/-- Section 8. Six groups with 3,000/25,000 inhabitant and 100 km thresholds. -/
def groupClassification
    (inhabitants : Nat) (lessThan100KmFromEitherCity : Bool) (group : MunicipalityGroup) : Prop :=
  group = municipalityGroup inhabitants lessThan100KmFromEitherCity

/-- Section 8.1. Eligible cost calculated by comparison of same-group performance/efficiency. -/
def classificationComparisonCompliant
    (societeUsesComparableMunicipalitiesOfSameGroup followsIndividualAndGroupFactorRules : Prop) : Prop :=
  societeUsesComparableMunicipalitiesOfSameGroup ∧ followsIndividualAndGroupFactorRules

/-- Section 8.2. Exact quotient of cost per tonne divided by kg per inhabitant. -/
def municipalPerformanceRatioExact
    (adjustedCost adjustedTonnes adjustedKilograms inhabitants factorNumerator factorDenominator : Nat) : Prop :=
  0 < adjustedTonnes ∧ 0 < adjustedKilograms ∧ 0 < inhabitants ∧ adjustedKilograms = 1000 * adjustedTonnes ∧ 0 < factorDenominator ∧ factorNumerator * adjustedTonnes * adjustedKilograms = adjustedCost * inhabitants * factorDenominator

/-- Section 8.3. Trim both 12.5% tails then add statutory deviation to arithmetic mean. -/
def groupPerformanceFactorExact
    (tailsExcludedUnderTwelvePointFivePercentRule calculationsUseRetainedFactors : Prop) (retainedAverage statutoryDeviation factor : Nat) : Prop :=
  tailsExcludedUnderTwelvePointFivePercentRule ∧ calculationsUseRetainedFactors ∧ factor = retainedAverage + statutoryDeviation

/-- Section 8.4. Eligible-cost branch at group factor and special 70% remote floor at 400 km. -/
def eligibleCostExact
    (aboveGroupFactor : Bool) (distanceKm declaredNetCost adjustedCost groupCost eligibleNumerator denominator : Nat) : Prop :=
  0 < denominator ∧ (let base := if aboveGroupFactor then groupCost else adjustedCost; eligibleNumerator * 100 = (if 400 ≤ distanceKm then max (100 * base) (70 * declaredNetCost) else 100 * base) * denominator)

/-- Section 8.5. 8.55% management/container supplement to eligible cost. -/
def earlierManagementAdditionExact
    (eligibleCost compensationNumerator denominator : Nat) : Prop :=
  0 < denominator ∧ compensationNumerator * 10000 = eligibleCost * 10855 * denominator

/-- Section 8.7. Ten percent filing penalty, special late estimates, and no compensation after next June 30 absent exception. -/
def earlierPenaltyApplies
    (lateJuneDeclaration beyondControlDetermined : Prop) : Prop :=
  lateJuneDeclaration ∧ ¬ beyondControlDetermined

/-- Section 8.8.1. Later calculation subdivision commencing 2024. -/
def laterCompensationPeriod
    (year : Nat) : Prop :=
  2024 ≤ year

/-- Section 8.8.2. Prior-year declared net cost times 2023 rate plus supplementary cost. -/
def laterCompensationExact
    (declaredNetCost rateNumerator supplementalCost amountNumerator : Int) (rateDenominator : Nat) : Prop :=
  0 < rateDenominator ∧ amountNumerator = declaredNetCost * rateNumerator + supplementalCost * (rateDenominator : Int)

/-- Section 8.8.3. 2023 compensation divided by eligible net cost under §7. -/
def base2023RateExact
    (compensation eligibleCost numerator denominator : Nat) : Prop :=
  0 < eligibleCost ∧ 0 < denominator ∧ numerator * eligibleCost = compensation * denominator

/-- Section 8.8.3.1. Zero-rate fallback to group average for each following year. -/
def zero2023RateUsesGroupAverage
    (municipalityRateZero : Prop) (applicableGroupAverage rateUsed : Nat) : Prop :=
  municipalityRateZero ∧ rateUsed = applicableGroupAverage

/-- Section 8.8.3.2. Section 8.7 does not apply when calculating 2023 rate. -/
def earlierPenaltyExcludedFrom2023Rate
    (calculating2023Rate : Prop) : Prop :=
  calculating2023Rate

/-- Section 8.8.4. Supplemental formula for eligible contracts and historically provided service types. -/
def supplementalCostExact
    (eligibleNetCost eligible2023NetCost compensation2023 rateNumerator supplementNumerator : Int) (rateDenominator : Nat) : Prop :=
  0 < rateDenominator ∧ supplementNumerator = (eligibleNetCost - eligible2023NetCost + compensation2023) * (rateDenominator : Int) - eligibleNetCost * rateNumerator

/-- Section 8.8.5. New service group uses highest constituent 2023 rate. -/
def groupRateMatchesHighest
    (member2023Rates : List Nat) (group2023Rate : Nat) : Prop :=
  member2023Rates ≠ [] ∧ group2023Rate = member2023Rates.foldl max 0

/-- Section 8.8.6. Later default regimes: ten percent late penalty, September prior-year amount reduced twenty percent, and no compensation after December cutoff from 2025. -/
def laterFilingDefaultRule
    (year : Nat) (lateJuneDeclaration missedSeptemberFirst missedDecember31 beyondControlDetermined : Prop) : Prop :=
  2024 ≤ year ∧ (lateJuneDeclaration ∨ missedSeptemberFirst ∨ (2025 ≤ year ∧ missedDecember31)) ∧ ¬ beyondControlDetermined

/-- Section 8.9.2. Proposed replacement schedule sent by December 31 of expiry year. -/
def contributionScheduleProposalTimely
    (currentScheduleExpiryYear submissionDate : Nat) (proposedScheduleSentToSociete : Prop) : Prop :=
  proposedScheduleSentToSociete ∧ submissionDate ≤ currentScheduleExpiryYear * 10000 + 1231

/-- Section 8.10. Cumulative installment thresholds and full balance after publication. -/
def laterPaymentsCompliant
    (year amountDue byMonth5 byMonth7 byFinalMonth : Nat) : Prop :=
   (year = 2024 ∧ 40 * amountDue ≤ 100 * byMonth5 ∧ 80 * amountDue ≤ 100 * byMonth7 ∧ amountDue ≤ byFinalMonth) ∨ (2025 ≤ year ∧ 30 * amountDue ≤ 100 * byMonth5 ∧ 60 * amountDue ≤ 100 * byMonth7 ∧ amountDue ≤ byFinalMonth)

/-- Section 8.11. Interest at §28(1) Tax Administration Act rate on overdue sums. -/
def latePaymentInterestApplies
    (unpaidAfterSection810DueDate : Prop) : Prop :=
  unpaidAfterSection810DueDate

/-- Section 8.11.1. Overpayment credited to following year. -/
def overpaymentCredit
    (paid owed nextYearCredit : Nat) : Prop :=
  owed < paid ∧ nextYearCredit = paid - owed

/-- Section 8.12. Goods/services may meet up to 15% of newspaper-class compensation. -/
def newspaperInKindCapCompliant
    (newspaperCompensation inKindAmount : Nat) : Prop :=
  100 * inKindAmount ≤ 15 * newspaperCompensation

/-- Section 8.12.1. Contribution schedule, communication reach and sanctions, and deadline for in-kind message dissemination. -/
def inKindScheduleCompliant
    (prescribedScheduleProposed setsAmountsAndPaymentMethods providesAllThreeDisseminationLevels specifiesSanctions messageDisseminationIsContribution within18MonthsOfGazettePublication : Prop) : Prop :=
  prescribedScheduleProposed ∧ setsAmountsAndPaymentMethods ∧ providesAllThreeDisseminationLevels ∧ specifiesSanctions ∧ (messageDisseminationIsContribution → within18MonthsOfGazettePublication)

/-- Section 8.12.2. Annual implementation report within thirty days after covered year. -/
def inKindImplementationReportTimely
    (daysAfterCoveredCalendarYear : Nat) (reportedToSociete : Prop) : Prop :=
  reportedToSociete ∧ daysAfterCoveredCalendarYear ≤ 30

/-- Section 8.13. Thirty-day distribution with declaration prerequisite and separate interest/penalties distribution. -/
def compensationDistributionCompliant
    (declarationSent compensationPaymentTriggersDeadline : Prop) (daysAfterPayment : Nat) (distributedCompensation distributedAnyInterestAndPenalties : Prop) : Prop :=
   ((declarationSent ∧ compensationPaymentTriggersDeadline) → (daysAfterPayment ≤ 30 ∧ distributedCompensation)) ∧ distributedAnyInterestAndPenalties

/-- Section 8.14. Two percent Société indemnity capped at $3 million. -/
def societeIndemnityExact
    (annualCompensation numerator denominator : Nat) : Prop :=
  0 < denominator ∧ 100 * numerator = min (2 * annualCompensation) (100 * 3000000) * denominator

/-- Section 8.15. Indemnity due at first compensation installment; overdue sums bear statutory interest. -/
def societeIndemnityPaymentCompliant
    (paidByFirstAnnualCompensationDeadline : Prop) : Prop :=
  paidByFirstAnnualCompensationDeadline

/-- Section 2. Newspaper and printed matter include their direct delivery packaging. -/
def newspaperClass (currentAffairsPeriodicalOnNewsprint directDeliveryPackagingForNewspaper :
    Prop) : Prop :=
  currentAffairsPeriodicalOnNewsprint ∨ directDeliveryPackagingForNewspaper

def printedMatterClass (paperOrCellulosic bookOrNewspaper directDeliveryPackagingForPrintedMatter :
    Prop) : Prop :=
  (paperOrCellulosic ∧ ¬ bookOrNewspaper) ∨ directDeliveryPackagingForPrintedMatter

/-- Section 6.2. Qualifying service expenses exclude the listed container, outreach and contracting
categories. Use signed amounts to avoid implicitly flooring a negative net cost. -/
def declaredNetCost (qualifyingServiceExpenses relatedIncomeRebatesAndGains : Int) : Int :=
  qualifyingServiceExpenses - relatedIncomeRebatesAndGains

/-- Section 6.3. Replacement costs for more services or recipients are excluded. -/
def incrementalExpansionExcluded (replacesExpiredContract addsOrChangesServices
    servesMorePersons : Prop) : Prop :=
  replacesExpiredContract ∧ (addsOrChangesServices ∨ servesMorePersons)

/-- Section 8.4. Above-group cost is group factor times kg/person times tonnes.
All amended data and the group factor numerator and denominator are supplied. -/
def aboveGroupCostExact (groupFactorNumerator groupFactorDenominator kilograms inhabitants
    tonnes costNumerator costDenominator : Nat) : Prop :=
  0 < groupFactorDenominator ∧ 0 < inhabitants ∧ 0 < costDenominator ∧
    costNumerator * groupFactorDenominator * inhabitants =
      groupFactorNumerator * kilograms * tonnes * costDenominator

/-- Sections 8.7 and 8.8.6. Exact statutory percentage reductions. -/
def tenPercentPenaltyExact (base numerator denominator : Nat) : Prop :=
  0 < denominator ∧ 10 * numerator = 9 * base * denominator

def earlierLateEstimatePenaltyExact (estimatedBase numerator denominator : Nat) : Prop :=
  0 < denominator ∧ 100 * numerator = 85 * estimatedBase * denominator

def laterPriorYearPenaltyExact (priorYearCompensation numerator denominator : Nat) : Prop :=
  0 < denominator ∧ 5 * numerator = 4 * priorYearCompensation * denominator

def earlierCompensationLost (missedNextJune30 beyondControlDetermined : Prop) : Prop :=
  missedNextJune30 ∧ ¬ beyondControlDetermined

def laterCompensationLost (compensationYear : Nat)
    (missedSameYearDecember31 beyondControlDetermined : Prop) : Prop :=
  2025 ≤ compensationYear ∧ missedSameYearDecember31 ∧ ¬ beyondControlDetermined

/-- Section 8.10. Earlier thresholds are 80% and the balance, with alternative dates. -/
def earlierInstallmentsCompliant (amountDue firstPayment totalPaid : Nat)
    (gazetteSchedulePublishedAfterMay31 ordinaryOctoberDecemberDeadlinesMet
      postponedFifthAndSeventhMonthDeadlinesMet : Prop) : Prop :=
  80 * amountDue ≤ 100 * firstPayment ∧ amountDue ≤ totalPaid ∧
    (gazetteSchedulePublishedAfterMay31 → postponedFifthAndSeventhMonthDeadlinesMet) ∧
    (¬ gazetteSchedulePublishedAfterMay31 → ordinaryOctoberDecemberDeadlinesMet)

def laterFinalPaymentMonth (year : Nat) : Option Nat :=
  if year = 2024 then some 13 else if 2025 ≤ year then some 18 else none

/-- Section 8.14. Pro rata division among multiple certified bodies. -/
def certifiedBodyIndemnityShareExact (indemnity allContributions bodyContribution
    shareNumerator shareDenominator : Nat) : Prop :=
  0 < allContributions ∧ bodyContribution ≤ allContributions ∧ 0 < shareDenominator ∧
    shareNumerator * allContributions = indemnity * bodyContribution * shareDenominator

end QuebecLaw.EnvironmentQuality.HistoricalMunicipalRecyclingCompensation
