import Std
import Std.Internal.Rat

open Std.Internal (Rat)

namespace QuebecLaw.TaxationAct.Provisions8441To8640

private def ratMin (x y : Rat) : Rat := if x ≤ y then x else y

private def ratMax (x y : Rat) : Rat := if x ≤ y then y else x

/-- Applicability is independently established for the event and legal text. -/
structure Applicability where
  verifiedTextForEvent : Prop
  verifiedTemporalScope : Prop

def Applicability.verified (a : Applicability) : Prop :=
  a.verifiedTextForEvent ∧ a.verifiedTemporalScope

/-- Section 1135. Minimum 125-dollar tax for covered farming and fishing corporations. -/
def farmingFishingCapitalTaxFloor (a : Applicability) (tax : Rat)  (farming mainlyFishing excludedCorporationD : Prop) : Prop :=
  a.verified ∧ ((farming ∨ mainlyFishing) ∧ ¬ excludedCorporationD ∧ 125 ≤ tax)

/-- Section 1135.1. Direct ownership route requires purchase during year and ownership at year end. -/
def ownedPropertyDeductionGate (a : Applicability) (titleIApplies acquiredQualifyingPropertyDuringYear heldAtTaxationYearEnd : Prop) : Prop :=
  a.verified ∧ (titleIApplies ∧ acquiredQualifyingPropertyDuringYear ∧ heldAtTaxationYearEnd)

/-- Section 1135.2. Carryforward constrained by balance after earlier deductions. -/
def qualifyingPropertyUnusedCreditCeiling (a : Applicability) (originalUnused earlierUses claimed : Rat)  (titleIApplies otherwiseEligibleUnusedBalance : Prop) : Prop :=
  a.verified ∧ (titleIApplies ∧ otherwiseEligibleUnusedBalance ∧ claimed ≤ originalUnused - earlierUses)

/-- Section 1135.3. Class 29 branch excludes later statutory categories and disqualifying prior written obligation. -/
def earlyPropertyClass29Prerequisites (a : Applicability) (acquisitionDate : Nat)  (class29 laterPropertyCategory preCutoffWrittenCommitment : Prop) : Prop :=
  a.verified ∧ (class29 ∧ 20070318 < acquisitionDate ∧ ¬ laterPropertyCategory ∧ ¬ preCutoffWrittenCommitment)

/-- Section 1135.3.0.1. Class 29 timing and exclusion prerequisites for intermediate property category. -/
def intermediatePropertyClass29Prerequisites (a : Applicability) (acquisitionDate : Nat)  (class29 propertyIn1135_3_1 preFeb21_2007WrittenCommitment : Prop) : Prop :=
  a.verified ∧ (class29 ∧ 20070318 < acquisitionDate ∧ ¬ propertyIn1135_3_1 ∧ ¬ preFeb21_2007WrittenCommitment)

/-- Section 1135.3.1. Class 29 branch requires acquisition strictly after March 18, 2007. -/
def laterPropertyClass29ClassificationGate (a : Applicability) (acquisitionDate : Nat)  (class29 : Prop) : Prop :=
  a.verified ∧ (class29 ∧ 20070318 < acquisitionDate)

/-- Section 1135.4. Classify third-party benefit linked to qualifying costs but not attributable to acquisition itself. -/
def otherCostBenefitThreshold (a : Applicability) (benefitObtainedOrExpected linkedToEligibleAcquisitionCosts reasonablyAttributedToAcquisitionItself : Prop) : Prop :=
  a.verified ∧ (benefitObtainedOrExpected ∧ linkedToEligibleAcquisitionCosts ∧ ¬ reasonablyAttributedToAcquisitionItself)

/-- Section 1135.5. Member’s fiscal period share is agreed proportion of amount. -/
def memberAgreedShare (a : Applicability) (amount agreedProportion memberShare : Rat) : Prop :=
  a.verified ∧ (memberShare = amount * agreedProportion)

/-- Section 1135.6. Corporate repayment for section 1135.3 acquisition under legal obligation. -/
def corporateRepaymentEarlyPropertyGate (a : Applicability) (legalObligation paidInTaxationYear relatesTo1135_3Costs reasonablyRepaysPreviouslyCountedEarlyAssistance : Prop) : Prop :=
  a.verified ∧ (legalObligation ∧ paidInTaxationYear ∧ relatesTo1135_3Costs ∧ reasonablyRepaysPreviouslyCountedEarlyAssistance)

/-- Section 1135.6.0.1. Corporate repayment for section 1135.3.0.1 category under legal obligation. -/
def corporateRepaymentIntermediatePropertyGate (a : Applicability) (legalObligation paidInTaxationYear relatesTo1135_3_0_1Costs reasonablyRepaysPreviouslyCountedIntermediateAssistance : Prop) : Prop :=
  a.verified ∧ (legalObligation ∧ paidInTaxationYear ∧ relatesTo1135_3_0_1Costs ∧ reasonablyRepaysPreviouslyCountedIntermediateAssistance)

/-- Section 1135.6.1. Corporate repayment for section 1135.3.1 category under legal obligation. -/
def corporateRepaymentLaterPropertyGate (a : Applicability) (legalObligation paidInTaxationYear relatesTo1135_3_1Costs reasonablyRepaysPreviouslyCountedLaterAssistance : Prop) : Prop :=
  a.verified ∧ (legalObligation ∧ paidInTaxationYear ∧ relatesTo1135_3_1Costs ∧ reasonablyRepaysPreviouslyCountedLaterAssistance)

/-- Section 1135.7. Partnership repayment gate for early property influencing corporate member deduction. -/
def partnershipRepaymentEarlyPropertyGate (a : Applicability) (legalObligation paidInFiscalPeriod relatesTo1135_3Costs reasonablyRepaysEarlierPartnershipAssistance : Prop) : Prop :=
  a.verified ∧ (legalObligation ∧ paidInFiscalPeriod ∧ relatesTo1135_3Costs ∧ reasonablyRepaysEarlierPartnershipAssistance)

/-- Section 1135.7.0.1. Partnership repayment gate for intermediate property influencing corporate member deduction. -/
def partnershipRepaymentIntermediatePropertyGate (a : Applicability) (legalObligation paidInFiscalPeriod relatesTo1135_3_0_1Costs reasonablyRepaysEarlierPartnershipAssistance : Prop) : Prop :=
  a.verified ∧ (legalObligation ∧ paidInFiscalPeriod ∧ relatesTo1135_3_0_1Costs ∧ reasonablyRepaysEarlierPartnershipAssistance)

/-- Section 1135.7.1. Partnership repayment gate for later property influencing corporate member deduction. -/
def partnershipRepaymentLaterPropertyGate (a : Applicability) (legalObligation paidInFiscalPeriod relatesTo1135_3_1Costs reasonablyRepaysEarlierPartnershipAssistance : Prop) : Prop :=
  a.verified ∧ (legalObligation ∧ paidInFiscalPeriod ∧ relatesTo1135_3_1Costs ∧ reasonablyRepaysEarlierPartnershipAssistance)

/-- Section 1135.7.2. Deem repayment after an amount reduced eligible costs, was never received, and is no longer reasonably expected. -/
def assistanceDeemedRepaidPrerequisite (a : Applicability) (previouslyReducedEligibleCostBasis assistanceNotActuallyReceived expectationOfReceiptEnded : Prop) : Prop :=
  a.verified ∧ (previouslyReducedEligibleCostBasis ∧ assistanceNotActuallyReceived ∧ expectationOfReceiptEnded)

/-- Section 1135.7.3. Partnership tier deemed acquisition conditions. -/
def nestedPartnershipPropertyAcquisitionGate (a : Applicability) (memberOfInvesteeAtFiscalPeriodEnd investeeIncurredQualifyingCostInPeriod investeeHeldPropertyAtPeriodEnd : Prop) : Prop :=
  a.verified ∧ (memberOfInvesteeAtFiscalPeriodEnd ∧ investeeIncurredQualifyingCostInPeriod ∧ investeeHeldPropertyAtPeriodEnd)

/-- Section 1135.8. 730-day exclusion window after qualifying use for covered categories. -/
def generalQualifyingPropertyDisallowanceWindow (a : Applicability) (daysSinceFirstQualifyingUse : Nat)  (propertyInEarlyIntermediateOrLaterBCategory disqualifyingEvent : Prop) : Prop :=
  a.verified ∧ (propertyInEarlyIntermediateOrLaterBCategory ∧ disqualifyingEvent ∧ daysSinceFirstQualifyingUse ≤ 730)

/-- Section 1135.8.1. 730-day exclusion window for later paragraph a property. -/
def laterAPropertyDisallowanceWindow (a : Applicability) (daysSinceFirstQualifyingUse : Nat)  (propertyIn1135_3_1a disqualifyingEvent : Prop) : Prop :=
  a.verified ∧ (propertyIn1135_3_1a ∧ disqualifyingEvent ∧ daysSinceFirstQualifyingUse ≤ 730)

/-- Section 1135.9. General carryforward bar after change of control, subject to continuation exception. -/
def changeOfControlCarryforwardBar (a : Applicability) (controlAcquired yearEndsAfterControlAcquisition statutoryContinuationException : Prop) : Prop :=
  a.verified ∧ (controlAcquired ∧ yearEndsAfterControlAcquisition ∧ ¬ statutoryContinuationException)

/-- Section 1135.9.1. Deemed cost at statutory acquisition time equals fair market value. -/
def deemedPropertyAcquisitionCost (a : Applicability) (fairMarketValue deemedCost : Rat)  (deemedAcquisitionUnder125_1b : Prop) : Prop :=
  a.verified ∧ (deemedAcquisitionUnder125_1b ∧ deemedCost = fairMarketValue)

/-- Section 1135.9.2. Apply linked credit rules with necessary modifications except inconsistency. -/
def importedRulesCompatibility (a : Applicability) (ruleInEnumeratedImportedSections inconsistentWithRecipientProvisions : Prop) : Prop :=
  a.verified ∧ (ruleInEnumeratedImportedSections ∧ ¬ inconsistentWithRecipientProvisions)

/-- Section 1135.12. Specified Québec capital-tax deduction excluded from government and nongovernment assistance. -/
def capitalTaxCreditNotAssistance (a : Applicability) (deductedUnder1135_1Or1135_2 : Prop) : Prop :=
  a.verified ∧ (deductedUnder1135_1Or1135_2)

/-- Section 1136. Paid-up share capital and participating interests included as one component. -/
def capitalStockComponent (a : Applicability) (capitalStock participatingCapitalStock component : Rat) : Prop :=
  a.verified ∧ (component = capitalStock + participatingCapitalStock)

/-- Section 1137. Deduct share or bond issuance costs if unused for surplus or paid-up capital reduction. -/
def shareOrBondIssuanceCostsDeductible (a : Applicability) (issuanceCost previouslyReducedSurplus previouslyReducedPaidUpCapital : Prop) : Prop :=
  a.verified ∧ (issuanceCost ∧ ¬ previouslyReducedSurplus ∧ ¬ previouslyReducedPaidUpCapital)

/-- Section 1137.0.0.1. Exclude base-period recognized-business portion from non-d/e deductions. -/
def recognizedBusinessBasePeriodReductionExcluded (a : Applicability) (ordinarySection1137Deduction attributableToEligibleRecognizedActivity duringApplicableBasePeriod : Prop) : Prop :=
  a.verified ∧ (ordinarySection1137Deduction ∧ attributableToEligibleRecognizedActivity ∧ duringApplicableBasePeriod)

/-- Section 1137.0.0.2. Use statutory A, B and C inputs to calculate paragraph b.1.2 amount. -/
def paidUpCapitalDeductionFormula (a : Applicability) (componentA componentB componentC result : Rat) : Prop :=
  a.verified ∧ (result = componentA * (componentB - componentC * componentB))

/-- Section 1137.0.1. Include processing revenue through prime metal stage, subject to source conditions. -/
def mineralProcessingRevenueClassification (a : Applicability) (grossRevenueFromOwnOrOperatedMineralResource processingAtOrBeforePrimeMetalStage : Prop) : Prop :=
  a.verified ∧ (grossRevenueFromOwnOrOperatedMineralResource ∧ processingAtOrBeforePrimeMetalStage)

/-- Section 1137.1. Deem repayment when deducted expected vessel assistance is never received and expectation ends. -/
def vesselAssistanceDeemedRepayment (a : Applicability) (reducedPriorVesselDeduction corporationDidNotReceive assistanceNoLongerReasonablyExpected : Prop) : Prop :=
  a.verified ∧ (reducedPriorVesselDeduction ∧ corporationDidNotReceive ∧ assistanceNoLongerReasonablyExpected)

/-- Section 1137.1.1. Direct corporate assistance relates to partnership-owned vessel and is attributed to partnership. -/
def vesselAssistanceAttributedToPartnership (a : Applicability) (corporationHasVesselAssistanceByFilingDueDate eligibleVesselOwnedByPartnership corporateInterestAtRelevantPeriodEnd : Prop) : Prop :=
  a.verified ∧ (corporationHasVesselAssistanceByFilingDueDate ∧ eligibleVesselOwnedByPartnership ∧ corporateInterestAtRelevantPeriodEnd)

/-- Section 1137.2. Year-end certificate prerequisite for covered tourism property and activity. -/
def tourismCapitalDeductionCertificateGate (a : Applicability) (coveredTourismPropertyAndActivity certificateHeldAtTaxationYearEnd : Prop) : Prop :=
  a.verified ∧ (coveredTourismPropertyAndActivity ∧ certificateHeldAtTaxationYearEnd)

/-- Section 1137.3. Repayment trigger relating to prior reduction of capital deduction. -/
def propertyAssistanceRepaymentGate (a : Applicability) (paidByCorporationInYear reasonablyRepaysAssistance assistanceReducedEarlierCoveredDeduction : Prop) : Prop :=
  a.verified ∧ (paidByCorporationInYear ∧ reasonablyRepaysAssistance ∧ assistanceReducedEarlierCoveredDeduction)

/-- Section 1137.4. Tourism property and certificate branch of capital deduction disallowance. -/
def tourismDeductionDisallowancePrerequisites (a : Applicability) (propertyUnder1137_5_1c acquiredFor1137_5_2dActivity statutoryCertificateConditionFailed : Prop) : Prop :=
  a.verified ∧ (propertyUnder1137_5_1c ∧ acquiredFor1137_5_2dActivity ∧ statutoryCertificateConditionFailed)

/-- Section 1137.5. Ordinary acquisition window and transition exclusions for covered property. -/
def earlyQualifiedPropertyWindow (a : Applicability) (acquisitionDate : Nat)  (preCutoffWrittenObligation constructionBegunByMarch25_1997 : Prop) : Prop :=
  a.verified ∧ (19970325 < acquisitionDate ∧ acquisitionDate < 20030613 ∧ ¬ preCutoffWrittenObligation ∧ ¬ constructionBegunByMarch25_1997)

/-- Section 1137.6. Attribution of corporate receipt or entitlement to partnership. -/
def capitalPropertyAssistanceAttributedToPartnership (a : Applicability) (corporationHasEligibleAssistanceByFilingDueDate coveredPropertyOwnedByPartnership corporateInterestAtRelevantPeriodEnd : Prop) : Prop :=
  a.verified ∧ (corporationHasEligibleAssistanceByFilingDueDate ∧ coveredPropertyOwnedByPartnership ∧ corporateInterestAtRelevantPeriodEnd)

/-- Section 1137.7. Block duplicating costs under a different covered deduction paragraph. -/
def duplicateCapitalDeductionBar (a : Applicability) (earlierCoveredDeduction sameOrOverlappingCost differentCoveredParagraph specialException : Prop) : Prop :=
  a.verified ∧ (earlierCoveredDeduction ∧ sameOrOverlappingCost ∧ differentCoveredParagraph ∧ ¬ specialException)

/-- Section 1137.8. Special base-period rule on post-June 11, 2003 control acquisition. -/
def changeOfControlSpecialBasePeriodGate (a : Applicability) (date : Nat)  (corporationMemberOfPartnership partnershipCarriesRecognizedBusinessAtControlChange : Prop) : Prop :=
  a.verified ∧ (20030611 < date ∧ corporationMemberOfPartnership ∧ partnershipCarriesRecognizedBusinessAtControlChange)

/-- Section 1138. Apply verified investment and asset ratio to paid-up capital. -/
def capitalInvestmentProportionalReduction (a : Applicability) (paidUpCapital eligibleAssets totalAssets adjustedCapital : Rat) : Prop :=
  a.verified ∧ (0 < totalAssets ∧ adjustedCapital = paidUpCapital - paidUpCapital * eligibleAssets / totalAssets)

/-- Section 1138.0.1. Qualified corporation deduction at 75 percent of lesser statutory base. -/
def qualifiedCorporationDeductionFormula (a : Applicability) (adjustedCapital statutoryOtherLimit deduction : Rat)  (qualifiedCorporation notFarmingOrFishingSection1138_1 : Prop) : Prop :=
  a.verified ∧ (qualifiedCorporation ∧ notFarmingOrFishingSection1138_1 ∧ deduction = ratMin adjustedCapital statutoryOtherLimit * 3 / 4)

/-- Section 1138.1. Unassociated covered corporation’s five million dollar post-section 1138 deduction. -/
def unassociatedFarmOrFishingCapitalDeduction (a : Applicability) (deduction : Rat)  (farming principallyFishing associatedWithAnotherCoveredCorporation : Prop) : Prop :=
  a.verified ∧ ((farming ∨ principallyFishing) ∧ ¬ associatedWithAnotherCoveredCorporation ∧ deduction = 5000000)

/-- Section 1138.2.1. Capital reduction for qualifying exempt corporation using prescribed factors. -/
def exemptCorporationCapitalReductionFormula (a : Applicability) (componentA componentB componentC reduction : Rat)  (exemptCorporation : Prop) : Prop :=
  a.verified ∧ (exemptCorporation ∧ reduction = componentA * componentB * componentC)

/-- Section 1138.2.2. Direct or qualifying partnership business routes for project deduction. -/
def majorInvestmentCapitalDeductionGate (a : Applicability) (recognizedBusinessConnectedToMajorProject corporationConductsBusiness partnershipConductsBusinessInCoveredFiscalPeriod : Prop) : Prop :=
  a.verified ∧ ((corporationConductsBusiness ∨ partnershipConductsBusinessInCoveredFiscalPeriod) ∧ recognizedBusinessConnectedToMajorProject)

/-- Section 1138.2.2.1. Interposition rule gate for section 1138.2.2 deduction calculation. -/
def interposedMajorInvestmentPartnershipGate (a : Applicability) (oneOrMoreInterposedPartnerships investeeCarriesRecognizedBusinessInFiscalPeriod : Prop) : Prop :=
  a.verified ∧ (oneOrMoreInterposedPartnerships ∧ investeeCarriesRecognizedBusinessInFiscalPeriod)

/-- Section 1138.2.2.2. Do not apply interposed partnership rule on stated avoidance finding. -/
def artificialInterpositionBlocksCapitalDeductionRule (a : Applicability) (ministerFindsPurposeOfIncreasingSection1138_2_2Deduction : Prop) : Prop :=
  a.verified ∧ (ministerFindsPurposeOfIncreasingSection1138_2_2Deduction)

/-- Section 1138.2.5. Deduct independently determined Financial Centres Act amount. -/
def internationalFinancialCentreCapitalDeduction (a : Applicability) (amountUnder57 deduction : Rat)  (coveredCorporation : Prop) : Prop :=
  a.verified ∧ (coveredCorporation ∧ deduction = amountUnder57)

/-- Section 1138.2.6. At least 50 percent manufacturing/processing permits deduction of entire pre-rule capital. -/
def manufacturingHalfFullPaidUpCapitalDeduction (a : Applicability) (activityFraction preDeductionCapital deduction : Rat)  (manufacturingCorporation : Prop) : Prop :=
  a.verified ∧ (manufacturingCorporation ∧ 1 / 2 ≤ activityFraction ∧ deduction = preDeductionCapital)

/-- Section 1138.4. Nonresidence and international traffic conditions for covered asset value. -/
def foreignTransportCapitalPropertyGate (a : Applicability) (corporationNotResidentInCanadaThroughoutYear qualifyingShipAircraftOrMovableProperty usedForInternationalTransport : Prop) : Prop :=
  a.verified ∧ (corporationNotResidentInCanadaThroughoutYear ∧ qualifyingShipAircraftOrMovableProperty ∧ usedForInternationalTransport)

/-- Section 1140. Include paid-up share capital for bank other than authorized foreign bank. -/
def domesticBankIncludedCapitalStock (a : Applicability) (paidUpStock includedComponent : Rat)  (bank notAuthorizedForeignBank : Prop) : Prop :=
  a.verified ∧ (bank ∧ notAuthorizedForeignBank ∧ includedComponent = paidUpStock)

/-- Section 1140.1. Ten percent of verified reportable risk-weighted Canadian assets and off-balance sheet exposures. -/
def foreignBankRiskWeightCapitalComponent (a : Applicability) (riskWeightedAssetsAndExposures component : Rat)  (authorizedForeignBank : Prop) : Prop :=
  a.verified ∧ (authorizedForeignBank ∧ component = riskWeightedAssetsAndExposures / 10)

/-- Section 1141. Include paid-up capital stock in loan or trust corporation capital. -/
def loanOrTrustIncludedCapitalStock (a : Applicability) (paidUpStock includedComponent : Rat)  (loanCorporation trustCorporation : Prop) : Prop :=
  a.verified ∧ ((loanCorporation ∨ trustCorporation) ∧ includedComponent = paidUpStock)

/-- Section 1141.1. Include paid-up capital stock in securities trading corporation capital. -/
def securitiesTraderIncludedCapitalStock (a : Applicability) (paidUpStock includedComponent : Rat)  (corporationTradingSecurities : Prop) : Prop :=
  a.verified ∧ (corporationTradingSecurities ∧ includedComponent = paidUpStock)

/-- Section 1141.1.0.1. Treat debt as outstanding at year end where loan and repayment series unduly reduces capital. -/
def debtDeemedOutstandingAtYearEnd (a : Applicability) (repaidBeforeTaxYearEnd loanAndRepaymentSeries establishedPurposeUndulyReduceCapital : Prop) : Prop :=
  a.verified ∧ (repaidBeforeTaxYearEnd ∧ loanAndRepaymentSeries ∧ establishedPurposeUndulyReduceCapital)

/-- Section 1141.1.1. Add 50 percent of verified qualifying year-end asset values to capital. -/
def ordinaryFinancialCorporationDefaultAssetsIncrease (a : Applicability) (includedAssets component : Rat)  (corporationIn1140Or1141Or1141_1 : Prop) : Prop :=
  a.verified ∧ (corporationIn1140Or1141Or1141_1 ∧ component = includedAssets / 2)

/-- Section 1141.1.2. Add 50 percent of verified qualifying assets for authorized foreign bank. -/
def foreignBankDefaultAssetsIncrease (a : Applicability) (includedAssets component : Rat)  (authorizedForeignBank : Prop) : Prop :=
  a.verified ∧ (authorizedForeignBank ∧ component = includedAssets / 2)

/-- Section 1141.2. Authorized deficit deduction for listed financial corporations. -/
def financialCorporationDeficitDeduction (a : Applicability) (deficit deduction : Rat)  (corporationIn1140Or1141Or1141_1 : Prop) : Prop :=
  a.verified ∧ (corporationIn1140Or1141Or1141_1 ∧ deduction = deficit)

/-- Section 1141.2.1. Deduct future tax assets plus statutory pro rata component. -/
def ordinaryFinancialCapitalDeductionFormula (a : Applicability) (futureTaxAssets componentA componentB componentC deduction : Rat)  (coveredFinancialCorporation : Prop) : Prop :=
  a.verified ∧ (coveredFinancialCorporation ∧ componentB ≠ 0 ∧ deduction = futureTaxAssets + componentA * componentC / componentB)

/-- Section 1141.2.1.1.1. Apply linked capital deduction formula to verified components. -/
def authorizedForeignBankCapitalDeductionFormula (a : Applicability) (componentA componentB componentC deduction : Rat)  (authorizedForeignBank : Prop) : Prop :=
  a.verified ∧ (authorizedForeignBank ∧ componentB ≠ 0 ∧ deduction = componentA * componentC / componentB)

/-- Section 1141.2.2. Include qualifying issued shares not held by another credit union. -/
def creditUnionIssuedShareInclusion (a : Applicability) (savingsAndCreditUnion qualifyingIssuedCapitalShare heldByAnotherSavingsAndCreditUnion : Prop) : Prop :=
  a.verified ∧ (savingsAndCreditUnion ∧ qualifyingIssuedCapitalShare ∧ ¬ heldByAnotherSavingsAndCreditUnion)

/-- Section 1141.2.3. Credit union capital includes 50 percent of verified eligible year-end asset values. -/
def creditUnionDefaultAssetsIncrease (a : Applicability) (includedAssets component : Rat)  (savingsAndCreditUnion : Prop) : Prop :=
  a.verified ∧ (savingsAndCreditUnion ∧ component = includedAssets / 2)

/-- Section 1141.3. Deduct 75 percent of lesser verified capital factors. -/
def qualifiedFinancialCorporationCapitalDeduction (a : Applicability) (statutoryCapitalBase statutoryOtherBase deduction : Rat)  (qualifiedFinancialCorporation : Prop) : Prop :=
  a.verified ∧ (qualifiedFinancialCorporation ∧ deduction = ratMin statutoryCapitalBase statutoryOtherBase * 3 / 4)

/-- Section 1141.8. Eligibility gate for direct and partnership major project routes. -/
def financialCapitalMajorProjectDeductionGate (a : Applicability) (recognizedBusinessConnectedToMajorInvestmentProject carriesDirectly partnershipCarriesInFiscalPeriodEndingInYear : Prop) : Prop :=
  a.verified ∧ (recognizedBusinessConnectedToMajorInvestmentProject ∧ (carriesDirectly ∨ partnershipCarriesInFiscalPeriodEndingInYear))

/-- Section 1141.8.1. Interposition and qualifying business facts trigger allocation rule. -/
def financialCapitalInterposedPartnershipRuleGate (a : Applicability) (interposedPartnershipExists investeeConductsRecognizedBusiness : Prop) : Prop :=
  a.verified ∧ (interposedPartnershipExists ∧ investeeConductsRecognizedBusiness)

/-- Section 1141.8.2. Ministerial avoidance finding excludes the interposed partnership rule. -/
def financialCapitalInterpositionAvoidanceException (a : Applicability) (ministerFindsInterpositionPurposeOfIncreasingDeduction : Prop) : Prop :=
  a.verified ∧ (ministerFindsInterpositionPurposeOfIncreasingDeduction)

/-- Section 1141.9. Deduction for covered bank uses verified amount from sections 57 or 60.1 of chapter C-8.3. -/
def domesticBankFinancialCentreDeduction (a : Applicability) (verifiedCentreActAmount deduction : Rat)  (coveredBankUnder1140 : Prop) : Prop :=
  a.verified ∧ (coveredBankUnder1140 ∧ deduction = verifiedCentreActAmount)

/-- Section 1141.10. Deduction uses verified section 57.1 amount for authorized foreign bank. -/
def foreignBankFinancialCentreDeduction (a : Applicability) (verifiedCentreActAmount deduction : Rat)  (authorizedForeignBank : Prop) : Prop :=
  a.verified ∧ (authorizedForeignBank ∧ deduction = verifiedCentreActAmount)

/-- Section 1141.11. Identified financial corporation or credit union uses section 57 deduction. -/
def otherFinancialCentreDeduction (a : Applicability) (section57Amount deduction : Rat)  (corporationUnder1141_1141_1Or1141_2_2 : Prop) : Prop :=
  a.verified ∧ (corporationUnder1141_1141_1Or1141_2_2 ∧ deduction = section57Amount)

/-- Section 1142. File partnership or joint venture statements for corresponding or immediately preceding period. -/
def partnershipFinancialStatementsFilingDuty (a : Applicability) (corporationHasInterestInPartnershipOrJointVenture coincidentPeriodEnd immediatelyPrecedingPeriodEnd : Prop) : Prop :=
  a.verified ∧ (corporationHasInterestInPartnershipOrJointVenture ∧ (coincidentPeriodEnd ∨ immediatelyPrecedingPeriodEnd))

/-- Section 1143. Corporation covered by listed income-tax exemption qualifies unless prescribed. -/
def capitalTaxExemptionForIncomeTaxExemptCorporation (a : Applicability) (corporation exemptUnderListedIncomeTaxProvisions prescribedCorporation : Prop) : Prop :=
  a.verified ∧ (corporation ∧ exemptUnderListedIncomeTaxProvisions ∧ ¬ prescribedCorporation)

/-- Section 1143.0.1. Bar prescribed corporations from project deduction except preserved documented application. -/
def prescribedCorporationMajorProjectDeductionBar (a : Applicability) (prescribedCorporation seeksListedProjectDeduction documentedPreMarch11_2003Exception : Prop) : Prop :=
  a.verified ∧ (prescribedCorporation ∧ seeksListedProjectDeduction ∧ ¬ documentedPreMarch11_2003Exception)

/-- Section 1143.1. Minister may recognize upon written application, by date or year stated in letter. -/
def loanCorporationRecognitionPower (a : Applicability) (corporation appliedInWriting : Prop) : Prop :=
  a.verified ∧ (corporation ∧ appliedInWriting)

/-- Section 1143.2. Recognition revocation grounds, effective as indicated in notice. -/
def loanCorporationRevocationPower (a : Applicability) (existingRecognition ministerFindsConditionsNoLongerMet corporationRequestedRevocation : Prop) : Prop :=
  a.verified ∧ (existingRecognition ∧ (ministerFindsConditionsNoLongerMet ∨ corporationRequestedRevocation))

/-- Section 1144. Government may prescribe exemptions for listed corporate conditions or purposes. -/
def capitalTaxRegulationExemptionCategories (a : Applicability) (windingUp underSequestration inactive incorporatedForSpecifiedPurpose : Prop) : Prop :=
  a.verified ∧ (windingUp ∨ underSequestration ∨ inactive ∨ incorporatedForSpecifiedPurpose)

/-- Section 1145. Listed tax procedure rules apply with necessary modifications unless inconsistent. -/
def capitalTaxImportedProvisionsGate (a : Applicability) (listedImportedProvision inconsistentWithPart : Prop) : Prop :=
  a.verified ∧ (listedImportedProvision ∧ ¬ inconsistentWithPart)

/-- Section 1159.1. One Québec wage inclusion route uses employee reporting establishment. -/
def financialInstitutionQuebecWageClassification (a : Applicability) (financialInstitution paidOrDeemedPaidWages employeeReportsToQuebecEstablishment : Prop) : Prop :=
  a.verified ∧ (financialInstitution ∧ paidOrDeemedPaidWages ∧ employeeReportsToQuebecEstablishment)

/-- Section 1159.1.0.0.1. Prorate transitional base for days after March 31, 2018. -/
def april2018MaximumTaxBaseProration (a : Applicability) (ordinaryMaximum postMarch31Days prorated : Rat)  (taxationYearIncludesApril1_2018 : Prop) : Prop :=
  a.verified ∧ (taxationYearIncludesApril1_2018 ∧ prorated = ordinaryMaximum * postMarch31Days / 365)

/-- Section 1159.1.0.0.2. Short-year proration outside April 2018 transition and specific exceptions. -/
def shortYearMaximumTaxBaseProration (a : Applicability) (ordinaryMaximum daysInYear prorated : Rat)  (taxationYearIncludesApril1_2018 statutoryException : Prop) : Prop :=
  a.verified ∧ (¬ taxationYearIncludesApril1_2018 ∧ ¬ statutoryException ∧ 0 < daysInYear ∧ daysInYear < 365 ∧ prorated = ordinaryMaximum * daysInYear / 365)

/-- Section 1159.1.0.0.3. Conditions for deemed wage attribution where employee serves another financial institution. -/
def sharedEmployeeWageAttributionPrerequisites (a : Applicability) (paidByOneFinancialInstitution servicesToAnotherAtQuebecEstablishment regularOngoingActivities sameTypeOfServices : Prop) : Prop :=
  a.verified ∧ (paidByOneFinancialInstitution ∧ servicesToAnotherAtQuebecEstablishment ∧ regularOngoingActivities ∧ sameTypeOfServices)

/-- Section 1159.1.0.1. Base wages amount includes verified employment-related share benefit value. -/
def shareBenefitBaseWages (a : Applicability) (benefitValue component : Rat)  (employmentBenefitFromShareAcquisitionAfter2012 : Prop) : Prop :=
  a.verified ∧ (employmentBenefitFromShareAcquisitionAfter2012 ∧ component = benefitValue)

/-- Section 1159.1.0.2. Deem employer payment of qualifying amount awarded by related person absent exception. -/
def relatedPartyWageDeeming (a : Applicability) (individualIsEmployee statutoryBaseWageAmount awardedByNonArmsLengthPerson exceptionApplies : Prop) : Prop :=
  a.verified ∧ (individualIsEmployee ∧ statutoryBaseWageAmount ∧ awardedByNonArmsLengthPerson ∧ ¬ exceptionApplies)

/-- Section 1159.1.1. Regular wage branch uses reporting during relevant ordinary pay period. -/
def ordinaryEmployeeReportsForWork (a : Applicability) (ordinaryRegularWages reportsToPayingInstitutionEstablishmentDuringRelatedPayPeriod : Prop) : Prop :=
  a.verified ∧ (ordinaryRegularWages ∧ reportsToPayingInstitutionEstablishmentDuringRelatedPayPeriod)

/-- Section 1159.1.2. Part’s wage payment references include allocations, grants and awards. -/
def extendedFinancialInstitutionWagePayment (a : Applicability) (paid allocated granted awarded : Prop) : Prop :=
  a.verified ∧ (paid ∨ allocated ∨ granted ∨ awarded)

/-- Section 1159.2. Financial institution status at any time in the year triggers liability. -/
def compensationTaxInstitutionTiming (a : Applicability) (financialInstitutionAtAnyTimeDuringYear : Prop) : Prop :=
  a.verified ∧ (financialInstitutionAtAnyTimeDuringYear)

/-- Section 1159.3. Ordinary bank-like base uses 0.25 percent of capital plus 2 percent of wages. -/
def ordinaryBankCompensationComponents (a : Applicability) (paidUpCapital wages tax : Rat)  (coveredBankLikeInstitution transitionedOrExcluded : Prop) : Prop :=
  a.verified ∧ (coveredBankLikeInstitution ∧ ¬ transitionedOrExcluded ∧ tax = paidUpCapital / 400 + wages / 50)

/-- Section 1159.3.1. 3.9 percent wage component for covered 2010–2012 period. -/
def salaryRateIncrease2010To2012Component (a : Applicability) (wagesInRateIncreasePeriod component : Rat)  (yearEndsBefore2013 overlapsRateIncreasePeriod bankLikeInstitution : Prop) : Prop :=
  a.verified ∧ (yearEndsBefore2013 ∧ overlapsRateIncreasePeriod ∧ bankLikeInstitution ∧ component = wagesInRateIncreasePeriod * 39 / 1000)

/-- Section 1159.3.2. Transition applies for year ending after 2012 and before December 3, 2014. -/
def compensationTax2013To2014TransitionGate (a : Applicability) (yearEnd : Nat) : Prop :=
  a.verified ∧ (20121231 < yearEnd ∧ yearEnd < 20141203)

/-- Section 1159.3.3. 4.48 percent of verified post-December 2 wages for covered transitional year. -/
def compensationTax2014To2018WagesComponent (a : Applicability) (yearEnd : Nat) (wagesAfterDecember2_2014 component : Rat)  (coveredBankLikeInstitution : Prop) : Prop :=
  a.verified ∧ (20141202 < yearEnd ∧ yearEnd < 20180401 ∧ coveredBankLikeInstitution ∧ component = wagesAfterDecember2_2014 * 448 / 10000)

/-- Section 1159.3.3.1. 4.29 percent of lesser of maximum and verified wages for the 2018 branch. -/
def compensationTax2018BankComponent (a : Applicability) (yearEnd : Nat) (maximumTaxBase eligibleWages component : Rat)  (coveredBankLikeInstitution : Prop) : Prop :=
  a.verified ∧ (20180331 < yearEnd ∧ yearEnd < 20190401 ∧ coveredBankLikeInstitution ∧ component = ratMin maximumTaxBase eligibleWages * 429 / 10000)

/-- Section 1159.3.3.2. 4.22 percent component using statutory adjusted cap and applicable wages. -/
def compensationTax2019BankComponent (a : Applicability) (yearEnd : Nat) (adjustedMaximum eligibleWages component : Rat)  (coveredBankLikeInstitution : Prop) : Prop :=
  a.verified ∧ (20190331 < yearEnd ∧ yearEnd < 20200401 ∧ coveredBankLikeInstitution ∧ component = ratMin adjustedMaximum eligibleWages * 422 / 10000)

/-- Section 1159.3.3.3. 2020–2022 transition branch for specified institution category. -/
def compensationTax2020To2022TransitionGate (a : Applicability) (yearEnd : Nat)  (coveredNonIndependentBankLikeInstitution : Prop) : Prop :=
  a.verified ∧ (20200331 < yearEnd ∧ yearEnd < 20220401 ∧ coveredNonIndependentBankLikeInstitution)

/-- Section 1159.3.4. Post-March 2022 transition branch for specified institution category. -/
def compensationTaxPostMarch2022TransitionGate (a : Applicability) (yearEnd : Nat)  (coveredNonIndependentBankLikeInstitution : Prop) : Prop :=
  a.verified ∧ (20220331 < yearEnd ∧ coveredNonIndependentBankLikeInstitution)

/-- Section 1159.4. Excise tax election and supply condition prerequisites for linked treatment. -/
def electedInstitutionSupplyValueGate (a : Applicability) (corporationElectedOrCreditUnionDeemedElected qualifiesDuringCoveredPeriod statutorySupplyTest : Prop) : Prop :=
  a.verified ∧ (corporationElectedOrCreditUnionDeemedElected ∧ qualifiesDuringCoveredPeriod ∧ statutorySupplyTest)

/-- Section 1159.5. Scale statutory component by share of Québec business for out-of-province establishment. -/
def outOfQuebecInstitutionApportionment (a : Applicability) (otherwiseDue quebecBusinessFraction actualDue : Rat)  (coveredFinancialInstitution establishmentOutsideQuebec : Prop) : Prop :=
  a.verified ∧ (coveredFinancialInstitution ∧ establishmentOutsideQuebec ∧ actualDue = otherwiseDue * quebecBusinessFraction)

/-- Section 1159.6. Covered compensation component prorated for year shorter than 359 days. -/
def shortYear359DayProration (a : Applicability) (daysInYear ordinaryComponent prorated : Rat)  (coveredFinancialInstitution : Prop) : Prop :=
  a.verified ∧ (coveredFinancialInstitution ∧ 0 < daysInYear ∧ daysInYear < 359 ∧ prorated = ordinaryComponent * daysInYear / 365)

/-- Section 1159.7. Unincorporated insurer deemed incorporated for this Part. -/
def unincorporatedInsurerDeemedCorporation (a : Applicability) (insuranceCorporationForPart notIncorporated : Prop) : Prop :=
  a.verified ∧ (insuranceCorporationForPart ∧ notIncorporated)

/-- Section 1159.8. Prescribed return duty for noncorporate payer’s specified wage portion. -/
def noncorporateCompensationTaxReturnDuty (a : Applicability) (nonCorporation owesCompensationTax coveredWageTaxPortion : Prop) : Prop :=
  a.verified ∧ (nonCorporation ∧ owesCompensationTax ∧ coveredWageTaxPortion)

/-- Section 1159.9. Accelerated return filing by twentieth day of month following last payment. -/
def cessationCompensationReturnTiming (a : Applicability) (filingDay twentiethDayOfMonthFollowingLastPaid : Nat)  (ceasedOrFailedToPayByDueDate : Prop) : Prop :=
  a.verified ∧ (ceasedOrFailedToPayByDueDate ∧ filingDay ≤ twentiethDayOfMonthFollowingLastPaid)

/-- Section 1159.10. Monthly payment duty applies during institution months. -/
def noncorporateMonthlyCompensationPaymentDuty (a : Applicability) (nonCorporation owesCoveredWageTax financialInstitutionDuringMonth : Prop) : Prop :=
  a.verified ∧ (nonCorporation ∧ owesCoveredWageTax ∧ financialInstitutionDuringMonth)

/-- Section 1159.17. Pay specified percentage of covered premium with section 1171 notice. -/
def financialInstitutionInsuranceCompensationFormula (a : Applicability) (premium fraction compensation : Rat)  (section1171Person financialInstitutionAtContractTime : Prop) : Prop :=
  a.verified ∧ (section1171Person ∧ financialInstitutionAtContractTime ∧ compensation = premium * fraction)

/-- Section 1159.18. Penalty twice tax payable under section 1159.17. -/
def insuranceCompensationPenalty (a : Applicability) (tax penalty : Rat)  (contravenedSection1159_17 : Prop) : Prop :=
  a.verified ∧ (contravenedSection1159_17 ∧ penalty = 2 * tax)

/-- Section 1166. Three ordinary routes for Québec insurance business classification. -/
def carryingOnBusinessInQuebecDefinition (a : Applicability) (ownsQuebecProperty maintainsQuebecEstablishment exercisesCorporateRightsPowersOrObjectsInQuebec : Prop) : Prop :=
  a.verified ∧ (ownsQuebecProperty ∨ maintainsQuebecEstablishment ∨ exercisesCorporateRightsPowersOrObjectsInQuebec)

/-- Section 1166.1. Default retroactive effective date for replacement certificate under insurance tax Part. -/
def insuranceTaxReplacementCertificateEffectiveDate (a : Applicability) (originalEffectiveDate newEffectiveDate : Nat)  (replacedByOtherMinisterOrBody moreSpecificRule replacementProvidesDifferentDate : Prop) : Prop :=
  a.verified ∧ (replacedByOtherMinisterOrBody ∧ ¬ moreSpecificRule ∧ ¬ replacementProvidesDifferentDate ∧ newEffectiveDate = originalEffectiveDate)

/-- Section 1167. Three percent charge on covered premium before insurer minimum amount and exceptions. -/
def insurancePremiumOrdinaryTaxComponent (a : Applicability) (premium premiumTax : Rat)  (insuranceCorporationWithQuebecBusiness excludedSection998b annuityPremium reinsurancePremiumFromInsurer : Prop) : Prop :=
  a.verified ∧ (insuranceCorporationWithQuebecBusiness ∧ ¬ excludedSection998b ∧ ¬ annuityPremium ∧ ¬ reinsurancePremiumFromInsurer ∧ premiumTax = premium * 3 / 100)

/-- Section 1168. Discretionary exemption for premium already taxed elsewhere. -/
def overlappingPremiumTaxExemptionAuthority (a : Applicability) (premiumAlreadyTaxedByOtherJurisdiction ministerConsidersExemptionFair : Prop) : Prop :=
  a.verified ∧ (premiumAlreadyTaxedByOtherJurisdiction ∧ ministerConsidersExemptionFair)

/-- Section 1170. Subtract verified qualifying return premiums and cash value of policyholder dividends. -/
def insurancePremiumOrdinaryDeduction (a : Applicability) (grossPremium eligibleReturnPremiums eligiblePolicyholderDividendCashValue netPremium : Rat) : Prop :=
  a.verified ∧ (netPremium = grossPremium - eligibleReturnPremiums - eligiblePolicyholderDividendCashValue)

/-- Section 1171. Covered foreign insurer contracts trigger sworn written notification by knowledgeable person. -/
def nonResidentInsurerContractNotificationGate (a : Applicability) (contractDate : Nat)  (quebecProperty foreignInsurerWithoutCanadaOffice personHasKnowledge : Prop) : Prop :=
  a.verified ∧ (19470901 < contractDate ∧ quebecProperty ∧ foreignInsurerWithoutCanadaOffice ∧ personHasKnowledge)

/-- Section 1172. Penalty equal to double tax payable under section 1171. -/
def foreignInsuranceReportPenalty (a : Applicability) (tax penalty : Rat)  (contravenedSection1171 : Prop) : Prop :=
  a.verified ∧ (contravenedSection1171 ∧ penalty = 2 * tax)

/-- Section 1173.1. Taxable premium charged three percent before minimum and deemed payer rules. -/
def taxableInsurancePremiumThreePercentComponent (a : Applicability) (taxablePremium tax : Rat)  (insurerCarriesBusinessInQuebec premiumPaidForResidentAtPayment : Prop) : Prop :=
  a.verified ∧ (insurerCarriesBusinessInQuebec ∧ premiumPaidForResidentAtPayment ∧ tax = taxablePremium * 3 / 100)

/-- Section 1173.2. Exemption for specified wage-loss portion with statutory contribution paid and no plan-fund exclusion. -/
def wageLossPremiumPortionExemption (a : Applicability) (fundOfUninsuredEmployeePlan correspondsToInsurancePaymentForWageLoss coveredContributionPaid : Prop) : Prop :=
  a.verified ∧ (¬ fundOfUninsuredEmployeePlan ∧ correspondsToInsurancePaymentForWageLoss ∧ coveredContributionPaid)

/-- Section 1173.3. Combined statutory minimum is 600 dollars where both minima would apply. -/
def combinedInsuranceMinimum (a : Applicability) (combinedMinimum : Rat)  (owesBothSpecifiedMinima : Prop) : Prop :=
  a.verified ∧ (owesBothSpecifiedMinima ∧ combinedMinimum = 600)

/-- Section 1173.3.1. Insurer liable under the first paragraph of section 1167 is not required to pay the section 1173.1 minimum. -/
def section1167PaymentRemovesOtherMinimum (a : Applicability) (owes1167FirstParagraph : Prop) : Prop :=
  a.verified ∧ (owes1167FirstParagraph)

/-- Section 1173.4. Treat unincorporated insurer as corporation for specified rules. -/
def insuranceCorporationDeeming (a : Applicability) (insuranceEntityNotIncorporated applicablePartOrImportedProvision : Prop) : Prop :=
  a.verified ∧ (insuranceEntityNotIncorporated ∧ applicablePartOrImportedProvision)

/-- Section 1174. Government may exempt insurance corporation’s business type by regulation under prescribed conditions. -/
def insuranceBusinessClassExemptionRegulation (a : Applicability) (classOrTypeOfBusiness conditionsPrescribedByGovernment : Prop) : Prop :=
  a.verified ∧ (classOrTypeOfBusiness ∧ conditionsPrescribedByGovernment)

/-- Section 1174.0.1. Book III exemption can attach to prescribed insurer or taxable premium. -/
def bookIIIPremiumTaxExemption (a : Applicability) (prescribedInsurer prescribedTaxablePremium : Prop) : Prop :=
  a.verified ∧ (prescribedInsurer ∨ prescribedTaxablePremium)

/-- Section 1174.0.2. Fraternal benefit society exempt only on payable premiums outside life insurance. -/
def fraternalBenefitSocietyNonLifePremiumExemption (a : Applicability) (fraternalBenefitSociety premiumForLifeInsurance : Prop) : Prop :=
  a.verified ∧ (fraternalBenefitSociety ∧ ¬ premiumForLifeInsurance)

/-- Section 1175. Apply listed procedures with necessary modifications when consistent. -/
def insuranceTaxImportedProvisionsGate (a : Applicability) (listedImportedProvision inconsistentWithInsurancePremiumTaxPart : Prop) : Prop :=
  a.verified ∧ (listedImportedProvision ∧ ¬ inconsistentWithInsurancePremiumTaxPart)

/-- Section 1175.1. Nonresident subsidiary status conditioned on prior whole-year foreign life insurance business. -/
def foreignLifeInsuranceSubsidiaryGate (a : Applicability) (corporationNotResidentInCanada lifeInsuranceBusinessThroughoutLastTaxYear lifeInsuranceBusinessInCanadaDuringThatYear : Prop) : Prop :=
  a.verified ∧ (corporationNotResidentInCanada ∧ lifeInsuranceBusinessThroughoutLastTaxYear ∧ ¬ lifeInsuranceBusinessInCanadaDuringThatYear)

/-- Section 1175.2. Equity and consolidation methods barred in statutory capital determination. -/
def lifeInsurerCapitalAccountingMethodBar (a : Applicability) (capitalMeasure usesEquityAccounting usesConsolidationAccounting : Prop) : Prop :=
  a.verified ∧ (capitalMeasure ∧ (usesEquityAccounting ∨ usesConsolidationAccounting))

/-- Section 1175.3. No duplicate capital deduction unless Part authorizes expressly or by necessary implication. -/
def lifeInsurerCapitalDuplicateDeductionBar (a : Applicability) (alreadyDeductedDirectlyOrIndirectly expressOrNecessaryAuthorization : Prop) : Prop :=
  a.verified ∧ (alreadyDeductedDirectlyOrIndirectly ∧ ¬ expressOrNecessaryAuthorization)

/-- Section 1175.3.1. Default backdating for replacement under life insurer capital Part. -/
def lifeInsurerCapitalReplacementCertificateEffectiveDate (a : Applicability) (originalEffectiveDate newEffectiveDate : Nat)  (replacedByOtherMinisterOrBody moreSpecificRule replacementProvidesDifferentDate : Prop) : Prop :=
  a.verified ∧ (replacedByOtherMinisterOrBody ∧ ¬ moreSpecificRule ∧ ¬ replacementProvidesDifferentDate ∧ newEffectiveDate = originalEffectiveDate)

/-- Section 1175.4. Life insurer tax at 1.25 percent of Québec employed capital times post-cutoff day ratio. -/
def lifeInsurerCapitalTaxProration (a : Applicability) (taxableQuebecCapital daysAfterMay9_1996 tax : Rat)  (carriedOnQuebecBusinessDuringYear : Prop) : Prop :=
  a.verified ∧ (carriedOnQuebecBusinessDuringYear ∧ tax = taxableQuebecCapital * daysAfterMay9_1996 / (80 * 365))

/-- Section 1175.5. Deduct positive excess of Part I tax over verified deemed payments. -/
def lifeInsurerIncomeTaxCreditDeduction (a : Applicability) (partITax deemedPayments deduction : Rat) : Prop :=
  a.verified ∧ (deduction = ratMax 0 (partITax - deemedPayments))

/-- Section 1175.6. Compute A minus statutory B and C for life insurer resident during year. -/
def residentLifeInsurerQuebecEmployedCapital (a : Applicability) (componentA componentB componentC capital : Rat)  (lifeInsurerResidentInCanadaDuringYear : Prop) : Prop :=
  a.verified ∧ (lifeInsurerResidentInCanadaDuringYear ∧ capital = componentA - (componentB + componentC))

/-- Section 1175.7. Nonresident capital net of allowance allocated to Québec share of Canadian business. -/
def nonResidentLifeInsurerQuebecEmployedCapital (a : Applicability) (capital allowance nonQuebecBusinessFraction result : Rat)  (lifeInsurerNonResidentThroughoutYear : Prop) : Prop :=
  a.verified ∧ (lifeInsurerNonResidentThroughoutYear ∧ result = (capital - allowance) * (1 - nonQuebecBusinessFraction))

/-- Section 1175.8. Resident capital formula based on five verified statutory inputs. -/
def residentLifeInsurerCapitalFormula (a : Applicability) (componentA componentB componentC componentD componentE capital : Rat)  (lifeInsurerResidentInCanadaDuringYear : Prop) : Prop :=
  a.verified ∧ (lifeInsurerResidentInCanadaDuringYear ∧ capital = componentA + componentB + 9 * componentC / 10 - 9 * componentD / 10 - componentE)

/-- Section 1175.9. Capital component uses greater of verified net surplus amount and comparator. -/
def nonResidentLifeInsurerSurplusComparisonComponent (a : Applicability) (netSurplus statutoryComparator component : Rat)  (nonResidentThroughoutYear : Prop) : Prop :=
  a.verified ∧ (nonResidentThroughoutYear ∧ component = ratMax netSurplus statutoryComparator)

/-- Section 1175.10. Foreign subsidiary contribution uses hypothetical resident capital less verified exclusions. -/
def foreignInsuranceSubsidiaryCapitalComponent (a : Applicability) (hypotheticalResidentCapital statutoryExclusions component : Rat)  (qualifyingForeignInsuranceSubsidiary : Prop) : Prop :=
  a.verified ∧ (qualifyingForeignInsuranceSubsidiary ∧ component = ratMax 0 (hypotheticalResidentCapital - statutoryExclusions))

/-- Section 1175.11. Aggregate subsidiaries’ reserve liability amounts for verified reporting years. -/
def foreignSubsidiariesReserveLiabilityAggregation (a : Applicability) (verifiedReserveLiabilities : List Rat) (aggregate : Rat) : Prop :=
  a.verified ∧ (aggregate = verifiedReserveLiabilities.foldl (· + ·) 0)

/-- Section 1175.12. Half of qualifying Canadian capital between 10 million and 50 million is one allowance component. -/
def lifeInsurerCapitalAllowanceFirstTier (a : Applicability) (taxableCanadianCapital component : Rat)  (lifeInsurerCarriedOnCanadianBusinessDuringYear : Prop) : Prop :=
  a.verified ∧ (lifeInsurerCarriedOnCanadianBusinessDuringYear ∧ component = ratMax 0 (ratMin 50000000 taxableCanadianCapital - 10000000) / 2)

/-- Section 1175.13. Prescribed related group agreement cannot allocate more than verified statutory group maximum. -/
def relatedInsurersAllowanceAllocationCap (a : Applicability) (allocated statutoryGroupCap : Rat)  (insurerCarriesCanadianBusiness relatedToAnotherCanadianBusinessLifeInsurerAtYearEnd prescribedAgreement : Prop) : Prop :=
  a.verified ∧ (insurerCarriesCanadianBusiness ∧ relatedToAnotherCanadianBusinessLifeInsurerAtYearEnd ∧ prescribedAgreement ∧ allocated ≤ statutoryGroupCap)

/-- Section 1175.14. Apply resident insurer’s statutory Canadian-reserve fraction to capital aggregate. -/
def residentLifeInsurerCanadianCapitalFormula (a : Applicability) (ownCapital foreignSubsidiaryCapital canadianReserveLiabilities allRelevantReserveLiabilities employedCapital : Rat)  (lifeInsurerResidentInCanadaDuringYear : Prop) : Prop :=
  a.verified ∧ (lifeInsurerResidentInCanadaDuringYear ∧ allRelevantReserveLiabilities ≠ 0 ∧ employedCapital = (ownCapital + foreignSubsidiaryCapital) * canadianReserveLiabilities / allRelevantReserveLiabilities)

/-- Section 1175.15. Minister may allocate if agreement not filed within 30 days after receipt. -/
def ministerialAllocationAbsentTimelyAgreement (a : Applicability) (daysAfterRequest : Nat)  (qualifyingRelatedLifeInsurer validRequest agreementNotFiled : Prop) : Prop :=
  a.verified ∧ (qualifyingRelatedLifeInsurer ∧ validRequest ∧ agreementNotFiled ∧ 30 < daysAfterRequest)

/-- Section 1175.16. Capital allowance equals least actual allocated amount among verified applicable allocations. -/
def relatedGroupIndividualMinimumAllocation (a : Applicability) (allocations : List Rat) (allowance : Rat) : Prop :=
  a.verified ∧ (allowance ∈ allocations ∧ ∀ amount ∈ allocations, allowance ≤ amount)

/-- Section 1175.17. Reuse first applicable allowance across relevant year ends in same calendar year. -/
def relatedCorporationSameCalendarYearAllowance (a : Applicability) (firstApplicableAllowance currentAllowance : Rat)  (multipleTaxYearsEndInSameCalendarYear relatedOnAtLeastTwoCoveredYearEnds : Prop) : Prop :=
  a.verified ∧ (multipleTaxYearsEndInSameCalendarYear ∧ relatedOnAtLeastTwoCoveredYearEnds ∧ currentAllowance = firstApplicableAllowance)

/-- Section 1175.18. Deem corporations unrelated when sole relationship is specified public control. -/
def publicControlRelatednessException (a : Applicability) (relatedOnlyByQualifyingPublicControl : Prop) : Prop :=
  a.verified ∧ (relatedOnlyByQualifyingPublicControl)

/-- Section 1175.19. Listed external rules apply with necessary adaptations unless inconsistent. -/
def lifeInsurerCapitalImportedProvisionsGate (a : Applicability) (listedImportedProvision inconsistentWithLifeInsurerCapitalPart : Prop) : Prop :=
  a.verified ∧ (listedImportedProvision ∧ ¬ inconsistentWithLifeInsurerCapitalPart)

/-- Section 1175.19.1. Import section 1 filing-due date meaning. -/
def filingDueDateReference (a : Applicability) (dateVerifiedUnderSection1 : Prop) : Prop :=
  a.verified ∧ (dateVerifiedUnderSection1)

/-- Section 1175.19.2. Prior deduction and later refund of relevant corporate costs trigger repayment tax. -/
def directRepaymentTaxTrigger (a : Applicability) (claimedCapitalTaxDeductionForQualifyingAcquisition laterYearDirectOrIndirectRefundOfRelevantOwnCost : Prop) : Prop :=
  a.verified ∧ (claimedCapitalTaxDeductionForQualifyingAcquisition ∧ laterYearDirectOrIndirectRefundOfRelevantOwnCost)

/-- Section 1175.19.2.1. Deemed refund prerequisites on a qualifying property event within specified period. -/
def deemedRepaymentTaxPropertyGate (a : Applicability) (qualifyingPropertyAcquiredByCorporationOrPartnership withinStatutoryWindow disqualifyingPropertyEvent : Prop) : Prop :=
  a.verified ∧ (qualifyingPropertyAcquiredByCorporationOrPartnership ∧ withinStatutoryWindow ∧ disqualifyingPropertyEvent)

end QuebecLaw.TaxationAct.Provisions8441To8640
