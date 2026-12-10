import Std

namespace QuebecLaw.TaxationApplication.Provisions001To067

/-- Applicability is independently established for the event and legal text. -/
structure Applicability where
  verifiedTextForEvent : Prop
  verifiedTemporalAndPlanScope : Prop

def Applicability.verified (a : Applicability) : Prop :=
  a.verifiedTextForEvent ∧ a.verifiedTemporalAndPlanScope

/-- Section 1. Ordinary application of statutory former Corporation Tax Act definition. -/
def formerCorporationTaxActReference (a : Applicability) (referenceUsesDefinedExpression contextRequiresDifferentMeaning : Prop) : Prop :=
  a.verified ∧ (referenceUsesDefinedExpression ∧ ¬ contextRequiresDifferentMeaning)

/-- Section 1.1. All legal persons qualify, regardless of pecuniary purpose. -/
def corporationAsLegalPerson (a : Applicability) (legalPerson : Prop) : Prop :=
  a.verified ∧ (legalPerson)

/-- Section 2. Include receipt omitted in former receivable year despite accounting method. -/
def receivedButPreviouslyOmittedIncome (a : Applicability) (coveredBusiness underAdoptedMethodWouldBelongToFormerYear omittedFromFormerIncome receivedInNewYear : Prop) : Prop :=
  a.verified ∧ (coveredBusiness ∧ underAdoptedMethodWouldBelongToFormerYear ∧ omittedFromFormerIncome ∧ receivedInNewYear)

/-- Section 3. New Act transaction reference extends to corresponding former matter. -/
def correspondingFormerTransaction (a : Applicability) (newActReference correspondingFormerTransaction : Prop) : Prop :=
  a.verified ∧ (newActReference ∧ correspondingFormerTransaction)

/-- Section 4. Replacement alone does not invalidate covered former deeds or transactions. -/
def replacementDoesNotInvalidate (a : Applicability) (validUnderFormerActs reasonOnlyReplacement : Prop) : Prop :=
  a.verified ∧ (validUnderFormerActs ∧ reasonOnlyReplacement)

/-- Section 5. Deemed January 1, 1972 investment date for covered RRSP trust window. -/
def deemedRetirementTrustInvestmentDate (a : Applicability) (investmentDate deemedDate : Nat)  (trustGovernedByRegisteredPlan : Prop) : Prop :=
  a.verified ∧ (trustGovernedByRegisteredPlan ∧ 19710618 < investmentDate ∧ investmentDate < 19720101 ∧ deemedDate = 19720101)

/-- Section 5.0.1. Section 1011 excluded for covered waiver filed before July 8, 1972. -/
def waiverExcludesSection1011 (a : Applicability) (filedDate : Nat)  (waiverUnder1010 : Prop) : Prop :=
  a.verified ∧ (waiverUnder1010 ∧ filedDate < 19720708)

/-- Section 5.1. Use corresponding predecessor federal tax provisions before applicable federal transition date. -/
def federalPreApplicationReference (a : Applicability) (qualifyingFederalReference beforeApplicableFederalTransitionDate : Prop) : Prop :=
  a.verified ∧ (qualifyingFederalReference ∧ beforeApplicableFederalTransitionDate)

/-- Section 5.2. Covered references before March 20, 1997 deemed to use replaced terminology. -/
def formerTerminologyBeforeMarch1997 (a : Applicability) (dateKey : Nat)  (replacementUnderSpecifiedAct contextPermits : Prop) : Prop :=
  a.verified ∧ (dateKey < 19970320 ∧ replacementUnderSpecifiedAct ∧ contextPermits)

/-- Section 5.2.1. English labour-to-manpower deeming with separate date keys for tax-year end and provision application. -/
def englishManpowerTerminology (a : Applicability) (dateKey : Nat)  (englishLabourTerm firstDivisionRoute secondDivisionRoute : Prop) : Prop :=
  a.verified ∧ ((englishLabourTerm ∧ firstDivisionRoute ∧ dateKey < 19970418) ∨ (englishLabourTerm ∧ secondDivisionRoute ∧ dateKey < 19980401))

/-- Section 5.3. Section 43 exclusion for pre-June 19, 1971 plan and loss event before 1974. -/
def historicIncomeLossPlanExclusion (a : Applicability) (planDate lossEventDate : Nat)  (coveredPlanAmount : Prop) : Prop :=
  a.verified ∧ (coveredPlanAmount ∧ planDate < 19710619 ∧ lossEventDate < 19740101)

/-- Section 6. Transitional capital-cost route for pre-1972 property subject to former treatment. -/
def historicCapitalCostScope (a : Applicability) (acquiredBefore1972 usesFormerCapitalCostRule : Prop) : Prop :=
  a.verified ∧ (acquiredBefore1972 ∧ usesFormerCapitalCostRule)

/-- Section 7. Use verified former-law depreciation and undepreciated balance as of opening 1972 year. -/
def carryForwardHistoricDepreciation (a : Applicability) (atStartOf1972TaxYear usesFormerDepreciationAndRemainingCost : Prop) : Prop :=
  a.verified ∧ (atStartOf1972TaxYear ∧ usesFormerDepreciationAndRemainingCost)

/-- Section 8. Opposite excesses define deductible and taxable differences. -/
def historicDepreciationDifferences (a : Applicability) (straightLineUcc diminishingBalanceUcc deductible taxable : Nat) : Prop :=
  a.verified ∧ (deductible = straightLineUcc - diminishingBalanceUcc ∧ taxable = diminishingBalanceUcc - straightLineUcc)

/-- Section 9. Use verified historical depreciation method and date for section 8 balances. -/
def formerDepreciationBalanceDefinitions (a : Applicability) (usesFormerRatesForSpecifiedMethod appropriateHistoricDate : Prop) : Prop :=
  a.verified ∧ (usesFormerRatesForSpecifiedMethod ∧ appropriateHistoricDate)

/-- Section 10. Apply verified statutory bracket fraction, remaining balance and half-net-income cap. -/
def annualHistoricDeductionCap (a : Applicability) (differenceCents priorDeductedCents netIncomeBeforeDeduction fractionDenominator deductionCents : Nat)  (statutoryConditions : Prop) : Prop :=
  a.verified ∧ (statutoryConditions ∧ 0 < fractionDenominator ∧ deductionCents ≤ differenceCents - priorDeductedCents ∧ fractionDenominator * deductionCents ≤ differenceCents ∧ 2 * deductionCents ≤ netIncomeBeforeDeduction)

/-- Section 11. Deduct remaining deductible difference on disposition of all capital property in same tax year. -/
def recoverRemainingDeductibleDifference (a : Applicability) (remaining deduction : Nat)  (disposedAllCapitalPropertyInSameYear : Prop) : Prop :=
  a.verified ∧ (disposedAllCapitalPropertyInSameYear ∧ deduction = remaining)

/-- Section 12. Include full taxable difference in ordinary up-to-$1,000 bracket. -/
def smallHistoricTaxableDifference (a : Applicability) (taxableDifferenceCents includedCents : Nat)  (formerDepreciationTransition yearBeganAfter1961 : Prop) : Prop :=
  a.verified ∧ (formerDepreciationTransition ∧ yearBeganAfter1961 ∧ taxableDifferenceCents ≤ 100000 ∧ includedCents = taxableDifferenceCents)

/-- Section 13. Prorate section 12(b) inclusion by claimed share of allowable depreciation. -/
def prorateTaxableDifferenceAddition (a : Applicability) (claimedDepreciation allowableDepreciation fullAddition included : Nat) : Prop :=
  a.verified ∧ (0 < claimedDepreciation ∧ claimedDepreciation < allowableDepreciation ∧ included * allowableDepreciation = fullAddition * claimedDepreciation)

/-- Section 14. Recognize remaining balance when all class property disposed of or qualifying undepreciated balance condition holds. -/
def accelerateRemainingTaxableDifference (a : Applicability) (allClassPropertyDisposed balanceConditionVerified : Prop) : Prop :=
  a.verified ∧ (allClassPropertyDisposed ∨ balanceConditionVerified)

/-- Section 14.1. Cooperative opening 1972 balances determined as though always subject to former corporate tax. -/
def cooperativeDeemedOpeningBalances (a : Applicability) (cooperativeUnderFormerAct firstDayOf1972TaxYear asIfAlwaysSubjectToFormerAct : Prop) : Prop :=
  a.verified ∧ (cooperativeUnderFormerAct ∧ firstDayOf1972TaxYear ∧ asIfAlwaysSubjectToFormerAct)

/-- Section 15. Covered old depreciable property proceeds for specified purposes equal capital cost plus excess over valuation-day FMV. -/
def deemedPre1972DispositionProceeds (a : Applicability) (capitalCost valuationDayFmv actualProceeds deemedProceeds : Nat)  (qualifyingProperty continuousOwnership : Prop) : Prop :=
  a.verified ∧ (qualifyingProperty ∧ continuousOwnership ∧ capitalCost < valuationDayFmv ∧ capitalCost < actualProceeds ∧ deemedProceeds = capitalCost + (actualProceeds - valuationDayFmv))

/-- Section 16. Section 15 excluded for listed transfer provisions. -/
def excludeSection15ForListedTransfer (a : Applicability) (section440Applies section444Applies section454Applies : Prop) : Prop :=
  a.verified ∧ (section440Applies ∨ section444Applies ∨ section454Applies)

/-- Section 17. Covered post-1971 successor treated as acquiring pre-1972 and continuously owning property for section 15. -/
def pre1972AcquisitionContinuityDeemed (a : Applicability) (qualifyingListedRollover prescribedDepreciableProperty predecessorPre1972AndContinuous : Prop) : Prop :=
  a.verified ∧ (qualifyingListedRollover ∧ prescribedDepreciableProperty ∧ predecessorPre1972AndContinuous)

/-- Section 18. Qualifying non-arm’s-length chain uses original owner’s capital cost. -/
def nonArmLengthHistoricCapitalCost (a : Applicability) (originalOwnerCost deemedCost : Nat)  (covered1972Chain devolvedBefore1972 : Prop) : Prop :=
  a.verified ∧ (covered1972Chain ∧ devolvedBefore1972 ∧ deemedCost = originalOwnerCost)

/-- Section 19. Covered in-kind dividend property deemed acquired at acquisition fair market value. -/
def inKindDividendCapitalCost (a : Applicability) (acquisitionFairMarketValue deemedCapitalCost : Nat)  (acquiredBefore1972 inKindDividend stockDividend excludedProperty : Prop) : Prop :=
  a.verified ∧ (acquiredBefore1972 ∧ inKindDividend ∧ ¬ stockDividend ∧ ¬ excludedProperty ∧ deemedCapitalCost = acquisitionFairMarketValue)

/-- Section 20. Section 94 excluded when qualifying farming or fishing property disposed of. -/
def farmingOrFishingDispositionExclusion (a : Applicability) (farmOrFishingIncome disposedQualifyingPre1972Property meetsSection20Conditions : Prop) : Prop :=
  a.verified ∧ (farmOrFishingIncome ∧ disposedQualifyingPre1972Property ∧ meetsSection20Conditions)

/-- Section 21. Definition of partner for historic federal-style depreciation transition. -/
def ordinaryHistoricPartner (a : Applicability) (memberAtEndOf1971 continuouslyFromApplicableStart reasonablePropertyInterest : Prop) : Prop :=
  a.verified ∧ (memberAtEndOf1971 ∧ continuouslyFromApplicableStart ∧ reasonablePropertyInterest)

/-- Section 22. Sections 23–27 apply to property of prescribed class held December 31, 1971. -/
def prescribedPartnershipPropertyRoute (a : Applicability) (partnershipHeldPrescribedClassAtEndOf1971 : Prop) : Prop :=
  a.verified ∧ (partnershipHeldPrescribedClassAtEndOf1971)

/-- Section 23. Allocate class cost to property by December 31, 1971 relative FMV. -/
def allocatePartnershipClassCost (a : Applicability) (partnershipClassCost propertyFmv classFmv propertyCost : Nat) : Prop :=
  a.verified ∧ (0 < classFmv ∧ propertyFmv ≤ classFmv ∧ propertyCost * classFmv = partnershipClassCost * propertyFmv)

/-- Section 24. Compute deemed prior capital cost allowances from class-cost difference. -/
def partnershipDeemedPriorDepreciation (a : Applicability) (capitalCost undepreciatedCapitalCost deemedPriorDepreciation : Nat) : Prop :=
  a.verified ∧ (undepreciatedCapitalCost ≤ capitalCost ∧ deemedPriorDepreciation = capitalCost - undepreciatedCapitalCost)

/-- Section 25. Post-1971 deduction up to verified undeducted balance for prescribed-class property. -/
def partnerTransitionalDeduction (a : Applicability) (year priorDeducted computedAggregate claimed : Nat)  (prescribedClassRoute : Prop) : Prop :=
  a.verified ∧ (prescribedClassRoute ∧ 1972 ≤ year ∧ claimed ≤ computedAggregate - priorDeducted)

/-- Section 26. Late-joining continuous partner limited to 10% of section 25 aggregate. -/
def lateJoiningPartnerLimit (a : Applicability) (base deduction : Nat)  (joinedAfterJune18_1971 stayedThroughEndOf1971 : Prop) : Prop :=
  a.verified ∧ (joinedAfterJune18_1971 ∧ stayedThroughEndOf1971 ∧ 10 * deduction ≤ base)

/-- Section 27. Treat deduction under sections 25 or 26 as Title VI deduction for section 28 purposes. -/
def prescribedClassDeductionClassification (a : Applicability) (deductionUnder25Or26 : Prop) : Prop :=
  a.verified ∧ (deductionUnder25Or26)

/-- Section 28. Sections 29–33 apply to qualifying non-prescribed depreciable property held at year-end 1971. -/
def nonPrescribedPartnershipPropertyRoute (a : Applicability) (partnershipHeldUnprescribedDepreciablePropertyAtEndOf1971 : Prop) : Prop :=
  a.verified ∧ (partnershipHeldUnprescribedDepreciablePropertyAtEndOf1971)

/-- Section 29. Compute non-prescribed property capital cost as though prescribed class under section 23. -/
def deemClassForCapitalCostCalculation (a : Applicability) (section28Property appliedSection23WithNecessaryDeeming : Prop) : Prop :=
  a.verified ∧ (section28Property ∧ appliedSection23WithNecessaryDeeming)

/-- Section 30. Transitional undepreciated capital cost calculated under linked rule. -/
def historicPartnershipUccRoute (a : Applicability) (section28Property after1971 computedWithSection31 : Prop) : Prop :=
  a.verified ∧ (section28Property ∧ after1971 ∧ computedWithSection31)

/-- Section 31. Calculate notional class undepreciated capital cost with prescribed modifications. -/
def notionalPartnershipClass (a : Applicability) (section28Property includedInNotionalClass ordinaryUccModifiedAsRequired : Prop) : Prop :=
  a.verified ∧ (section28Property ∧ includedInNotionalClass ∧ ordinaryUccModifiedAsRequired)

/-- Section 32. Non-prescribed class deduction up to verified undeducted amount. -/
def nonPrescribedPartnerDeduction (a : Applicability) (year priorDeducted computedDifference claimed : Nat)  (section28Route : Prop) : Prop :=
  a.verified ∧ (section28Route ∧ 1972 ≤ year ∧ claimed ≤ computedDifference - priorDeducted)

/-- Section 33. Undepreciated balance equals actual cost less pre-1972 capital cost allowances. -/
def historicPartnerUcc (a : Applicability) (actualCost priorAllowance undepreciated : Nat) : Prop :=
  a.verified ∧ (priorAllowance ≤ actualCost ∧ undepreciated = actualCost - priorAllowance)

/-- Section 34. Extended partner definition for sections 31–33 includes every year-end 1971 member. -/
def historicPartnerExtendedDefinition (a : Applicability) (memberAtEndOf1971 : Prop) : Prop :=
  a.verified ∧ (memberAtEndOf1971)

/-- Section 35. Treat section 32 deduction as Title VI amount for section 28 purposes. -/
def nonPrescribedDeductionClassification (a : Applicability) (deductionUnder32 : Prop) : Prop :=
  a.verified ∧ (deductionUnder32)

/-- Section 36. Deduct verified section 37 amount from government-right disposition or expiry proceeds. -/
def deemGovernmentRightProceeds (a : Applicability) (actualAmount section37Amount deemedAmount : Nat)  (transactionAfter1971 continuousCoveredBusiness considerationForDispositionOrExpiry : Prop) : Prop :=
  a.verified ∧ (transactionAfter1971 ∧ continuousCoveredBusiness ∧ considerationForDispositionOrExpiry ∧ deemedAmount = actualAmount - section37Amount)

/-- Section 37. Basis is greater of qualifying historic expenditure and eligible fair market value. -/
def governmentRightBasis (a : Applicability) (qualifyingHistoricalExpenditure qualifiedValuationDateFmv basis : Nat) : Prop :=
  a.verified ∧ (basis = max qualifyingHistoricalExpenditure qualifiedValuationDateFmv)

/-- Section 38. Qualifying governmental permit essential to business, acquired before 1972 or qualifying uninterrupted continuation. -/
def qualifyingGovernmentRight (a : Applicability) (issuedByAuthorizedCanadianPublicAuthority essentialToBusiness acquiredBefore1972 renewsPriorRightsWithoutInterruption : Prop) : Prop :=
  a.verified ∧ (issuedByAuthorizedCanadianPublicAuthority ∧ essentialToBusiness ∧ (acquiredBefore1972 ∨ renewsPriorRightsWithoutInterruption))

/-- Section 39. Original right supports uninterrupted succession of substantially similar rights. -/
def originalGovernmentRight (a : Applicability) (coveredSection38 acquiredBefore1972 otherPurpose laterGovernmentRightContinuesRights : Prop) : Prop :=
  a.verified ∧ (coveredSection38 ∧ acquiredBefore1972 ∧ otherPurpose ∧ laterGovernmentRightContinuesRights)

/-- Section 40. Historic valuation applies to original right or qualifying replacement chain held at end of 1971. -/
def valuationDayOriginalOrReplacementRight (a : Applicability) (heldDecember31_1971 original uninterruptedReplacementChain : Prop) : Prop :=
  a.verified ∧ (heldDecember31_1971 ∧ (original ∨ uninterruptedReplacementChain))

/-- Section 41. Related payer cannot count excess of actual over deemed amount as expense, outlay or cost. -/
def disallowNonArmLengthGovernmentRightExcess (a : Applicability) (actualAmount deemedAmount disallowedAmount : Nat)  (payerNotAtArmLength : Prop) : Prop :=
  a.verified ∧ (payerNotAtArmLength ∧ deemedAmount ≤ actualAmount ∧ disallowedAmount = actualAmount - deemedAmount)

/-- Section 41.1. Special route for related acquisition or arranged expiry later yielding consideration. -/
def relatedSuccessorGovernmentRight (a : Applicability) (acquiredAfter1971 acquiredFromRelatedPerson qualifyingRelatedExpiryArrangement laterCoveredConsideration : Prop) : Prop :=
  a.verified ∧ (acquiredAfter1971 ∧ (acquiredFromRelatedPerson ∨ qualifyingRelatedExpiryArrangement) ∧ laterCoveredConsideration)

/-- Section 41.2. Treat qualifying amalgamation as non-arm’s-length transaction in this chapter. -/
def amalgamationDeemedNonArmLength (a : Applicability) (amalgamationUnder544 : Prop) : Prop :=
  a.verified ∧ (amalgamationUnder544)

/-- Section 41.3. Receivable includes present or potential entitlement. -/
def receivableDefined (a : Applicability) (entitledToReceive mayBecomeEntitledToReceive : Prop) : Prop :=
  a.verified ∧ (entitledToReceive ∨ mayBecomeEntitledToReceive)

/-- Section 43. Canadian sole proprietor’s qualifying receivables less doubtful debt reserve. -/
def soleProprietorInvestmentInterest (a : Applicability) (qualifyingReceivables doubtfulDebtReserve investmentInterest : Nat)  (eligibleCanadianFiscalPeriod nonCorporation : Prop) : Prop :=
  a.verified ∧ (eligibleCanadianFiscalPeriod ∧ nonCorporation ∧ investmentInterest = qualifyingReceivables - doubtfulDebtReserve)

/-- Section 44. Corporate investment interest is lesser of section 43 aggregate or 1971 receivables written down by 10% per year. -/
def corporationInvestmentInterest (a : Applicability) (ordinaryAggregate accountsReceivable1971 yearsEndingAfter1971 result : Nat) : Prop :=
  a.verified ∧ (result = min ordinaryAggregate (accountsReceivable1971 * (10 - yearsEndingAfter1971) / 10))

/-- Section 45. One qualifying component of 1971 business accounts receivable. -/
def historicAccountsReceivableComponent (a : Applicability) (entitledUnderTaxation215 inScopeOfBusiness : Prop) : Prop :=
  a.verified ∧ (entitledUnderTaxation215 ∧ inScopeOfBusiness)

/-- Section 46. Professional deduction equals lesser of investment interest and previous-year deduction. -/
def professionalInvestmentInterestDeduction (a : Applicability) (investmentInterest priorYearDeduction currentDeduction : Nat)  (professionalBusiness taxYearEndsAfter1971 : Prop) : Prop :=
  a.verified ∧ (professionalBusiness ∧ taxYearEndsAfter1971 ∧ currentDeduction = min investmentInterest priorYearDeduction)

/-- Section 47. Death year or loss of Canadian residency bars section 46(a) deduction. -/
def professionalDeductionDisqualification (a : Applicability) (deathYear ceasedCanadianResidence : Prop) : Prop :=
  a.verified ∧ (deathYear ∨ ceasedCanadianResidence)

/-- Section 48. Special investment-interest treatment for deemed partners or residual interests. -/
def partnershipInvestmentInterestScope (a : Applicability) (deemedStillPartnerUnder618 residualInterestUnderApplicableProvision : Prop) : Prop :=
  a.verified ∧ (deemedStillPartnerUnder618 ∨ residualInterestUnderApplicableProvision)

/-- Section 49. December 22, 1971 for prescribed publicly traded shares or securities; December 31 for other property. -/
def valuationDay (a : Applicability) (day : Nat)  (prescribedPubliclyTradedSecurityOrShare : Prop) : Prop :=
  a.verified ∧ ((prescribedPubliclyTradedSecurityOrShare ∧ day = 19711222) ∨ (¬ prescribedPubliclyTradedSecurityOrShare ∧ day = 19711231))

/-- Section 50. Prescribed security valued at greater of prescribed and ordinary valuation-day value. -/
def publicSecurityDeemedFairMarketValue (a : Applicability) (prescribedAmount otherwiseFairMarketValue deemedFairMarketValue : Nat)  (prescribedPublicSecurity : Prop) : Prop :=
  a.verified ∧ (prescribedPublicSecurity ∧ deemedFairMarketValue = max prescribedAmount otherwiseFairMarketValue)

/-- Section 51. Exclude chapter for cost determination where pre-1993 section 247 applies. -/
def former247CostException (a : Applicability) (formerSection247Applies : Prop) : Prop :=
  a.verified ∧ (formerSection247Applies)

/-- Section 51.1. Exclude chapter on disposal of property earlier deemed reacquired under section 832.1. -/
def previousReacquisitionDispositionException (a : Applicability) (actualOrDeemedDisposition previouslyReacquiredUnder832_1 : Prop) : Prop :=
  a.verified ∧ (actualOrDeemedDisposition ∧ previouslyReacquiredUnder832_1)

/-- Section 51.2. Sections 59–88.2 excluded for specified nonresident property changing historical classification. -/
def nonResidentHistoricPropertyException (a : Applicability) (nonResident lastAcquiredBeforeApril27_1995 taxableQuebecPropertyUnderApril1995 taxableQuebecPropertyUnderJanuary1996 : Prop) : Prop :=
  a.verified ∧ (nonResident ∧ lastAcquiredBeforeApril27_1995 ∧ ¬ taxableQuebecPropertyUnderApril1995 ∧ taxableQuebecPropertyUnderJanuary1996)

/-- Section 52. Illustrative statutory obligation classes. -/
def obligationDefinition (a : Applicability) (debenture billOrNote hypothecOrMortgage agreementOfSale similarObligation : Prop) : Prop :=
  a.verified ∧ (debenture ∨ billOrNote ∨ hypothecOrMortgage ∨ agreementOfSale ∨ similarObligation)

/-- Section 53. Two fixed-cost ranges for January 1, 1972 amortized cost. -/
def historicObligationAmortizedCost (a : Applicability) (actualCost principal result : Nat)  (issuedBeforeNovember8_1969 : Prop) : Prop :=
  a.verified ∧ ((issuedBeforeNovember8_1969 ∧ 95 * principal ≤ 100 * actualCost ∧ actualCost < principal ∧ result = principal) ∨ (principal ≤ actualCost ∧ 100 * actualCost < 105 * principal ∧ result = actualCost))

/-- Section 54. Actual cost generally reduced by amount deductible before 1972. -/
def actualCostNetOfEarlierDeduction (a : Applicability) (ordinaryCost deductiblePre1972 actualCost : Nat) : Prop :=
  a.verified ∧ (deductiblePre1972 ≤ ordinaryCost ∧ actualCost = ordinaryCost - deductiblePre1972)

/-- Section 55. Allocate old share cost by immediate relative fair market value after 1971 amalgamation. -/
def apportionHistoricAmalgamationShareCost (a : Applicability) (convertedCost classValue allReceivedValue allocatedCost : Nat)  (qualifying1971Amalgamation continuousOwnership : Prop) : Prop :=
  a.verified ∧ (qualifying1971Amalgamation ∧ continuousOwnership ∧ 0 < allReceivedValue ∧ classValue ≤ allReceivedValue ∧ allocatedCost * allReceivedValue = convertedCost * classValue)

end QuebecLaw.TaxationApplication.Provisions001To067
