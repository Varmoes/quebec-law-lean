import Std.Internal.Rat

namespace QuebecLaw.TaxationAct.Provisions971To1090

open Std.Internal (Rat)

/-- Verify the applicable edition and the provision’s application to the facts. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 166. Captures ordinary deduction restriction and qualifying issue exception. -/
def incomeBondDeductionRestriction (c : Context) (corporationPaidIncomeBondOrDebentureHolder verifiedIssuanceException : Prop) : Prop :=
  c.sectionApplies "166" ∧
    (corporationPaidIncomeBondOrDebentureHolder ∧ ¬ verifiedIssuanceException)

/-- Section 167. Captures debt disposition and interest entitlement scope. -/
def transfereeAccruedInterestGate (c : Context) (debtDisposed incomeBondOrDebenture transfereeEntitledToPreDispositionInterest : Prop) : Prop :=
  c.sectionApplies "167" ∧
    (debtDisposed ∧ ¬ incomeBondOrDebenture ∧ transfereeEntitledToPreDispositionInterest)

/-- Section 167.1. Captures qualifying debt issuer and stipulated amount context. -/
def stipulatedDebtInterestGate (c : Context) (debtIssuerObligated incomeBondOrDebenture stipulatedAmount : Prop) : Prop :=
  c.sectionApplies "167.1" ∧
    (debtIssuerObligated ∧ ¬ incomeBondOrDebenture ∧ stipulatedAmount)

/-- Section 167.1.1. Captures A minus B accrued interest formula using verified B. -/
def deemedAccruedInterestDifference (c : Context) (verifiedDispositionTrigger : Prop) (dispositionPrice verifiedAdjustment accruedInterest : Rat) : Prop :=
  c.sectionApplies "167.1.1" ∧
    (verifiedDispositionTrigger ∧ accruedInterest = dispositionPrice - verifiedAdjustment)

/-- Section 169. Captures basic interest restriction scope. -/
def thinCapitalizationDeductionBarGate (c : Context) (corporationOrTrust specifiedDebtInterest section1742Exception : Prop) : Prop :=
  c.sectionApplies "169" ∧
    (corporationOrTrust ∧ specifiedDebtInterest ∧ ¬ section1742Exception)

/-- Section 170. Captures disallowed proportion when debt exceeds 150% of equity. -/
def thinCapitalizationPositiveExcessRatio (c : Context) (averageOutstandingDebt equity statutoryProportion : Rat) : Prop :=
  c.sectionApplies "170" ∧
    (0 < averageOutstandingDebt ∧ equity * 3 / 2 < averageOutstandingDebt ∧ statutoryProportion * averageOutstandingDebt = averageOutstandingDebt - equity * 3 / 2)

/-- Section 171. Captures designated nonresident debt computation context. -/
def specifiedOutstandingDebtScope (c : Context) (applying169_170Or172 verifiedSpecifiedNonresidentDebt : Prop) : Prop :=
  c.sectionApplies "171" ∧
    (applying169_170Or172 ∧ verifiedSpecifiedNonresidentDebt)

/-- Section 172. Captures specified person definition and section 173.1 priority. -/
def specifiedNonresidentScope (c : Context) (applyingThinCapitalizationRules section1731Override verifiedStatus : Prop) : Prop :=
  c.sectionApplies "172" ∧
    (applyingThinCapitalizationRules ∧ ¬ section1731Override ∧ verifiedStatus)

/-- Section 173.1. Captures special specified shareholder override gate. -/
def otherwiseSpecifiedShareholderGate (c : Context) (wouldOtherwiseBeSpecifiedShareholder verifiedExceptionConditions : Prop) : Prop :=
  c.sectionApplies "173.1" ∧
    (wouldOtherwiseBeSpecifiedShareholder ∧ verifiedExceptionConditions)

/-- Section 173.2. Captures nonresident corporation scope for deemed specified shareholder. -/
def nonresidentCorporationDeemedStatusGate (c : Context) (corporationNonresident otherStatutoryConditions : Prop) : Prop :=
  c.sectionApplies "173.2" ∧
    (corporationNonresident ∧ otherStatutoryConditions)

/-- Section 173.3. Captures trust residence and relevant federal designation gate. -/
def residentTrustFederalDesignationGate (c : Context) (trustResidentInCanada qualifyingFederalDesignation : Prop) : Prop :=
  c.sectionApplies "173.3" ∧
    (trustResidentInCanada ∧ qualifyingFederalDesignation)

/-- Section 174. Captures scope of arrangement rule in section 174.0.1. -/
def taxpayerDebtArrangementGate (c : Context) (taxpayerOwesAmount otherVerifiedFundingCriteria : Prop) : Prop :=
  c.sectionApplies "174" ∧
    (taxpayerOwesAmount ∧ otherVerifiedFundingCriteria)

/-- Section 174.0.1. Captures section 174 dependency for a covered proportion. -/
def portionOfParticularAmountContext (c : Context) (section174Applies verifiedCoveredPortion : Prop) : Prop :=
  c.sectionApplies "174.0.1" ∧
    (section174Applies ∧ verifiedCoveredPortion)

/-- Section 174.1. Captures partnership member attribution scope. -/
def partnershipMemberAttributionGate (c : Context) (memberOfPartnership applyingNamedThinCapitalizationProvisions : Prop) : Prop :=
  c.sectionApplies "174.1" ∧
    (memberOfPartnership ∧ applyingNamedThinCapitalizationProvisions)

/-- Section 174.2. Captures controlled foreign affiliate interest exception context. -/
def controlledForeignAffiliateInterestException (c : Context) (interestPaidOrPayable otherwiseNondeductible controlledForeignAffiliateOfCanadianCorporation : Prop) : Prop :=
  c.sectionApplies "174.2" ∧
    (interestPaidOrPayable ∧ otherwiseNondeductible ∧ controlledForeignAffiliateOfCanadianCorporation)

/-- Section 175.1. Captures deduction restriction for consideration for future-year services with cash-method exclusion. -/
def prepaidServiceExpenseRestriction (c : Context) (businessOrPropertyIncome cashMethodUnder194 expenseForServiceAfterYearEnd : Prop) : Prop :=
  c.sectionApplies "175.1" ∧
    (businessOrPropertyIncome ∧ ¬ cashMethodUnder194 ∧ expenseForServiceAfterYearEnd)

/-- Section 175.1.1. Captures payment scope and priority override. -/
def businessPaymentSpecialRuleGate (c : Context) (paymentToPersonOrPartnership madeInCourseOfBusiness section85122131Override : Prop) : Prop :=
  c.sectionApplies "175.1.1" ∧
    (paymentToPersonOrPartnership ∧ madeInCourseOfBusiness ∧ ¬ section85122131Override)

/-- Section 175.1.2. Captures two interest categories in special rules. -/
def borrowedMoneyOrPropertyInterestContext (c : Context) (interestPayable onBorrowedMoney onAmountPayableForProperty : Prop) : Prop :=
  c.sectionApplies "175.1.2" ∧
    (interestPayable ∧ (onBorrowedMoney ∨ onAmountPayableForProperty))

/-- Section 175.1.3. Captures settlement or extinguishment branch. -/
def settledExtinguishedDebtGate (c : Context) (debtObligationSettledOrExtinguished : Prop) : Prop :=
  c.sectionApplies "175.1.3" ∧
    (debtObligationSettledOrExtinguished)

/-- Section 175.1.4. Captures payment or substitute debt payment scope. -/
def thirdPartyDebtPaymentContext (c : Context) (personOrPartnershipPaidDebtAmount inOrInLieuOfFullOrPartialPayment : Prop) : Prop :=
  c.sectionApplies "175.1.4" ∧
    (personOrPartnershipPaidDebtAmount ∧ inOrInLieuOfFullOrPartialPayment)

/-- Section 175.1.5. Captures unadjusted interest input for a specific period. -/
def interestBeforeStatutoryAdjustmentContext (c : Context) (periodInterestPayable computedWithout17512 : Prop) : Prop :=
  c.sectionApplies "175.1.5" ∧
    (periodInterestPayable ∧ computedWithout17512)

/-- Section 175.1.6. Captures borrower assumption trigger. -/
def assumedDebtLiabilityGate (c : Context) (borrowerAssumedDebtOfPersonOrPartnership : Prop) : Prop :=
  c.sectionApplies "175.1.6" ∧
    (borrowerAssumedDebtOfPersonOrPartnership)

/-- Section 175.1.7. Captures satisfaction payment trigger. -/
def interestSatisfactionPaymentGate (c : Context) (borrowerPaidToSatisfyIdentifiedInterest : Prop) : Prop :=
  c.sectionApplies "175.1.7" ∧
    (borrowerPaidToSatisfyIdentifiedInterest)

/-- Section 175.1.8. Captures override for aggregate obligation interest. -/
def individualInterestAggregateOverride (c : Context) (individualDebtObligationInterest applyingOverrideToSections17512Through17517 : Prop) : Prop :=
  c.sectionApplies "175.1.8" ∧
    (individualDebtObligationInterest ∧ applyingOverrideToSections17512Through17517)

/-- Section 175.2. Captures scope of section 147 deduction restriction. -/
def section147InterestDeductionRestriction (c : Context) (deductionClaimUnder147 verifiedDisqualifyingIndebtedness : Prop) : Prop :=
  c.sectionApplies "175.2" ∧
    (deductionClaimUnder147 ∧ verifiedDisqualifyingIndebtedness)

/-- Section 175.2.1. Captures deeming at the time of use and for that same purpose. -/
def deemedPropertyDebtTimingTrigger (c : Context) (debtIncurredForProperty propertyOrSubstituteUsedForSection1752Purpose : Prop) : Prop :=
  c.sectionApplies "175.2.1" ∧
    (debtIncurredForProperty ∧ propertyOrSubstituteUsedForSection1752Purpose)

/-- Section 175.2.2. Captures relevant cessation date and capital use condition. -/
def post1993CapitalUseCessationGate (c : Context) (borrowedMoneyCeasedCapitalIncomeUse qualifyingCapitalProperty : Prop) (cessationDate : Nat) : Prop :=
  c.sectionApplies "175.2.2" ∧
    (borrowedMoneyCeasedCapitalIncomeUse ∧ qualifyingCapitalProperty ∧ 19931231 < cessationDate)

/-- Section 175.2.3. Captures business cessation and causally linked borrowing use end after 1993. -/
def post1993BusinessCessationGate (c : Context) (businessCeased borrowingCeasedRelevantUseAsConsequence : Prop) (cessationDate : Nat) : Prop :=
  c.sectionApplies "175.2.3" ∧
    (businessCeased ∧ borrowingCeasedRelevantUseAsConsequence ∧ 19931231 < cessationDate)

/-- Section 175.2.4. Captures the former-business property scope under section 175.2.3(a). -/
def ceasedBusinessPropertyScope (c : Context) (propertyUsedInBusiness businessCeased : Prop) : Prop :=
  c.sectionApplies "175.2.4" ∧
    (propertyUsedInBusiness ∧ businessCeased)

/-- Section 175.2.5. Captures payable amount within special borrowing provisions. -/
def amountPayableForPropertyDeemingGate (c : Context) (amountPayableForProperty applyingNamedBorrowingSections : Prop) : Prop :=
  c.sectionApplies "175.2.5" ∧
    (amountPayableForProperty ∧ applyingNamedBorrowingSections)

/-- Section 175.2.6. Captures covered partnership-interest financing. -/
def borrowedPartnershipInterestGate (c : Context) (borrowedMoneyUsedToAcquirePartnershipInterest qualifyingSubsequentEvent : Prop) : Prop :=
  c.sectionApplies "175.2.6" ∧
    (borrowedMoneyUsedToAcquirePartnershipInterest ∧ qualifyingSubsequentEvent)

/-- Section 175.2.7. Captures replacement borrowing and preceding deemed use gate. -/
def refinancingDeemedBorrowingUseGate (c : Context) (newLoanRepaysPreviouslyBorrowedMoney immediatelyPriorDeemedUseUnder17523c : Prop) : Prop :=
  c.sectionApplies "175.2.7" ∧
    (newLoanRepaysPreviouslyBorrowedMoney ∧ immediatelyPriorDeemedUseUnder17523c)

/-- Section 175.2.8. Captures branch advance definition inputs. -/
def foreignBankBranchAdvanceGate (c : Context) (authorizedForeignBank allocatedOrProvidedAmount qualifyingCanadianBranchPurpose : Prop) : Prop :=
  c.sectionApplies "175.2.8" ∧
    (authorizedForeignBank ∧ allocatedOrProvidedAmount ∧ qualifyingCanadianBranchPurpose)

/-- Section 175.2.9. Captures interest deduction scope. -/
def canadianBankingInterestDeductionGate (c : Context) (authorizedForeignBank earnedIncomeFromCanadianBanking qualifyingInterest : Prop) : Prop :=
  c.sectionApplies "175.2.9" ∧
    (authorizedForeignBank ∧ earnedIncomeFromCanadianBanking ∧ qualifyingInterest)

/-- Section 175.2.10. Captures attribution and records requirement for eligible amounts. -/
def qualifyingBankAccountingEntry (c : Context) (relatesToCanadianBankingBusiness enteredInBusinessAccountingRecords : Prop) : Prop :=
  c.sectionApplies "175.2.10" ∧
    (relatesToCanadianBankingBusiness ∧ enteredInBusinessAccountingRecords)

/-- Section 175.2.11. Captures statutory context for reasonable notional interest. -/
def reasonableNotionalInterestContext (c : Context) (calculationUnder17529SecondParagraphD reasonableNotionalInterest : Prop) : Prop :=
  c.sectionApplies "175.2.11" ∧
    (calculationUnder17529SecondParagraphD ∧ reasonableNotionalInterest)

/-- Section 175.2.12. Captures scope of definitions for weak currency debt. -/
def weakCurrencyExchangeDateScope (c : Context) (debtQualifiesAsWeakCurrency applyingNamedSections : Prop) : Prop :=
  c.sectionApplies "175.2.12" ∧
    (debtQualifiesAsWeakCurrency ∧ applyingNamedSections)

/-- Section 175.2.13. Captures general scope of weak currency debt rules. -/
def weakCurrencyDebtSpecialRuleGate (c : Context) (qualifyingDebt taxpayerOutsideExcludedCorporationClass : Prop) : Prop :=
  c.sectionApplies "175.2.13" ∧
    (qualifyingDebt ∧ taxpayerOutsideExcludedCorporationClass)

/-- Section 175.2.14. Captures hedge-specific application of section 175.2.13. -/
def weakCurrencyHedgeScope (c : Context) (taxpayerEnteredHedgeOfWeakCurrencyDebt : Prop) : Prop :=
  c.sectionApplies "175.2.14" ∧
    (taxpayerEnteredHedgeOfWeakCurrencyDebt)

/-- Section 175.2.15. Captures relevant balance and expression scope. -/
def weakCurrencyPrincipalAmountGate (c : Context) (weakCurrencyDebt outstandingPrincipalExpressedInWeakCurrency : Prop) : Prop :=
  c.sectionApplies "175.2.15" ∧
    (weakCurrencyDebt ∧ outstandingPrincipalExpressedInWeakCurrency)

/-- Section 175.2.16. Captures incorporation of three terms from section 92.23. -/
def insuranceTransitionDefinitionIncorporation (c : Context) (usesVerifiedSection9223Definitions : Prop) : Prop :=
  c.sectionApplies "175.2.16" ∧
    (usesVerifiedSection9223Definitions)

/-- Section 175.2.17. Captures positive amount of negative transition reserve as transition-year deduction. -/
def negativeInsuranceTransitionDeduction (c : Context) (insurerCanadianInsuranceBusiness : Prop) (reserveTransitionAmount deduction : Rat) : Prop :=
  c.sectionApplies "175.2.17" ∧
    (insurerCanadianInsuranceBusiness ∧ reserveTransitionAmount < 0 ∧ deduction = -reserveTransitionAmount)

/-- Section 175.2.18. Captures Canadian insurance transition inclusion trigger. -/
def reserveTransitionIncomeInclusionGate (c : Context) (includedSection9224AmountInTransitionYear canadianInsuranceBusiness : Prop) : Prop :=
  c.sectionApplies "175.2.18" ∧
    (includedSection9224AmountInTransitionYear ∧ canadianInsuranceBusiness)

/-- Section 175.2.19. Captures cessation scope excluding specified amalgamation. -/
def insuranceCessationNotAmalgamation (c : Context) (insurerCeasedBusiness qualifyingAmalgamation : Prop) : Prop :=
  c.sectionApplies "175.2.19" ∧
    (insurerCeasedBusiness ∧ ¬ qualifyingAmalgamation)

/-- Section 175.4. Captures principal-place or exclusive-use and regular-meeting exceptions. -/
def homeWorkspaceDeductionGate (c : Context) (residentInSelfContainedDomesticEstablishment principalWorkplace causesBusinessIncomeExclusively regularContinuousClientMeetings : Prop) : Prop :=
  c.sectionApplies "175.4" ∧
    (residentInSelfContainedDomesticEstablishment ∧ (principalWorkplace ∨ causesBusinessIncomeExclusively ∧ regularContinuousClientMeetings))

/-- Section 175.5. Captures lesser of expense and income bases. -/
def homeWorkspaceDeductionCeiling (c : Context) (workspaceEligible : Prop) (verifiedExpenseBase verifiedIncomeLimit deduction : Rat) : Prop :=
  c.sectionApplies "175.5" ∧
    (workspaceEligible ∧ deduction ≤ verifiedExpenseBase ∧ deduction ≤ verifiedIncomeLimit)

/-- Section 175.6. Captures positive prior-period excess carried to next period. -/
def workspacePriorYearExcess (c : Context) (priorExpenseBase priorIncomeLimit carryForward : Rat) : Prop :=
  c.sectionApplies "175.6" ∧
    (priorIncomeLimit < priorExpenseBase ∧ carryForward = priorExpenseBase - priorIncomeLimit)

/-- Section 175.6.1. Captures $650 cap in specified intermediary gross revenue band. -/
def intermediaryMidBandExpenseCap (c : Context) (qualifyingIntermediaryBusiness : Prop) (deemedGrossRevenue deduction : Rat) : Prop :=
  c.sectionApplies "175.6.1" ∧
    (qualifyingIntermediaryBusiness ∧ 32500 < deemedGrossRevenue ∧ deemedGrossRevenue ≤ 51999 ∧ deduction ≤ 650)

/-- Section 175.7. Captures one disposition route to section 175.9 subject to priority. -/
def transferorDispositionLossRuleGate (c : Context) (qualifyingTaxpayerDisposition section8512228Override : Prop) : Prop :=
  c.sectionApplies "175.7" ∧
    (qualifyingTaxpayerDisposition ∧ ¬ section8512228Override)

/-- Section 175.8. Captures alternative scope for section 175.9. -/
def alternativeDispositionLossRuleGate (c : Context) (personDisposedParticularProperty verifiedOtherRequirements : Prop) : Prop :=
  c.sectionApplies "175.8" ∧
    (personDisposedParticularProperty ∧ verifiedOtherRequirements)

/-- Section 175.9. Captures either statutory route to special loss rule. -/
def lossDeferralRuleApplication (c : Context) (appliesUnder1757 appliesUnder1758 : Prop) : Prop :=
  c.sectionApplies "175.9" ∧
    (appliesUnder1757 ∨ appliesUnder1758)

/-- Section 175.10. Captures qualifying rights and security-only exclusion. -/
def propertyAcquisitionRightScope (c : Context) (rightToAcquireProperty merelySecurityRight : Prop) : Prop :=
  c.sectionApplies "175.10" ∧
    (rightToAcquireProperty ∧ ¬ merelySecurityRight)

/-- Section 175.11. Captures entity and related-position dependency. -/
def offsettingPositionDefinitionGate (c : Context) (positionOfPersonOrPartnership verifiedOffsettingRelationship : Prop) : Prop :=
  c.sectionApplies "175.11" ∧
    (positionOfPersonOrPartnership ∧ verifiedOffsettingRelationship)

/-- Section 175.12. Captures application of disposition rule subject to exception. -/
def positionDispositionSpecialRuleGate (c : Context) (personOrPartnershipDisposedPosition section17513Exception verifiedOtherPrerequisites : Prop) : Prop :=
  c.sectionApplies "175.12" ∧
    (personOrPartnershipDisposedPosition ∧ ¬ section17513Exception ∧ verifiedOtherPrerequisites)

/-- Section 175.13. Captures exclusion from section 175.12. -/
def positionDispositionExceptionGate (c : Context) (transferorPosition verifiedStatutoryException : Prop) : Prop :=
  c.sectionApplies "175.13" ∧
    (transferorPosition ∧ verifiedStatutoryException)

/-- Section 175.14. Captures nonproperty position subject to statutory deeming. -/
def nonPropertyPositionDeemingGate (c : Context) (personOrPartnershipHoldsPosition positionIsProperty : Prop) : Prop :=
  c.sectionApplies "175.14" ∧
    (personOrPartnershipHoldsPosition ∧ ¬ positionIsProperty)

/-- Section 175.15. Captures position and reference-year requirement for presumption. -/
def positionPresumptionGate (c : Context) (verifiedReferencedPositionInTaxationYear otherStatutoryPrerequisites : Prop) : Prop :=
  c.sectionApplies "175.15" ∧
    (verifiedReferencedPositionInTaxationYear ∧ otherStatutoryPrerequisites)

/-- Section 176. Captures main section 176 scope subject to 176.1. -/
def financingExpenseDeductionGate (c : Context) (qualifyingAmount noOtherDeduction notExcludedBySecondParagraph : Prop) : Prop :=
  c.sectionApplies "176" ∧
    (qualifyingAmount ∧ noOtherDeduction ∧ notExcludedBySecondParagraph)

/-- Section 176.1. Captures 20% times days divided by 365 and remaining expense ceilings. -/
def financingExpenseAnnualCap (c : Context) (expense priorDeductibleAggregate claim : Rat) (daysInYear : Nat) : Prop :=
  c.sectionApplies "176.1" ∧
    (claim ≤ expense * Std.Internal.mkRat daysInYear 1 / 1825 ∧ claim ≤ expense - priorDeductibleAggregate)

/-- Section 176.2. Captures whole-borrowing termination context. -/
def allDebtObligationsTerminationGate (c : Context) (allDebtObligationsForCoveredBorrowing terminatedInTaxationYear : Prop) : Prop :=
  c.sectionApplies "176.2" ∧
    (allDebtObligationsForCoveredBorrowing ∧ terminatedInTaxationYear)

/-- Section 176.3. Captures cessation trigger for exceptions to financing expense rules. -/
def partnershipDissolutionSpecialRuleGate (c : Context) (partnershipCeasedToExistInFiscalPeriod : Prop) : Prop :=
  c.sectionApplies "176.3" ∧
    (partnershipCeasedToExistInFiscalPeriod)

/-- Section 176.4. Captures fee deduction scope and exclusion. -/
def specifiedFinancingFeeDeductionGate (c : Context) (qualifyingFeePayable excludedBySection1765 : Prop) : Prop :=
  c.sectionApplies "176.4" ∧
    (qualifyingFeePayable ∧ ¬ excludedBySection1765)

/-- Section 176.5. Captures one excluded payment type. -/
def productionContingentPaymentExclusion (c : Context) (dependsOnUseOrProductionFromProperty : Prop) : Prop :=
  c.sectionApplies "176.5" ∧
    (dependsOnUseOrProductionFromProperty)

/-- Section 176.6. Captures policy classification and exclusions. -/
def lifePolicyLeastDeductionGate (c : Context) (qualifyingLifePolicy annuityOrLeveragedInsuredAnnuity : Prop) : Prop :=
  c.sectionApplies "176.6" ∧
    (qualifyingLifePolicy ∧ ¬ annuityOrLeveragedInsuredAnnuity)

/-- Section 177. Captures prior inclusion and current repayment conditions. -/
def priorShareholderLoanRepaymentDeduction (c : Context) (repaidThisYear previouslyIncludedUnderSection113 : Prop) : Prop :=
  c.sectionApplies "177" ∧
    (repaidThisYear ∧ previouslyIncludedUnderSection113)

/-- Section 179. Captures payment and instrument context. -/
def debtPrincipalPaymentDeductionGate (c : Context) (paidPrincipalInYear qualifyingDebtInstrument : Prop) : Prop :=
  c.sectionApplies "179" ∧
    (paidPrincipalInYear ∧ qualifyingDebtInstrument)

/-- Section 180. Captures filing election and acquisition conditions. -/
def depreciablePropertyElectionGate (c : Context) (acquiredDepreciablePropertyInYear electedInFiscalReturn : Prop) : Prop :=
  c.sectionApplies "180" ∧
    (acquiredDepreciablePropertyInYear ∧ electedInFiscalReturn)

/-- Section 181. Captures covered borrowing purpose. -/
def explorationDevelopmentBorrowingGate (c : Context) (borrowingUsedForExplorationDevelopmentOrAcquisition qualifyingExpenses : Prop) : Prop :=
  c.sectionApplies "181" ∧
    (borrowingUsedForExplorationDevelopmentOrAcquisition ∧ qualifyingExpenses)

/-- Section 182. Captures eligibility and required election location. -/
def eligibleTaxpayerReturnElection (c : Context) (qualifyingSecondParagraphTaxpayer electionInFiscalReturn : Prop) : Prop :=
  c.sectionApplies "182" ∧
    (qualifyingSecondParagraphTaxpayer ∧ electionInFiscalReturn)

/-- Section 183. Captures replacement-borrowing scope and priority. -/
def replacementBorrowingDeemedUseGate (c : Context) (borrowedMoneyUsedToRepayPriorBorrowingOrPayPropertyPrice section17527Override : Prop) : Prop :=
  c.sectionApplies "183" ∧
    (borrowedMoneyUsedToRepayPriorBorrowingOrPayPropertyPrice ∧ ¬ section17527Override)

/-- Section 184. Captures business sale and debt income prerequisite. -/
def businessDebtSaleElectionGate (c : Context) (soldAllOrSubstantiallyAllBusinessProperty includedDebtsCountedInVendorIncome : Prop) : Prop :=
  c.sectionApplies "184" ∧
    (soldAllOrSubstantiallyAllBusinessProperty ∧ includedDebtsCountedInVendorIncome)

/-- Section 185. Captures joint declared debt price subject to section 422. -/
def declaredDebtPriceScope (c : Context) (jointVendorPurchaserDeclaration section422Override : Prop) : Prop :=
  c.sectionApplies "185" ∧
    (jointVendorPurchaserDeclaration ∧ ¬ section422Override)

/-- Section 186. Captures cessation or sale followed by inventory disposition. -/
def inventorySaleAfterBusinessEventGate (c : Context) (businessCeasedOrWholeOrPartSold disposedInventoryOnOrAfterEvent : Prop) : Prop :=
  c.sectionApplies "186" ∧
    (businessCeasedOrWholeOrPartSold ∧ disposedInventoryOnOrAfterEvent)

/-- Section 187. Captures inventory deeming for section 186. -/
def hypotheticalInventoryDefinitionGate (c : Context) (wouldBeInventoryUnderStatutoryHypothesis applyingSection186 : Prop) : Prop :=
  c.sectionApplies "187" ∧
    (wouldBeInventoryUnderStatutoryHypothesis ∧ applyingSection186)

/-- Section 189. Captures covered cessation and successor class. -/
def spousalOrControlledBusinessContinuation (c : Context) (individualCeasedBusiness spouseOrStatutorilyControlledCorporationContinues : Prop) : Prop :=
  c.sectionApplies "189" ∧
    (individualCeasedBusiness ∧ spouseOrStatutorilyControlledCorporationContinues)

/-- Section 190. Captures trigger for special fiscal period treatment. -/
def soleProprietorBusinessSale (c : Context) (soleProprietor disposedBusinessDuringFiscalPeriod : Prop) : Prop :=
  c.sectionApplies "190" ∧
    (soleProprietor ∧ disposedBusinessDuringFiscalPeriod)

/-- Section 191.1. Captures specified 1987 transition year date boundaries. -/
def bankFirstRelevantTaxationYear (c : Context) (firstRelevantBankYear : Prop) (startDate endDate : Nat) : Prop :=
  c.sectionApplies "191.1" ∧
    (firstRelevantBankYear ∧ 19870617 < startDate ∧ 19871231 < endDate)

/-- Section 191.2. Captures deduction cap on verified component sum. -/
def bankDeductionAggregateCap (c : Context) (bank : Prop) (verifiedAggregate deduction : Rat) : Prop :=
  c.sectionApplies "191.2" ∧
    (bank ∧ deduction ≤ verifiedAggregate)

/-- Section 191.3. Captures specified bank-income computation scope. -/
def bankIncomeSpecialRulesGate (c : Context) (bankIncome namedInclusionProvisionApplies : Prop) : Prop :=
  c.sectionApplies "191.3" ∧
    (bankIncome ∧ namedInclusionProvisionApplies)

/-- Section 191.4. Captures named Minister’s rules source. -/
def ministerContingencyRulesReference (c : Context) (rulesForDeterminationOfBankAppropriationsForContingencies : Prop) : Prop :=
  c.sectionApplies "191.4" ∧
    (rulesForDeterminationOfBankAppropriationsForContingencies)

/-- Section 192. Captures default scope subject to section and regulatory exclusions. -/
def crownBodyApplicationGate (c : Context) (stateBodyOrFederalCrownBody applyingSection985 regulatoryException : Prop) : Prop :=
  c.sectionApplies "192" ∧
    (stateBodyOrFederalCrownBody ∧ ¬ applyingSection985 ∧ ¬ regulatoryException)

/-- Section 192.1. Captures Crown business-income/loss context. -/
def crownBusinessIncomeContext (c : Context) (stateBodyOrFederalCrownBody businessIncomeOrLoss : Prop) : Prop :=
  c.sectionApplies "192.1" ∧
    (stateBodyOrFederalCrownBody ∧ businessIncomeOrLoss)

/-- Section 193. Captures Crown land and prescribed body gate. -/
def crownLandTransferForDispositionGate (c : Context) (crownLandTransferredForDisposition prescribedTransfereeBody : Prop) : Prop :=
  c.sectionApplies "193" ∧
    (crownLandTransferredForDisposition ∧ prescribedTransfereeBody)

/-- Section 193.1. Captures business inventory valuation at cost under ordinary rule. -/
def allowanceCostValuation (c : Context) (acquiredCost inventoryValue : Rat) : Prop :=
  c.sectionApplies "193.1" ∧
    (inventoryValue = acquiredCost)

/-- Section 193.2. Captures (A+B)/C cost for all identical allowances. -/
def identicalAllowancesAverageCost (c : Context) (qualifyingIdenticalAcquisition : Prop) (previousCost newCost unitCount deemedUnitCost : Rat) : Prop :=
  c.sectionApplies "193.2" ∧
    (qualifyingIdenticalAcquisition ∧ 0 < unitCount ∧ deemedUnitCost = (previousCost + newCost) / unitCount)

/-- Section 193.3. Captures A + B × C ceiling with verified remaining units. -/
def emissionObligationDeductionCeiling (c : Context) (costOfSettledOrHeld remainingRequiredUnits yearEndUnitFairValue deduction : Rat) : Prop :=
  c.sectionApplies "193.3" ∧
    (deduction ≤ costOfSettledOrHeld + remainingRequiredUnits * yearEndUnitFairValue)

/-- Section 193.4. Captures inclusion in subsequent business income of deduction for unsettled obligation. -/
def priorYearEmissionDeductionInclusion (c : Context) (verifiedPriorDeductionForUnsettledObligation currentIncomeInclusion : Rat) : Prop :=
  c.sectionApplies "193.4" ∧
    (currentIncomeInclusion = verifiedPriorDeductionForUnsettledObligation)

/-- Section 193.5. Captures proceeds at cost upon qualifying surrender. -/
def surrenderedAllowanceProceeds (c : Context) (surrenderedToSettleEmissionObligation : Prop) (taxpayerCost deemedProceeds : Rat) : Prop :=
  c.sectionApplies "193.5" ∧
    (surrenderedToSettleEmissionObligation ∧ deemedProceeds = taxpayerCost)

/-- Section 193.6. Captures lower of cost and fair value at applicable year end. -/
def lossRestrictionAllowanceLowerValue (c : Context) (heldAtYearEndBeforeLossRestriction : Prop) (cost fairMarketValue inventoryValue : Rat) : Prop :=
  c.sectionApplies "193.6" ∧
    (heldAtYearEndBeforeLossRestriction ∧ inventoryValue = (if cost ≤ fairMarketValue then cost else fairMarketValue))

/-- Section 194. Captures valid federal election and statutory date for farming or fishing cash method. -/
def farmingOrFishingCashMethodGate (c : Context) (farmingBusiness fishingBusiness validFederalElection : Prop) (electionDate : Nat) : Prop :=
  c.sectionApplies "194" ∧
    ((farmingBusiness ∨ fishingBusiness) ∧ validFederalElection ∧ 20061219 < electionDate)

/-- Section 194.0.1. Captures special cash-method scope. -/
def cashMethodSection422Scope (c : Context) (section422AppliesForSpecifiedReason applying194Through197 : Prop) : Prop :=
  c.sectionApplies "194.0.1" ∧
    (section422AppliesForSpecifiedReason ∧ applying194Through197)

/-- Section 194.2. Captures inventory type for special valuation. -/
def inventoryCashMethodValuationGate (c : Context) (inventoryRelevantTo194SecondParagraphC : Prop) : Prop :=
  c.sectionApplies "194.2" ∧
    (inventoryRelevantTo194SecondParagraphC)

/-- Section 194.3. Captures under-51-week substitution for 70 with statutory day formula. -/
def shortYearInventoryPercentage (c : Context) (daysInTaxYear : Nat) (adjustedPercentage : Rat) : Prop :=
  c.sectionApplies "194.3" ∧
    (daysInTaxYear < 357 ∧ adjustedPercentage = 100 - 30 * Std.Internal.mkRat daysInTaxYear 1 / 365)

/-- Section 195. Captures prior cash-method use prerequisite. -/
def previousCashMethodUseGate (c : Context) (usedSection194CashMethodForFarmingOrFishing : Prop) : Prop :=
  c.sectionApplies "195" ∧
    (usedSection194CashMethodForFarmingOrFishing)

/-- Section 196. Captures former cash-method business year-end context. -/
def formerCashMethodBusinessYearEndGate (c : Context) (businessPreviouslyUsedCashMethod qualifiesAtYearEnd : Prop) : Prop :=
  c.sectionApplies "196" ∧
    (businessPreviouslyUsedCashMethod ∧ qualifiesAtYearEnd)

/-- Section 197. Captures business debt receipt as trigger for income inclusion. -/
def laterCashReceiptsIncomeGate (c : Context) (paymentReceivedForDebtsFromBusiness : Prop) : Prop :=
  c.sectionApplies "197" ∧
    (paymentReceivedForDebtsFromBusiness)

/-- Section 198. Captures land clearing expense timing and business scope. -/
def farmingLandClearingDeductionGate (c : Context) (farmingBusiness landClearingAmountPaidByYearEnd : Prop) : Prop :=
  c.sectionApplies "198" ∧
    (farmingBusiness ∧ landClearingAmountPaidByYearEnd)

/-- Section 199. Captures animal class and disposition framework. -/
def basicHerdDispositionGate (c : Context) (basicHerdOfAnimalClass disposedAnimalOfThatClass verifiedQualifyingCircumstances : Prop) : Prop :=
  c.sectionApplies "199" ∧
    (basicHerdOfAnimalClass ∧ disposedAnimalOfThatClass ∧ verifiedQualifyingCircumstances)

/-- Section 200. Captures deduction trigger for herd count and income rules. -/
def herdCountDeductionGate (c : Context) (dispositionReferredToIn199FirstParagraph : Prop) : Prop :=
  c.sectionApplies "200" ∧
    (dispositionReferredToIn199FirstParagraph)

/-- Section 201. Captures prior-herd excess over reduction and current animals. -/
def herdExcessReduction (c : Context) (priorHerdCount section200CountReduction currentAnimals excess : Nat) : Prop :=
  c.sectionApplies "201" ∧
    (section200CountReduction + currentAnimals < priorHerdCount ∧ excess = priorHerdCount - section200CountReduction - currentAnimals)

/-- Section 202. Captures relevant class and inventory reference time. -/
def basicHerdDefinitionContext (c : Context) (verifiedAnimalClass animalsOnHandAtReferenceTime : Prop) : Prop :=
  c.sectionApplies "202" ∧
    (verifiedAnimalClass ∧ animalsOnHandAtReferenceTime)

/-- Section 203. Captures group class deeming and exception dependency. -/
def animalSeparateClassGate (c : Context) (groupDescribedIn202bIOrII numberException : Prop) : Prop :=
  c.sectionApplies "203" ∧
    (groupDescribedIn202bIOrII ∧ ¬ numberException)

/-- Section 204. Captures one exclusion from herd count. -/
def feederAnimalExcludedFromCount (c : Context) (acquiredForFeederOperation : Prop) : Prop :=
  c.sectionApplies "204" ∧
    (acquiredForFeederOperation)

/-- Section 205. Captures chief-source gate for farm loss limitation. -/
def restrictFarmLossScope (c : Context) (farmingChiefSource farmingCombinedWithSubordinateSource : Prop) : Prop :=
  c.sectionApplies "205" ∧
    (¬ farmingChiefSource ∧ ¬ farmingCombinedWithSubordinateSource)

/-- Section 206. Captures one combined-business exception to section 205. -/
def farmingManufacturingExceptionGate (c : Context) (chiefSourceQualifyingCombinationOfFarmingAndManufacturing : Prop) : Prop :=
  c.sectionApplies "206" ∧
    (chiefSourceQualifyingCombinationOfFarmingAndManufacturing)

/-- Section 207. Captures excess formula before any applicable section 7.5 treatment. -/
def restrictedFarmLossExcess (c : Context) (verifiedLossUnder205AI verifiedCapUnder205AII verifiedAdjustmentReduction rawRestrictedFarmLoss : Rat) : Prop :=
  c.sectionApplies "207" ∧
    (rawRestrictedFarmLoss = verifiedLossUnder205AI - (verifiedCapUnder205AII + verifiedAdjustmentReduction))

/-- Section 208. Captures reserve as lesser verified aggregate. -/
def insuranceUnearnedReserveCap (c : Context) (qualifyingInsuranceAgentOrBrokerBusiness : Prop) (verifiedProratedCommissions verifiedSection150Amount deduction : Rat) : Prop :=
  c.sectionApplies "208" ∧
    (qualifyingInsuranceAgentOrBrokerBusiness ∧ deduction = (if verifiedProratedCommissions ≤ verifiedSection150Amount then verifiedProratedCommissions else verifiedSection150Amount))

/-- Section 209. Captures reversal of prior-year deduction into business income. -/
def priorInsuranceReserveIncomeInclusion (c : Context) (insuranceAgentOrBroker : Prop) (previousSection208Deduction incomeInclusion : Rat) : Prop :=
  c.sectionApplies "209" ∧
    (insuranceAgentOrBroker ∧ incomeInclusion = previousSection208Deduction)

/-- Section 209.0.1. Captures continuous business and qualifying taxation-year endpoint. -/
def post1990YearOngoingBusinessGate (c : Context) (carriedOnBusinessThroughoutYear : Prop) (yearEndDate : Nat) : Prop :=
  c.sectionApplies "209.0.1" ∧
    (carriedOnBusinessThroughoutYear ∧ 19901231 < yearEndDate)

end QuebecLaw.TaxationAct.Provisions971To1090
