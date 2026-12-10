import Std.Internal.Rat

namespace QuebecLaw.TaxationAct.Provisions181To280

open Std.Internal (Rat)

/-- Verify the applicable edition and the provision’s application to the facts. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 21.4.25.1. Captures pre-transition debt replacement context for computing gain. -/
def transitionDebtReplacementGate (c : Context) (preTransitionDebt statutoryReplacementEvent : Prop) : Prop :=
  c.sectionApplies "21.4.25.1" ∧
    (preTransitionDebt ∧ statutoryReplacementEvent)

/-- Section 21.4.26. Captures conversion of named estimated payments using the relevant spot rate on the payment due day. -/
def estimatedPaymentConversion (c : Context) (functionalCurrencyYear qualifyingEstimatedPayment : Prop) (electedCurrencyAmount verifiedDueDaySpotRate canadianAmount : Rat) : Prop :=
  c.sectionApplies "21.4.26" ∧
    (functionalCurrencyYear ∧ qualifyingEstimatedPayment ∧ canadianAmount = electedCurrencyAmount * verifiedDueDaySpotRate)

/-- Section 21.4.27. Captures special reading of named sections in a reversionary year. -/
def reversionaryInterpretation (c : Context) (reversionaryYear applyingSection21422Or21423 : Prop) : Prop :=
  c.sectionApplies "21.4.27" ∧
    (reversionaryYear ∧ applyingSection21422Or21423)

/-- Section 21.4.28. Captures deemed debt issue time for foreign-currency pre-reversion debt. -/
def foreignPreReversionDebtTiming (c : Context) (preReversionDebt denominatedInCanadianCurrency deemedImmediatelyBeforeReversion : Prop) : Prop :=
  c.sectionApplies "21.4.28" ∧
    (preReversionDebt ∧ ¬ denominatedInCanadianCurrency ∧ deemedImmediatelyBeforeReversion)

/-- Section 21.4.29. Captures reversion-year principal payment trigger. -/
def reversionDebtPrincipalPayment (c : Context) (reversionaryYear principalPaymentOnPreReversionDebt : Prop) : Prop :=
  c.sectionApplies "21.4.29" ∧
    (reversionaryYear ∧ principalPaymentOnPreReversionDebt)

/-- Section 21.4.29.1. Captures pre-reversion debt replacement context. -/
def reversionDebtReplacementGate (c : Context) (preReversionDebt statutoryReplacementEvent : Prop) : Prop :=
  c.sectionApplies "21.4.29.1" ∧
    (preReversionDebt ∧ statutoryReplacementEvent)

/-- Section 21.4.30. Captures deduction or deemed-payment computation context. -/
def currencySensitiveCreditsGate (c : Context) (verifiedDeductionOrDeemedPayment : Prop) : Prop :=
  c.sectionApplies "21.4.30" ∧
    (verifiedDeductionOrDeemedPayment)

/-- Section 21.4.31. Captures winding-up and differing currency context. -/
def windingUpCurrencyGate (c : Context) (section556WindingUp taxReportingCurrenciesWouldDiffer : Prop) : Prop :=
  c.sectionApplies "21.4.31" ∧
    (section556WindingUp ∧ taxReportingCurrenciesWouldDiffer)

/-- Section 21.4.32. Captures predecessor currency difference for qualifying amalgamation. -/
def amalgamationCurrencyGate (c : Context) (section544Amalgamation predecessorLastYearDifferentCurrency : Prop) : Prop :=
  c.sectionApplies "21.4.32" ∧
    (section544Amalgamation ∧ predecessorLastYearDifferentCurrency)

/-- Section 21.4.33. Captures federal Canadian tax results as a dependency. -/
def federalCurrencyStatusDependency (c : Context) (federalTaxResultsAndCurrencyVerified : Prop) : Prop :=
  c.sectionApplies "21.4.33" ∧
    (federalTaxResultsAndCurrencyVerified)

/-- Section 21.4.34. Captures multiple-predecessor condition for subsection 21.4.33. -/
def multiplePredecessorsGate (c : Context) (qualifyingPredecessorCount : Nat) : Prop :=
  c.sectionApplies "21.4.34" ∧
    (2 ≤ qualifyingPredecessorCount)

/-- Section 21.4.35. Captures related transaction, currency mismatch and qualifying effect for section 21.4.36. -/
def relatedCurrencyTransactionAdjustmentGate (c : Context) (transactionWithRelatedPerson differingReportingCurrenciesDuringAccrual qualifyingFluctuationEffect : Prop) : Prop :=
  c.sectionApplies "21.4.35" ∧
    (transactionWithRelatedPerson ∧ differingReportingCurrenciesDuringAccrual ∧ qualifyingFluctuationEffect)

/-- Section 21.4.36. Captures deeming qualifying fluctuation absent in specified computation. -/
def ignoreQualifyingCurrencyFluctuation (c : Context) (referredToIn21435c includedInComputation : Prop) : Prop :=
  c.sectionApplies "21.4.36" ∧
    (referredToIn21435c ∧ ¬ includedInComputation)

/-- Section 21.4.37. Captures transfer deemed by or to each member for specified currency provisions. -/
def partnershipTransferAttribution (c : Context) (propertyTransferredDirectlyOrIndirectlyByOrToPartnership isMember : Prop) : Prop :=
  c.sectionApplies "21.4.37" ∧
    (propertyTransferredDirectlyOrIndirectlyByOrToPartnership ∧ isMember)

/-- Section 21.4.38. Captures the chapter’s cryptoasset definition. -/
def cryptoassetDefinition (c : Context) (property digitalRepresentationOfValue existsOnlyAtDistributedLedgerAddress : Prop) : Prop :=
  c.sectionApplies "21.4.38" ∧
    (property ∧ digitalRepresentationOfValue ∧ existsOnlyAtDistributedLedgerAddress)

/-- Section 21.4.39. Captures prescribed form accompanying applicable return. -/
def cryptoassetPrescribedForm (c : Context) (requiredTaxpayerOrPartnershipReturn ownsReceivesDisposesOrUsesCryptoasset enclosePrescribedFormAndInformation : Prop) : Prop :=
  c.sectionApplies "21.4.39" ∧
    (requiredTaxpayerOrPartnershipReturn ∧ ownsReceivesDisposesOrUsesCryptoasset ∧ enclosePrescribedFormAndInformation)

/-- Section 21.5. Captures share classification by a qualifying branch. -/
def termPreferredBranchGate (c : Context) (corporationCapitalStockShare verifiedOneTermPreferredCondition : Prop) : Prop :=
  c.sectionApplies "21.5" ∧
    (corporationCapitalStockShare ∧ verifiedOneTermPreferredCondition)

/-- Section 21.5.1. Captures one owner route under section 21.5(b). -/
def shareOwnerCohort (c : Context) (ownerWithinListedParagraphAInstitutionalClass : Prop) : Prop :=
  c.sectionApplies "21.5.1" ∧
    (ownerWithinListedParagraphAInstitutionalClass)

/-- Section 21.5.2. Captures historic issue-date branch for conversion provisions. -/
def historicalIssueDateBand1978To1979 (c : Context) (issueDate : Nat) : Prop :=
  c.sectionApplies "21.5.2" ∧
    (19781116 < issueDate ∧ issueDate < 19791024)

/-- Section 21.5.3. Captures first historical issue-date branch. -/
def historicalIssueDateBand1979To1981 (c : Context) (issueDate : Nat) : Prop :=
  c.sectionApplies "21.5.3" ∧
    (19791023 < issueDate ∧ issueDate < 19811113)

/-- Section 21.5.4. Captures historic date window. -/
def historicIssueDateBand1981To1983 (c : Context) (issueDate : Nat) : Prop :=
  c.sectionApplies "21.5.4" ∧
    (19811112 < issueDate ∧ issueDate < 19830101)

/-- Section 21.5.5. Captures restriction to permitted conversion consideration. -/
def conversionConsiderationRestriction (c : Context) (conversionOrExchangeOfSection215cShare verifiedPermittedConsideration : Prop) : Prop :=
  c.sectionApplies "21.5.5" ∧
    (conversionOrExchangeOfSection215cShare ∧ verifiedPermittedConsideration)

/-- Section 21.6. Captures historical window in paragraph a. -/
def historicIssueWithWrittenAgreementGate (c : Context) (issuedPursuantToQualifyingAgreement : Prop) (issueDate : Nat) : Prop :=
  c.sectionApplies "21.6" ∧
    (issuedPursuantToQualifyingAgreement ∧ 19781116 < issueDate ∧ issueDate < 19800101)

/-- Section 21.6.1. Captures 10-year duration of temporary term-preferred exclusion. -/
def temporaryTenYearExclusion (c : Context) (qualifyingIssue verifiedWithinTenYearsAfterIssue : Prop) : Prop :=
  c.sectionApplies "21.6.1" ∧
    (qualifyingIssue ∧ verifiedWithinTenYearsAfterIssue)

/-- Section 21.7. Captures post-cutoff amendment trigger. -/
def amendmentAfter1978Cutoff (c : Context) (section216ParagraphAWrittenAgreement : Prop) (amendmentDate : Nat) : Prop :=
  c.sectionApplies "21.7" ∧
    (section216ParagraphAWrittenAgreement ∧ 19781116 < amendmentDate)

/-- Section 21.7.1. Captures later amendment boundary and pre-existing arrangement exception. -/
def shareTerms1987AmendmentGate (c : Context) (writtenArrangementBefore19871216 : Prop) (amendmentDate : Nat) : Prop :=
  c.sectionApplies "21.7.1" ∧
    (¬ writtenArrangementBefore19871216 ∧ 19871215 < amendmentDate)

/-- Section 21.8. Captures extension or related terms-change events. -/
def redemptionTermsChangeGate (c : Context) (redemptionDateExtended statutoryRedemptionRelatedTermsChanged : Prop) : Prop :=
  c.sectionApplies "21.8" ∧
    (redemptionDateExtended ∨ statutoryRedemptionRelatedTermsChanged)

/-- Section 21.9. Captures temporal condition for pre-November 17, 1978 share. -/
def pre1978IssueApplicationGate (c : Context) (issueDate changeDate : Nat) : Prop :=
  c.sectionApplies "21.9" ∧
    (issueDate < 19781117 ∧ 19781116 < changeDate)

/-- Section 21.9.1. Captures extension of section 21.8 subject to section 21.9.2. -/
def adaptedRedemptionRuleGate (c : Context) (verifiedListedChange section2192Exception : Prop) : Prop :=
  c.sectionApplies "21.9.1" ∧
    (verifiedListedChange ∧ ¬ section2192Exception)

/-- Section 21.9.2. Captures exception tied to pre-existing right under section 21.9.1(b). -/
def existingRightExceptionGate (c : Context) (section2191b verifiedPreexistingExerciseRight : Prop) : Prop :=
  c.sectionApplies "21.9.2" ∧
    (section2191b ∧ verifiedPreexistingExerciseRight)

/-- Section 21.9.3. Captures issuing or modifying share as triggering event class. -/
def shareIssuanceOrModificationGate (c : Context) (shareIssued termsOrConditionsModified : Prop) : Prop :=
  c.sectionApplies "21.9.3" ∧
    (shareIssued ∨ termsOrConditionsModified)

/-- Section 21.9.4. Captures date gate for modified or established terms. -/
def termsAfterJune1982 (c : Context) (termsModifiedOrEstablished : Prop) (changeDate : Nat) : Prop :=
  c.sectionApplies "21.9.4" ∧
    (termsModifiedOrEstablished ∧ 19820628 < changeDate)

/-- Section 21.9.4.1. Captures ordinary scope apart from statutory exclusions. -/
def dividendRuleShareClassGate (c : Context) (prescribedShare prescribedExcludedShare reasonableViewOfDividends : Prop) : Prop :=
  c.sectionApplies "21.9.4.1" ∧
    (¬ prescribedShare ∧ ¬ prescribedExcludedShare ∧ reasonableViewOfDividends)

/-- Section 21.10. Captures institution and foreign dividend predicates. -/
def foreignDividendFinancialInstitutionGate (c : Context) (specifiedFinancialInstitution residentInCanada receivedDividendFromNonresidentCorporation : Prop) : Prop :=
  c.sectionApplies "21.10" ∧
    (specifiedFinancialInstitution ∧ residentInCanada ∧ receivedDividendFromNonresidentCorporation)

/-- Section 21.10.1. Captures extension to qualifying recipient corporation. -/
def foreignDividendCorporationExtensionGate (c : Context) (corporationReceivedNonresidentDividend meetsExtendedSection2110Criteria : Prop) : Prop :=
  c.sectionApplies "21.10.1" ∧
    (corporationReceivedNonresidentDividend ∧ meetsExtendedSection2110Criteria)

/-- Section 21.10.2. Captures scope of exclusions from section 21.10. -/
def foreignDividendExceptionGate (c : Context) (section2110Dividend verifiedListedException : Prop) : Prop :=
  c.sectionApplies "21.10.2" ∧
    (section2110Dividend ∧ verifiedListedException)

/-- Section 21.11. Captures interest-like payment trigger after 1978. -/
def discountedInterestDividendsGate (c : Context) (interestOrAmountInLieuInRespectOfVerifiedDividend : Prop) (paymentOrPayabilityYear : Nat) : Prop :=
  c.sectionApplies "21.11" ∧
    (interestOrAmountInLieuInRespectOfVerifiedDividend ∧ 1978 < paymentOrPayabilityYear)

/-- Section 21.11.11. Captures exclusion of grandfathered share and qualification dependency. -/
def shortTermPreferredShareGate (c : Context) (capitalStockShare grandfatheredShare verifiedClassificationCriteria : Prop) : Prop :=
  c.sectionApplies "21.11.11" ∧
    (capitalStockShare ∧ ¬ grandfatheredShare ∧ verifiedClassificationCriteria)

/-- Section 21.11.12. Captures paragraph a date and pre-existing arrangement exclusion. -/
def laterArrangementTiming (c : Context) (pursuantToPre19871216Arrangement : Prop) (eventDate : Nat) : Prop :=
  c.sectionApplies "21.11.12" ∧
    (19871215 < eventDate ∧ ¬ pursuantToPre19871216Arrangement)

/-- Section 21.11.13. Captures contexts for interpretation of share agreement. -/
def relevantShareAgreementGate (c : Context) (agreementInRespectOfCapitalStockShare applyingSection211111aOr211112c : Prop) : Prop :=
  c.sectionApplies "21.11.13" ∧
    (agreementInRespectOfCapitalStockShare ∧ applyingSection211111aOr211112c)

/-- Section 21.11.14. Captures taxable preferred share paragraph a branch. -/
def laterShortTermPreferredTaxableBranch (c : Context) (shortTermPreferredAtReferenceTime : Prop) (issuedOn : Nat) : Prop :=
  c.sectionApplies "21.11.14" ∧
    (shortTermPreferredAtReferenceTime ∧ 19871215 < issuedOn)

/-- Section 21.11.15. Captures exclusion applicable at reference time. -/
def taxablePreferredShareExclusionGate (c : Context) (underSection211114 otherwiseQualifies verifiedExcludedShareAtTime : Prop) : Prop :=
  c.sectionApplies "21.11.15" ∧
    (underSection211114 ∧ otherwiseQualifies ∧ verifiedExcludedShareAtTime)

/-- Section 21.11.16. Captures special dividend-entitlement classification gate. -/
def dividendEntitlementDeemingGate (c : Context) (verifiedSpecialDividendEntitlementCondition : Prop) : Prop :=
  c.sectionApplies "21.11.16" ∧
    (verifiedSpecialDividendEntitlementCondition)

/-- Section 21.11.20. Captures one grandfathering route after specified timestamp. -/
def grandfatheredShareTimingBranch (c : Context) (afterJune18_1987_8pmEDT pursuantToVerifiedGrandfatheringArrangement : Prop) : Prop :=
  c.sectionApplies "21.11.20" ∧
    (afterJune18_1987_8pmEDT ∧ pursuantToVerifiedGrandfatheringArrangement)

/-- Section 21.11.21. Captures scope of deemed issuance for grandfathering. -/
def deemedShareIssueCrossReferences (c : Context) (issueDeemedUnderNamedChapterOr74031 : Prop) : Prop :=
  c.sectionApplies "21.11.21" ∧
    (issueDeemedUnderNamedChapterOr74031)

/-- Section 21.12. Captures core income debt instrument category. -/
def incomeBondOrDebentureGate (c : Context) (bondOrDebenture interestOrDividendsPayable verifiedStatutoryTerms : Prop) : Prop :=
  c.sectionApplies "21.12" ∧
    (bondOrDebenture ∧ interestOrDividendsPayable ∧ verifiedStatutoryTerms)

/-- Section 21.13. Captures amendment of written agreement route. -/
def incomeDebtAgreementAmendmentGate (c : Context) (writtenAgreementUnder2112ParagraphB termsAmended : Prop) : Prop :=
  c.sectionApplies "21.13" ∧
    (writtenAgreementUnder2112ParagraphB ∧ termsAmended)

/-- Section 21.14. Captures post-cutoff extension or terms change condition. -/
def incomeDebtPostCutoffChange (c : Context) (maturityExtendedOrRepaymentTermsChanged : Prop) (changeDate : Nat) : Prop :=
  c.sectionApplies "21.14" ∧
    (maturityExtendedOrRepaymentTermsChanged ∧ 19781116 < changeDate)

/-- Section 21.15. Captures written-agreement debt event for extension. -/
def extendIncomeDebtChangeRule (c : Context) (bondOrDebentureIssuedUnderQualifyingWrittenAgreement termsChanged : Prop) : Prop :=
  c.sectionApplies "21.15" ∧
    (bondOrDebentureIssuedUnderQualifyingWrittenAgreement ∧ termsChanged)

/-- Section 21.16. Captures post-1978 interest-like amount trigger. -/
def incomeDebtInterestAfter1978 (c : Context) (interestOrAmountInLieuOnIncomeBondOrDebenture : Prop) (paymentOrPayabilityDate : Nat) : Prop :=
  c.sectionApplies "21.16" ∧
    (interestOrAmountInLieuOnIncomeBondOrDebenture ∧ 19781231 < paymentOrPayabilityDate)

/-- Section 21.17. Captures at least 10% of issued class shares in corporation or related corporation. -/
def specifiedShareholderThreshold (c : Context) (qualifyingShareClass heldAtSomeTimeInTaxYear : Prop) (ownedShares issuedShares : Nat) : Prop :=
  c.sectionApplies "21.17" ∧
    (qualifyingShareClass ∧ heldAtSomeTimeInTaxYear ∧ 0 < issuedShares ∧ issuedShares ≤ 10 * ownedShares)

/-- Section 21.18. Captures specially attributed ownership for specified shareholder test. -/
def specifiedShareholderAttributionGate (c : Context) (verifiedShareholderAttributionRule : Prop) : Prop :=
  c.sectionApplies "21.18" ∧
    (verifiedShareholderAttributionRule)

/-- Section 21.19. Captures foundational conditions and statutory exclusion gate. -/
def canadianControlledPrivateCorporationGate (c : Context) (canadianCorporation privateCorporation verifiedStatutoryExclusion : Prop) : Prop :=
  c.sectionApplies "21.19" ∧
    (canadianCorporation ∧ privateCorporation ∧ ¬ verifiedStatutoryExclusion)

/-- Section 21.20. Captures direct corporate control branch of association. -/
def associatedThroughControlBranch (c : Context) (oneCorporationControlsOtherUnderStatute atSomeTimeInYear : Prop) : Prop :=
  c.sectionApplies "21.20" ∧
    (oneCorporationControlsOtherUnderStatute ∧ atSomeTimeInYear)

/-- Section 21.20.1. Captures first three specified-class requirements. -/
def specifiedShareClassBasicFeatures (c : Context) (convertibleOrExchangeable voting fixedAmountOrPercentage : Prop) : Prop :=
  c.sectionApplies "21.20.1" ∧
    (¬ convertibleOrExchangeable ∧ ¬ voting ∧ fixedAmountOrPercentage)

/-- Section 21.20.2. Captures group definition by at least two shareholder persons. -/
def shareholderGroupThreshold (c : Context) (allMembersOwnShares : Prop) (personCount : Nat) : Prop :=
  c.sectionApplies "21.20.2" ∧
    (allMembersOwnShares ∧ 2 ≤ personCount)

/-- Section 21.20.3. Captures minor holdings attribution and independent management exception. -/
def minorSharesAttributedToParent (c : Context) (ownsShares relevantParentControlsOtherCorporation qualifyingIndependentManagementException : Prop) (childAge : Nat) : Prop :=
  c.sectionApplies "21.20.3" ∧
    (ownsShares ∧ childAge < 18 ∧ relevantParentControlsOtherCorporation ∧ ¬ qualifyingIndependentManagementException)

/-- Section 21.20.4. Captures scope for additional association deeming. -/
def otherwiseUnassociatedCorporationsGate (c : Context) (notOtherwiseAssociated verifiedInterposedShareholderOrGroup : Prop) : Prop :=
  c.sectionApplies "21.20.4" ∧
    (notOtherwiseAssociated ∧ verifiedInterposedShareholderOrGroup)

/-- Section 21.20.5. Captures threshold for deemed relatedness in multiple corporations. -/
def multiCorporationShareholderDeemingGate (c : Context) (personOwnsSharesInCorporations : Prop) (corporationCount : Nat) : Prop :=
  c.sectionApplies "21.20.5" ∧
    (personOwnsSharesInCorporations ∧ 2 ≤ corporationCount)

/-- Section 21.20.6. Captures historical share condition for special treatment. -/
def specifiedHistoricalShareExclusionGate (c : Context) (describedInSection2161 withinVerifiedRelevantPeriod : Prop) : Prop :=
  c.sectionApplies "21.20.6" ∧
    (describedInSection2161 ∧ withinVerifiedRelevantPeriod)

/-- Section 21.20.7. Captures common specified-entity control context. -/
def entityCommonControlAssociationGate (c : Context) (commonSpecifiedEntityControl verifiedSection207Condition : Prop) : Prop :=
  c.sectionApplies "21.20.7" ∧
    (commonSpecifiedEntityControl ∧ verifiedSection207Condition)

/-- Section 21.20.8. Captures exclusion for control-in-fact mechanism from special section scope. -/
def entityAssociationOrdinaryScope (c : Context) (associationWithSpecifiedEntity arisesBySection2125 : Prop) : Prop :=
  c.sectionApplies "21.20.8" ∧
    (associationWithSpecifiedEntity ∧ ¬ arisesBySection2125)

/-- Section 21.20.9. Captures four named types of specified entity. -/
def specifiedPublicEntityExamples (c : Context) (businessDevelopmentBankOfCanada caisseDeDepot investissementQuebec quebecUniversity : Prop) : Prop :=
  c.sectionApplies "21.20.9" ∧
    (businessDevelopmentBankOfCanada ∨ caisseDeDepot ∨ investissementQuebec ∨ quebecUniversity)

/-- Section 21.20.11. Captures targeted override context despite section 21.20.4. -/
def section96566IssuingCorporationGate (c : Context) (associationDeterminedFor96566 : Prop) : Prop :=
  c.sectionApplies "21.20.11" ∧
    (associationDeterminedFor96566)

/-- Section 21.21. Captures common third corporation association rule. -/
def associationViaCommonThirdCorporation (c : Context) (associatedWithSameThirdCorporation secondParagraph771213Exception : Prop) : Prop :=
  c.sectionApplies "21.21" ∧
    (associatedWithSameThirdCorporation ∧ ¬ secondParagraph771213Exception)

/-- Section 21.21.1. Captures purpose-test structure for separate corporate existence. -/
def separateExistenceTaxPurposeGate (c : Context) (reasonableToConsiderSpecifiedPurposeAmongMainReasons : Prop) : Prop :=
  c.sectionApplies "21.21.1" ∧
    (reasonableToConsiderSpecifiedPurposeAmongMainReasons)

/-- Section 21.22. Captures special non-association where death-origin trust or succession and statutory relationship test are established. -/
def commonEstateControlNonAssociation (c : Context) (sameTrusteeLiquidatorOrExecutorControlsBoth diesBeforeEachEstateOrTrustArises ministerSatisfiedNoSameOrNonArmLengthOrigin : Prop) : Prop :=
  c.sectionApplies "21.22" ∧
    (sameTrusteeLiquidatorOrExecutorControlsBoth ∧ diesBeforeEachEstateOrTrustArises ∧ ministerSatisfiedNoSameOrNonArmLengthOrigin)

/-- Section 21.23. Captures exception to association for sole trustee control without the settlor-control disqualifier. -/
def trusteeCorporationNonAssociation (c : Context) (associationSolelyBecauseOtherCorporationTrusteeControls settlorOrRelatedGroupWithSettlorControlsTrustee : Prop) : Prop :=
  c.sectionApplies "21.23" ∧
    (associationSolelyBecauseOtherCorporationTrusteeControls ∧ ¬ settlorOrRelatedGroupWithSettlorControlsTrustee)

/-- Section 21.24. Captures statutory control exception context. -/
def specificControlExceptionGate (c : Context) (wouldOtherwiseBeAssociatedByDirectOrIndirectControl verifiedExceptionConditions : Prop) : Prop :=
  c.sectionApplies "21.24" ∧
    (wouldOtherwiseBeAssociatedByDirectOrIndirectControl ∧ verifiedExceptionConditions)

/-- Section 21.25. Captures control in fact and statutory exception gate. -/
def controlInFactInfluenceGate (c : Context) (directOrIndirectInfluence wouldResultInControlIfExercised verifiedException : Prop) : Prop :=
  c.sectionApplies "21.25" ∧
    (directOrIndirectInfluence ∧ wouldResultInControlIfExercised ∧ ¬ verifiedException)

/-- Section 21.25.1. Captures holistic control inquiry and rejection of limitation to enforceable board right. -/
def allRelevantFactorsControlInFact (c : Context) (consideredAllRelevantFactors limitedToLegallyEnforceableBoardRight : Prop) : Prop :=
  c.sectionApplies "21.25.1" ∧
    (consideredAllRelevantFactors ∧ ¬ limitedToLegallyEnforceableBoardRight)

/-- Section 21.26. Captures subtraction structure for amortized cost. -/
def loanAmortizedCostDifference (c : Context) (verifiedAggregateAdditions verifiedRequiredDeductions rawAmortizedCost : Rat) : Prop :=
  c.sectionApplies "21.26" ∧
    (rawAmortizedCost = verifiedAggregateAdditions - verifiedRequiredDeductions)

/-- Section 21.27. Captures deduction computation as a dependency of amortized cost. -/
def amortizedCostDeductionDependency (c : Context) (deductionInSection2126 verifiedAdjustmentAmount : Prop) : Prop :=
  c.sectionApplies "21.27" ∧
    (deductionInSection2126 ∧ verifiedAdjustmentAmount)

/-- Section 21.28. Captures origin and nature of dealer compensation payment. -/
def dealerCompensationDefinitionGate (c : Context) (receivedAsCompensationForUnderlyingPayment fromRegisteredSecuritiesDealer : Prop) : Prop :=
  c.sectionApplies "21.28" ∧
    (receivedAsCompensationForUnderlyingPayment ∧ fromRegisteredSecuritiesDealer)

/-- Section 21.29. Captures ordinary rule’s statutory scope and exceptions. -/
def securitiesLendingTransferGate (c : Context) (lenderTransfersOrLendsSecurity qualifyingSecuritiesLendingArrangement section2130Or2131Override : Prop) : Prop :=
  c.sectionApplies "21.29" ∧
    (lenderTransfersOrLendsSecurity ∧ qualifyingSecuritiesLendingArrangement ∧ ¬ section2130Or2131Override)

/-- Section 21.30. Captures substitute property receipt branch. -/
def lenderPropertyReceiptGate (c : Context) (receivedPropertyInSatisfactionOrExchangeOfLenderRight verifiedQualifyingSecuritiesLendingArrangement : Prop) : Prop :=
  c.sectionApplies "21.30" ∧
    (receivedPropertyInSatisfactionOrExchangeOfLenderRight ∧ verifiedQualifyingSecuritiesLendingArrangement)

/-- Section 21.31. Captures counterfactual disposition gate. -/
def counterfactualProceedsGate (c : Context) (qualifyingTransferredOrLentSecurity reasonablyExpectedDispositionProceeds : Prop) : Prop :=
  c.sectionApplies "21.31" ∧
    (qualifyingTransferredOrLentSecurity ∧ reasonablyExpectedDispositionProceeds)

/-- Section 21.32. Captures amount and payment class for income treatment. -/
def compensationReceiptUnderArrangement (c : Context) (receivedDuringTaxationYear qualifyingSLACompensation qualifyingDealerCompensation : Prop) : Prop :=
  c.sectionApplies "21.32" ∧
    (receivedDuringTaxationYear ∧ (qualifyingSLACompensation ∨ qualifyingDealerCompensation))

/-- Section 21.33. Captures potential deduction context for payments made. -/
def compensationPaymentDeductionGate (c : Context) (paymentDuringTaxationYear qualifyingSLACompensation qualifyingDealerCompensation : Prop) : Prop :=
  c.sectionApplies "21.33" ∧
    (paymentDuringTaxationYear ∧ (qualifyingSLACompensation ∨ qualifyingDealerCompensation))

/-- Section 21.33.1. Captures statutory lesser-of calculation. -/
def businessPropertyIncomeDeductionLimit (c : Context) (verifiedAggregate verifiedDividendLimit deductionAmount : Rat) : Prop :=
  c.sectionApplies "21.33.1" ∧
    (deductionAmount = (if verifiedAggregate ≤ verifiedDividendLimit then verifiedAggregate else verifiedDividendLimit))

/-- Section 21.33.1.1. Captures dealer hedging transaction class. -/
def dealerSpecifiedHedgeGate (c : Context) (registeredSecuritiesDealer specifiedHedgingTransaction dividendRentalArrangementShare : Prop) : Prop :=
  c.sectionApplies "21.33.1.1" ∧
    (registeredSecuritiesDealer ∧ specifiedHedgingTransaction ∧ dividendRentalArrangementShare)

/-- Section 21.33.1.2. Captures dividend computation scope for the two deductions. -/
def nonDeductibleDividendComputationContext (c : Context) (computingParagraphBOfSection21331Or213311 corporationReceivedSpecifiedDividend : Prop) : Prop :=
  c.sectionApplies "21.33.1.2" ∧
    (computingParagraphBOfSection21331Or213311 ∧ corporationReceivedSpecifiedDividend)

/-- Section 21.33.2. Captures partnership dealer deeming condition. -/
def partnershipDeemedRegisteredDealer (c : Context) (partnership allMembersRegisteredSecuritiesDealers : Prop) : Prop :=
  c.sectionApplies "21.33.2" ∧
    (partnership ∧ allMembersRegisteredSecuritiesDealers)

/-- Section 21.34. Captures deemed acquisition liability and timing. -/
def changeOfUseDeemedAcquisitionLiability (c : Context) (qstOrGstLiabilityOnChangeOfUse deemedImmediatelyAfterChangeForAcquisition : Prop) : Prop :=
  c.sectionApplies "21.34" ∧
    (qstOrGstLiabilityOnChangeOfUse ∧ deemedImmediatelyAfterChangeForAcquisition)

/-- Section 21.35. Captures deemed government assistance outside enumerated exclusions. -/
def gstInputCreditOrRebateDeemedAssistance (c : Context) (gstInputTaxCreditOrRebateClaimed applyingSection582Or2135 : Prop) : Prop :=
  c.sectionApplies "21.35" ∧
    (gstInputTaxCreditOrRebateClaimed ∧ ¬ applyingSection582Or2135)

end QuebecLaw.TaxationAct.Provisions181To280
