namespace QuebecLaw.TaxationAct.Provisions2391To2540

/-- Verify the applicable pension plan, statutory edition, regulations and savings independently. -/
def inApplicableEdition (editionVerified rule : Prop) : Prop :=
  editionVerified ∧ rule

/-- I-3, s. 581. Reserve for undue hardship from foreign monetary restrictions. -/
def foreignIncomeHardshipReserveGate (ministerFindsUndueHardship foreignMonetaryOrExchangeRestrictions inclusionUnder580Or582 : Prop) : Prop :=
  ministerFindsUndueHardship ∧ foreignMonetaryOrExchangeRestrictions ∧ inclusionUnder580Or582

/-- I-3, s. 582. Prior-year reserve included in income. -/
def priorReserveIncluded (priorYearReserveDeducted : Nat) : Nat :=
  priorYearReserveDeducted

/-- I-3, s. 583. Deduction capped by factored tax and remaining inclusion. -/
def foreignAffiliateTaxDeductionCap (factorAdjustedEligibleTax remainingAttributionAmount : Nat) : Nat :=
  min factorAdjustedEligibleTax remainingAttributionAmount

/-- I-3, s. 584. Initial gate for deducting dividend relating to previously attributed affiliate income. -/
def previouslyAttributedDividendDeductionThreshold (canadianResident receivedDividend controlledForeignAffiliateAtSomeTime : Prop) : Prop :=
  canadianResident ∧ receivedDividend ∧ controlledForeignAffiliateAtSomeTime

/-- I-3, s. 584.1. Section 584 continuity following qualifying non-arm’s-length corporate acquisition. -/
def affiliateDividendTransferContinuityThreshold (taxableCanadianAcquirer canadianCorporateTransferor nonArmLength affiliateShareAcquired : Prop) : Prop :=
  taxableCanadianAcquirer ∧ canadianCorporateTransferor ∧ nonArmLength ∧ affiliateShareAcquired

/-- I-3, s. 584.2. Section 584 acquisition through partnership threshold. -/
def affiliateDividendPartnershipTransferThreshold (canadianResident acquiredFromPartnership affiliateImmediatelyAfterAcquisition : Prop) : Prop :=
  canadianResident ∧ acquiredFromPartnership ∧ affiliateImmediatelyAfterAcquisition

/-- I-3, s. 585. Deducts applicable dividend amount in share basis. -/
def foreignAffiliateDividendBasisReduction (preAdjustmentBasis deductibleDividendAmount : Int) : Int :=
  preAdjustmentBasis - deductibleDividendAmount

/-- I-3, s. 586. Extends section 585 with necessary modifications. -/
def affiliateHeldForeignSharesApply585 (foreignAffiliateOfCanadianResident qualifyingOtherAffiliateShare : Prop) : Prop :=
  foreignAffiliateOfCanadianResident ∧ qualifyingOtherAffiliateShare

/-- I-3, s. 587. Adds covered affiliate income inclusion to share basis. -/
def affiliateBasisPriorIncomeAddition (basis requiredPriorInclusion : Int) : Int :=
  basis + requiredPriorInclusion

/-- I-3, s. 587.1. Adds specified cross-referenced amount to foreign affiliate share basis. -/
def affiliateBasisImportedAddition (basis amountRequiredByCrossReference : Int) : Int :=
  basis + amountRequiredByCrossReference

/-- I-3, s. 587.2. Recognizes downstream holders for specified share-basis addition. -/
def downstreamAffiliateBasisAdditionGate (foreignAffiliateOfCanadianCorporation itsPartnership : Prop) : Prop :=
  foreignAffiliateOfCanadianCorporation ∨ itsPartnership

/-- I-3, s. 588. Deducts applicable income deduction from share basis. -/
def affiliateDividendDeductionBasisReduction (basis dividendDeduction : Int) : Int :=
  basis - dividendDeduction

/-- I-3, s. 588.1. Basis adjustment gate for partnership-interest disposer. -/
def partnershipInterestDisposerBasisAddition (canadianCorporationOrForeignAffiliate disposedAllOrPartOfPartnershipInterest : Prop) : Prop :=
  canadianCorporationOrForeignAffiliate ∧ disposedAllOrPartOfPartnershipInterest

/-- I-3, s. 588.2. Partnership share disposition rule with membership at fiscal period end. -/
def partnershipAffiliateShareDispositionTimingGate (partnershipDisposedShare eligibleCorporateOrAffiliateMemberAtPeriodEnd : Prop) : Prop :=
  partnershipDisposedShare ∧ eligibleCorporateOrAffiliateMemberAtPeriodEnd

/-- I-3, s. 589. Federal section 93(1) election gate. -/
def foreignAffiliateFederalElectionGate (canadianCorporation validFederal93_1Election : Prop) : Prop :=
  canadianCorporation ∧ validFederal93_1Election

/-- I-3, s. 589.1. Post-election coordination with section 261, outside specified purpose. -/
def affiliateElectionGainCoordinationGate (qualifyingShareElection section261Applies : Prop) : Prop :=
  qualifyingShareElection ∧ section261Applies

/-- I-3, s. 589.1.1. Specific affiliate share disposition treatment threshold. -/
def affiliateShareDispositionRuleThreshold (foreignAffiliateDisposedOfShare otherStatutoryConditions : Prop) : Prop :=
  foreignAffiliateDisposedOfShare ∧ otherStatutoryConditions

/-- I-3, s. 589.2. Threshold for altering taxable gain on partnership-held affiliate shares. -/
def partnershipAffiliateShareGainThreshold (partnershipDisposedRelevantAffiliateShare otherwiseCorporateTaxableGain : Prop) : Prop :=
  partnershipDisposedRelevantAffiliateShare ∧ otherwiseCorporateTaxableGain

/-- I-3, s. 589.3. Threshold for excluded-property affiliate share disposition rule. -/
def excludedPropertyAffiliateGainThreshold (partnershipDisposedExcludedAffiliateShares taxableGainResulted : Prop) : Prop :=
  partnershipDisposedExcludedAffiliateShares ∧ taxableGainResulted

/-- I-3, s. 590. Transferee and asset gate for affiliate share transfer rule. -/
def affiliateShareTransferThreshold (canadianTaxpayerOrForeignAffiliate acquiredCoveredForeignAffiliateShares : Prop) : Prop :=
  canadianTaxpayerOrForeignAffiliate ∧ acquiredCoveredForeignAffiliateShares

/-- I-3, s. 591. One formula for affiliate loss within statutory greater-of mechanism. -/
def affiliateStopLossFirstFormula (otherwiseLoss taxExemptDividendAmounts priorLossReductions : Int) : Int :=
  otherwiseLoss - (taxExemptDividendAmounts - priorLossReductions)

/-- I-3, s. 591.0.1. Specified gain threshold for section 591. -/
def stopLossSpecifiedGainGate (foreignCurrencyDebtSettlementOrExtinguishment debtReferredToIn591 : Prop) : Prop :=
  foreignCurrencyDebtSettlementOrExtinguishment ∧ debtReferredToIn591

/-- I-3, s. 591.1. Gate for specified allowable loss adjustment. -/
def affiliateAllowableLossThreshold (canadianCorporationOrForeignAffiliate allowableLossInCoveredTransaction : Prop) : Prop :=
  canadianCorporationOrForeignAffiliate ∧ allowableLossInCoveredTransaction

/-- I-3, s. 591.1.1. Specified gain threshold for section 591.1. -/
def allowableLossSpecifiedGainGate (foreignCurrencyDebtSettlementOrExtinguishment debtReferredToIn591_1 : Prop) : Prop :=
  foreignCurrencyDebtSettlementOrExtinguishment ∧ debtReferredToIn591_1

/-- I-3, s. 591.2. Vendor and loss categories for alternate affiliate loss rule. -/
def affiliateVendorAlternativeStopLossGate (canadianVendorOrItsForeignAffiliate qualifyingLossInAlternativeCategory : Prop) : Prop :=
  canadianVendorOrItsForeignAffiliate ∧ qualifyingLossInAlternativeCategory

/-- I-3, s. 591.2.1. Specified gain threshold for section 591.2. -/
def alternateStopLossSpecifiedGainGate (foreignCurrencyDebtSettlementOrExtinguishment debtReferredToIn591_2 : Prop) : Prop :=
  foreignCurrencyDebtSettlementOrExtinguishment ∧ debtReferredToIn591_2

/-- I-3, s. 591.3. Threshold for alternative allowable affiliate loss rule. -/
def alternateAllowableAffiliateLossGate (canadianCorporationOrAffiliate allowableLossInAlternateCategory : Prop) : Prop :=
  canadianCorporationOrAffiliate ∧ allowableLossInAlternateCategory

/-- I-3, s. 591.3.1. Specified gain threshold for section 591.3. -/
def alternateAllowableLossSpecifiedGainGate (foreignCurrencyDebtSettlementOrExtinguishment debtReferredToIn591_3 : Prop) : Prop :=
  foreignCurrencyDebtSettlementOrExtinguishment ∧ debtReferredToIn591_3

/-- I-3, s. 592. Treats covered deductible dividend portion received by Canadian corporation as exempt for stop-loss. -/
def taxExemptDividendPortion (deductibleCoveredPortion : Nat) : Nat :=
  deductibleCoveredPortion

/-- I-3, s. 592.1. Foreign affiliate classification modification for selected provisions. -/
def modifiedForeignAffiliateTestScope (nonresidentCorporation canadianCorporation listedProvision : Prop) : Prop :=
  nonresidentCorporation ∧ canadianCorporation ∧ listedProvision

/-- I-3, s. 592.2. Deeming threshold for partnership-held affiliate shares. -/
def partnershipAffiliateOwnershipThreshold (partnershipHoldsUnder600c relevantAffiliateShares : Prop) : Prop :=
  partnershipHoldsUnder600c ∧ relevantAffiliateShares

/-- I-3, s. 592.3. Nested member deemed member of lower-tier partnership. -/
def tieredPartnershipDeemedMember (memberOfIntermediary intermediaryMemberOfOther : Prop) : Prop :=
  memberOfIntermediary ∧ intermediaryMemberOfOther

/-- I-3, s. 592.4. Equity interest definition includes qualifying current/future or contingent right. -/
def nonShareCapitalEquityInterestGate (rightConferredByNonresidentCorporationWithoutShareCapital rightToReceiveCoveredAmount : Prop) : Prop :=
  rightConferredByNonresidentCorporationWithoutShareCapital ∧ rightToReceiveCoveredAmount

/-- I-3, s. 592.5. Groups otherwise identical equity interests by statutory rights. -/
def nonShareCapitalClassIdentification (sameRightsAndObligationsIgnoringProportionateDifferences : Prop) : Prop :=
  sameRightsAndObligationsIgnoringProportionateDifferences

/-- I-3, s. 592.6. Deemed issuance and receipt of new shares on qualifying transaction increasing class value. -/
def nonShareCapitalExchangeDeeming (coveredAffiliateProperty exchangedWithQualifyingNonresidentCorporation classValueIncreases federalElection : Prop) : Prop :=
  coveredAffiliateProperty ∧ exchangedWithQualifyingNonresidentCorporation ∧ classValueIncreases ∧ ¬ federalElection

/-- I-3, s. 592.7. Specified trust conditions include residence in Australia or India, units and limited liability. -/
def specifiedTrustDefinitionGate (otherwiseParagraphHTrust residentAustraliaOrIndia beneficiaryInterestsInUnits limitedBeneficiaryLiability : Prop) : Prop :=
  otherwiseParagraphHTrust ∧ residentAustraliaOrIndia ∧ beneficiaryInterestsInUnits ∧ limitedBeneficiaryLiability

/-- I-3, s. 592.8. Gateway to section 592.9 deeming for specified purposes. -/
def specifiedTrustForeignAffiliateTreatmentGate (canadianResident qualifyingNonresidentCorporateLink specifiedTrustRequirements : Prop) : Prop :=
  canadianResident ∧ qualifyingNonresidentCorporateLink ∧ specifiedTrustRequirements

/-- I-3, s. 592.9. Specified trust deemed nonresident corporation for stated purposes. -/
def specifiedTrustDeemedNonresidentCorporation (section592_8Applies : Prop) : Prop :=
  section592_8Applies

/-- I-3, s. 592.10. Limits trust deeming to prescribed Québec tax results. -/
def specifiedTrustQuebecTaxPurpose (determinesQuebecTaxResults respectingSpecifiedTrustInterest : Prop) : Prop :=
  determinesQuebecTaxResults ∧ respectingSpecifiedTrustInterest

/-- I-3, s. 593. Scope of arm’s-length transfer definition for nonresident trusts. -/
def armLengthTransferDefinitionThreshold (transferOrLoan otherArmLengthTransferConditions : Prop) : Prop :=
  transferOrLoan ∧ otherArmLengthTransferConditions

/-- I-3, s. 594. Deemed trust contribution/transfer threshold. -/
def deemedTrustTransferThreshold (personOrPartnershipTransfer statutoryTrustNexus : Prop) : Prop :=
  personOrPartnershipTransfer ∧ statutoryTrustNexus

/-- I-3, s. 595. Core deemed Canadian residence trigger for trust. -/
def trustCanadianResidenceGate (otherwiseNonresident residentContributor residentBeneficiary : Prop) : Prop :=
  otherwiseNonresident ∧ (residentContributor ∨ residentBeneficiary)

/-- I-3, s. 596. Section 595 deeming excluded for enumerated purposes. -/
def trustResidenceDeemingExclusions (listedPurposeOfSection596 : Prop) : Prop :=
  listedPurposeOfSection596

/-- I-3, s. 597. Trust deemed to cease Canadian residency at earliest qualifying time. -/
def trustResidenceExitTrigger (noResidentContributor noResidentBeneficiary : Prop) : Prop :=
  noResidentContributor ∧ noResidentBeneficiary

/-- I-3, s. 597.0.1. Earliest exempt-trust status triggers deemed residency cessation. -/
def exemptForeignTrustExitTrigger (becomesExemptForeignTrust : Prop) : Prop :=
  becomesExemptForeignTrust

/-- I-3, s. 597.0.2. Applies taxation year rules after qualifying deemed departure. -/
def trustExitYearTreatmentThreshold (deemedExitUnder597Or597_0_1 : Prop) : Prop :=
  deemedExitUnder597Or597_0_1

/-- I-3, s. 597.0.3. Threshold for statutory treatment of exempt trust status loss in following year. -/
def exemptTrustLaterStatusChangeThreshold (exemptAtSpecifiedPriorTime ceasedExemptInImmediatelyNextYear : Prop) : Prop :=
  exemptAtSpecifiedPriorTime ∧ ceasedExemptInImmediatelyNextYear

/-- I-3, s. 597.0.4. Contribution threshold for recovery limit equal to greater of $10,000 and 10%. -/
def limitedContributorThreshold (contributorAndRelatedAmount totalContributionAmount : Nat) : Prop :=
  100 * contributorAndRelatedAmount ≤ max 1000000 (10 * totalContributionAmount)

/-- I-3, s. 597.0.5. Recovery limit net of statutory reduction. -/
def trustRecoveryLimitNet (largerQualifyingReceiptOrAssetBase statutoryReduction : Int) : Int :=
  largerQualifyingReceiptOrAssetBase - statutoryReduction

/-- I-3, s. 597.0.6. Threshold for special nonresident trust property treatment. -/
def nonresidentTrustPropertyRuleThreshold (nonresidentTrust qualifyingPersonAndProperty : Prop) : Prop :=
  nonresidentTrust ∧ qualifyingPersonAndProperty

/-- I-3, s. 597.0.7. Deemed contribution greater of ordinary amount and peak FMV over specified period. -/
def restrictedPropertyContributionAmount (otherwiseAmount greatestSubsequentFairMarketValue : Nat) : Nat :=
  max otherwiseAmount greatestSubsequentFairMarketValue

/-- I-3, s. 597.0.8. Contributor becomes resident within 60 months of contribution. -/
def laterResidentContributor60MonthGate (becameCanadianResidentWithin60Months evaluatedBeforeResidenceTime : Prop) : Prop :=
  becameCanadianResidentWithin60Months ∧ evaluatedBeforeResidenceTime

/-- I-3, s. 597.0.9. Gateway to original trust and contributor deeming on specified transfer. -/
def trustTransferContributorRulesThreshold (originalTrustPropertyTransferredOrLoaned qualifyingTransfereeAndConditions : Prop) : Prop :=
  originalTrustPropertyTransferredOrLoaned ∧ qualifyingTransfereeAndConditions

/-- I-3, s. 597.0.10. Temporal scope of original-trust deeming after transfer or loan. -/
def originalTrustDeemingScope (section597_0_9Applies atOrAfterTransferOrLoan : Prop) : Prop :=
  section597_0_9Applies ∧ atOrAfterTransferOrLoan

/-- I-3, s. 597.0.11. Original contributors may be deemed contributors after transfer. -/
def originalContributorContinuityGate (contributorAtSection597_0_9Transfer atOrAfterRelevantTime : Prop) : Prop :=
  contributorAtSection597_0_9Transfer ∧ atOrAfterRelevantTime

/-- I-3, s. 597.0.12. Exception to restricted property status where conditions satisfied. -/
def restrictedPropertyExceptionGate (qualifyingPropertyPersonAndCircumstances : Prop) : Prop :=
  qualifyingPropertyPersonAndCircumstances

/-- I-3, s. 597.0.13. Principal-purpose threshold for shareholder deeming within trust rules. -/
def shareholderMainReasonRuleThreshold (shareholderOfCorporation oneMainReasonIsSpecifiedPurpose : Prop) : Prop :=
  shareholderOfCorporation ∧ oneMainReasonIsSpecifiedPurpose

/-- I-3, s. 597.0.14. Triggers electing-contributor treatment for trust’s year. -/
def electingContributorTrustYearGate (electingContributorAtSpecifiedTime : Prop) : Prop :=
  electingContributorAtSpecifiedTime

/-- I-3, s. 597.0.15. Threshold for electing contributor’s liability-related treatment. -/
def taxLiableElectingContributorThreshold (electingContributorAtOrBeforeSpecifiedTime taxLiableInRespectOfTrust : Prop) : Prop :=
  electingContributorAtOrBeforeSpecifiedTime ∧ taxLiableInRespectOfTrust

/-- I-3, s. 597.1. Asset and issuer gate for offshore investment fund property. -/
def offshoreInvestmentPropertyDefinitionGate (shareInterestOrDebt ofParticularForeignEntity controlledForeignAffiliate : Prop) : Prop :=
  shareInterestOrDebt ∧ ofParticularForeignEntity ∧ ¬ controlledForeignAffiliate

/-- I-3, s. 597.2. Selected asset categories for offshore property definition. -/
def offshorePortfolioAssetsThreshold (shares debtOrAnnuities qualifyingFundInterest : Prop) : Prop :=
  shares ∨ debtOrAnnuities ∨ qualifyingFundInterest

/-- I-3, s. 597.3. Designated cost aggregate. -/
def offshoreDesignatedCostComponents (costAmount statutoryAdditionalAmounts : Int) : Int :=
  costAmount + statutoryAdditionalAmounts

/-- I-3, s. 597.4. Offshore income inclusion threshold requiring qualifying main reason. -/
def offshoreIncomeInclusionThreshold (holdsOrHasRightInFundProperty mainReasonCoveredTaxBenefit : Prop) : Prop :=
  holdsOrHasRightInFundProperty ∧ mainReasonCoveredTaxBenefit

/-- I-3, s. 597.5. Relevant circumstances for offshore principal-purpose test. -/
def offshorePurposeCircumstanceScope (foreignEntityNatureOperationOrArrangementTerms : Prop) : Prop :=
  foreignEntityNatureOperationOrArrangementTerms

/-- I-3, s. 597.6. Monthly imputed aggregate less otherwise included income excluding gains. -/
def offshoreImputedIncomeExcess (aggregateMonthlyStatutoryAmounts actualIncomeExcludingCapitalGain : Int) : Int :=
  aggregateMonthlyStatutoryAmounts - actualIncomeExcludingCapitalGain

/-- I-3, s. 597.7. Threshold for applying section 597.8 to qualifying trust beneficiary or person. -/
def offshoreTrustBeneficiaryRuleGate (exemptForeignTrust qualifyingBeneficiaryOrControlledAffiliateRelation : Prop) : Prop :=
  exemptForeignTrust ∧ qualifyingBeneficiaryOrControlledAffiliateRelation

/-- I-3, s. 597.8. Offshore trust deeming limited to specified provisions. -/
def offshoreTrustDeemingApplies (section597_7Applies : Prop) : Prop :=
  section597_7Applies

/-- I-3, s. 597.9. Statutory FMV deeming scope for offshore interests. -/
def offshoreTrustFmvDeemingScope (testingUnder597_7Or597_8 relevantTaxYear : Prop) : Prop :=
  testingUnder597_7Or597_8 ∧ relevantTaxYear

/-- I-3, s. 598. Share right ownership deeming for affiliate title, except section 577. -/
def affiliateShareRightDeemingGate (immediateOrFutureAbsoluteOrContingentShareRight : Prop) : Prop :=
  immediateOrFutureAbsoluteOrContingentShareRight

/-- I-3, s. 598.1. Special agreement threshold with written Minister approval. -/
def quebecShareholderAgreementThreshold (individualResidentQuebec shareholderOfSpecifiedCorporation writtenMinisterApproval : Prop) : Prop :=
  individualResidentQuebec ∧ shareholderOfSpecifiedCorporation ∧ writtenMinisterApproval

/-- I-3, s. 599. Canadian partnership requires all members resident in Canada at relevant time. -/
def canadianPartnershipDefinition (allMembersResidentCanada : Prop) : Prop :=
  allMembersResidentCanada

/-- I-3, s. 599.1. Includes partnerships as taxpayers within selected chapters. -/
def partnershipIncludedAsTaxpayer (coveredChapter : Prop) : Prop :=
  coveredChapter

/-- I-3, s. 600. Computation follows the statutory assumptions for member’s share. -/
def partnershipMemberComputationFramework (qualifyingPartnershipMember annualIncomeOrLossComputation : Prop) : Prop :=
  qualifyingPartnershipMember ∧ annualIncomeOrLossComputation

/-- I-3, s. 600.0.1. Threshold for adjustments to member shares affected by a Québec film deduction. -/
def partnershipFilmDeductionShareThreshold (individualIsMember coveredFilmDeductionAffectsShare : Prop) : Prop :=
  individualIsMember ∧ coveredFilmDeductionAffectsShare

/-- I-3, s. 600.0.2. Scope of special attribution of individual partnership loss share. -/
def specialPartnershipLossSourceAttribution (individualShareUnder600_0_1 memberAtPeriodEnd : Prop) : Prop :=
  individualShareUnder600_0_1 ∧ memberAtPeriodEnd

/-- I-3, s. 600.0.3. Taxpayer share of qualifying partnership capital gain/loss follows special period rules. -/
def periodEndPartnershipCapitalAmountScope (taxpayerMember fiscalPeriodEndsInYear : Prop) : Prop :=
  taxpayerMember ∧ fiscalPeriodEndsInYear

/-- I-3, s. 600.0.4. Fallback triggered when statutory fraction cannot be determined. -/
def indeterminatePartnershipFractionGate (cannotDetermineFractionForEarlierPeriod : Prop) : Prop :=
  cannotDetermineFractionForEarlierPeriod

/-- I-3, s. 600.1. Deems qualifying statutory amounts to be amounts of member. -/
def partnershipSpecifiedAmountDeemedMemberAmount (memberShareOfListedAmount exceptionUnder600_2 : Prop) : Prop :=
  memberShareOfListedAmount ∧ ¬ exceptionUnder600_2

/-- I-3, s. 600.2. Special limit after partnership deemed disposition for nonresident. -/
def nonresidentDeemedDispositionExceptionThreshold (nonresidentPartnershipMember partnershipDeemedDisposedUnder1096_2 : Prop) : Prop :=
  nonresidentPartnershipMember ∧ partnershipDeemedDisposedUnder1096_2

/-- I-3, s. 601. Election gate at qualifying actual or deemed partnership dissolution. -/
def partnershipDissolutionElectionGate (memberBeforeActualOrButFor618Dissolution validFederalElection : Prop) : Prop :=
  memberBeforeActualOrButFor618Dissolution ∧ validFederalElection

/-- I-3, s. 602.1. Special rules when member leaves mid-period. -/
def departingMemberScope (ceasesMembershipDuringFiscalPeriod : Prop) : Prop :=
  ceasesMembershipDuringFiscalPeriod

/-- I-3, s. 603. Election/agreement gate for member partnership income computation. -/
def memberAgreementElectionContinuityGate (previousMember madeElectionOrAgreementForIncomeComputation : Prop) : Prop :=
  previousMember ∧ madeElectionOrAgreementForIncomeComputation

/-- I-3, s. 603.1. Modifies section 600 when SIFT partnership is liable. -/
def siftPartnershipTaxModificationGate (siftPartnership liableForPartIII_17Tax : Prop) : Prop :=
  siftPartnership ∧ liableForPartIII_17Tax

/-- I-3, s. 605.1. Deemed capital cost cap for eligible property when partnership first has Canadian resident member. -/
def partnershipInwardDepreciableCost (fairMarketValue otherwiseCapitalCost : Nat) : Nat :=
  min fairMarketValue otherwiseCapitalCost

/-- I-3, s. 605.2. Integrity threshold for disregarding qualifying member residence. -/
def residencyAvoidanceRuleThreshold (oneMainReasonForCanadianResidenceAvoid605_1 : Prop) : Prop :=
  oneMainReasonForCanadianResidenceAvoid605_1

/-- I-3, s. 606. Section 607 applies to qualifying allocation agreements. -/
def partnershipAgreedProportionGate (membersAgreeProportion qualifyingIncomeLossOrAmount : Prop) : Prop :=
  membersAgreeProportion ∧ qualifyingIncomeLossOrAmount

/-- I-3, s. 607. Requires reasonable allocation under principal tax purpose or non-arm’s-length branches. -/
def reasonablePartnershipAllocationGate (coveredAgreement principalTaxReductionOrPostponementPurpose nonArmLength : Prop) : Prop :=
  coveredAgreement ∧ (principalTaxReductionOrPostponementPurpose ∨ nonArmLength)

/-- I-3, s. 608. Former member or other qualifying recipient of Canadian partnership allocation treated under special rule. -/
def residualAllocationFormerMemberScope (principalBusinessActivityInCanada agreementToAllocateIncomeOrLoss eligiblePerson : Prop) : Prop :=
  principalBusinessActivityInCanada ∧ agreementToAllocateIncomeOrLoss ∧ eligiblePerson

/-- I-3, s. 609. Former partner branch for section 608. -/
def formerPartnerEligiblePersonThreshold (formerMemberOfCoveredOrFormerlyDissolvedPartnership : Prop) : Prop :=
  formerMemberOfCoveredOrFormerlyDissolvedPartnership

/-- I-3, s. 610. Income inclusion of consideration for disposing of section 608 right. -/
def residualShareProceedsIncluded (proceedsOfDisposition : Nat) : Nat :=
  proceedsOfDisposition

/-- I-3, s. 611. Lesser of income inclusion and unused right cost. -/
def residualRightDeductionLimit (inclusion rightCost priorDeductibleAmounts : Nat) : Nat :=
  min inclusion (rightCost - priorDeductibleAmounts)

/-- I-3, s. 612. Deems section 608 income/loss right not capital property. -/
def residualRightNotCapitalProperty (rightUnder608Agreement : Prop) : Prop :=
  rightUnder608Agreement

/-- I-3, s. 612.1. Deemed business in Québec for section 25. -/
def formerMemberQuebecBusinessDeeming (partnershipCarriesOnBusinessInQuebec deemedMemberUnder608 : Prop) : Prop :=
  partnershipCarriesOnBusinessInQuebec ∧ deemedMemberUnder608

/-- I-3, s. 613. Deemed Canadian business for specified provisions. -/
def formerMemberCanadianBusinessDeeming (partnershipCarriesOnBusinessInCanada deemedMemberAtTimeUnder608 : Prop) : Prop :=
  partnershipCarriesOnBusinessInCanada ∧ deemedMemberAtTimeUnder608

/-- I-3, s. 613.1. Positive excess loss above adjusted at-risk threshold. -/
def limitedPartnershipLossExcess (qualifyingAllocatedLoss adjustedAtRiskThreshold : Nat) : Nat :=
  qualifyingAllocatedLoss - adjustedAtRiskThreshold

/-- I-3, s. 613.1.1. Effective taxation year-end cutoff for limited partnership loss rules. -/
def limitedPartnerPostFebruary2018Rules (taxYearEnd : Nat) : Prop :=
  20180226 < taxYearEnd

/-- I-3, s. 613.2. Adjusted basis plus fiscal-year end additions less statutory reductions. -/
def limitedPartnerAtRiskAmount (adjustedBasis yearEndAdditions statutoryReductions : Int) : Int :=
  adjustedBasis + yearEndAdditions - statutoryReductions

/-- I-3, s. 613.3. Aggregate reductions for determining at-risk amount. -/
def limitedPartnerAtRiskReductionAggregate (qualifiedAmounts : List Nat) : Nat :=
  qualifiedAmounts.sum

/-- I-3, s. 613.4. Scope of covered benefits for at-risk adjustments. -/
def atRiskProtectedBenefitScope (taxpayerOrNonArmLengthPerson entitledToCoveredBenefit : Prop) : Prop :=
  taxpayerOrNonArmLengthPerson ∧ entitledToCoveredBenefit

/-- I-3, s. 613.5. Caps cost at greater of transferor’s basis and nil. -/
def acquiredPartnershipInterestCostCap (otherwiseCost transferorBasis : Int) : Int :=
  min otherwiseCost (max transferorBasis 0)

/-- I-3, s. 613.6. Limited partner classification threshold. -/
def limitedPartnerClassificationThreshold (partnershipMember statutoryLimitedPartnerCondition : Prop) : Prop :=
  partnershipMember ∧ statutoryLimitedPartnerCondition

/-- I-3, s. 613.7. Prescribed or historical business exempt interest categories. -/
def exemptPartnershipInterestThreshold (prescribedInterest qualifyingHistoricBusinessInterest : Prop) : Prop :=
  prescribedInterest ∨ qualifyingHistoricBusinessInterest

/-- I-3, s. 613.8. Business activity continuity deeming for exempt interests. -/
def historicPartnershipBusinessContinuityGate (paragraph613_7bApplies statutoryContinuityCase : Prop) : Prop :=
  paragraph613_7bApplies ∧ statutoryContinuityCase

/-- I-3, s. 613.9. Threshold for disregarding specified debt repayment for at-risk computation. -/
def artificialAtRiskDebtRepaymentThreshold (eligibleTaxpayerOrRelatedDebtRepaid subsequentFactsSatisfyStatutoryTest : Prop) : Prop :=
  eligibleTaxpayerOrRelatedDebtRepaid ∧ subsequentFactsSatisfyStatutoryTest

/-- I-3, s. 613.10. Threshold for circular contribution adjustment to cost base. -/
def partnershipCircularContributionThreshold (capitalContribution relatedPaymentByPartnershipOrRelatedPerson : Prop) : Prop :=
  capitalContribution ∧ relatedPaymentByPartnershipOrRelatedPerson

/-- I-3, s. 614. Default FMV acquisition on partnership acquisition from continuing member. -/
def propertyTransferToMembershipDeeming (post1971Transfer transferorMemberImmediatelyAfter : Prop) : Prop :=
  post1971Transfer ∧ transferorMemberImmediatelyAfter

/-- I-3, s. 614.1. Pre-March 26, 1997 date threshold for former transfer rules. -/
def historicPartnershipRolloverTransition (date : Nat) : Prop :=
  date < 19970326

/-- I-3, s. 617. Depreciable rollover treatment threshold. -/
def depreciablePropertyRolloverCostThreshold (section614SecondParagraph appliesToDepreciableProperty : Prop) : Prop :=
  section614SecondParagraph ∧ appliesToDepreciableProperty

/-- I-3, s. 617.1. Threshold for special rule where rolled property cost used in a prior calculation. -/
def priorPropertyDeductionRolloverThreshold (section614RolloverByIndividual costPreviouslyIncludedInSpecifiedAmount : Prop) : Prop :=
  section614RolloverByIndividual ∧ costPreviouslyIncludedInSpecifiedAmount

/-- I-3, s. 618. Partnership continuity while conditions on distribution not met. -/
def dissolvedPartnershipContinuityThreshold (otherwiseDissolvedAfter1971 propertyNotFullyDistributed : Prop) : Prop :=
  otherwiseDissolvedAfter1971 ∧ propertyNotFullyDistributed

/-- I-3, s. 619. FMV proceeds default on distribution to member. -/
def memberPropertyDistributionDefaultFmVGate (partnershipDispositionAfter1971 recipientImmediatelyPriorMember rolloverException : Prop) : Prop :=
  partnershipDispositionAfter1971 ∧ recipientImmediatelyPriorMember ∧ ¬ rolloverException

/-- I-3, s. 619.1. Treats leasehold/option as depreciable asset for four distribution sections. -/
def leaseholdOrOptionDepreciableDeeming (leaseholdOfDepreciableAsset optionToAcquireDepreciableAsset : Prop) : Prop :=
  leaseholdOfDepreciableAsset ∨ optionToAcquireDepreciableAsset

/-- I-3, s. 620. Qualifying distribution requires consistent undivided shares and valid federal election by all covered members. -/
def partnershipDissolutionDistributionGate (canadianPartnershipDissolved post1971 propertyDistributedToPriorMembers equalUndividedPercentageAcrossProperties validFederal98_3ElectionByAll : Prop) : Prop :=
  canadianPartnershipDissolved ∧ post1971 ∧ propertyDistributedToPriorMembers ∧ equalUndividedPercentageAcrossProperties ∧ validFederal98_3ElectionByAll

/-- I-3, s. 620.1. Prescribed form must be sent to Minister. -/
def partnershipDissolutionFormRequired (divisionAppliesToDissolution : Prop) : Prop :=
  divisionAppliesToDissolution

/-- I-3, s. 621. Deemed proceeds greater of basis or cash plus allocated property cost. -/
def memberDissolutionProceeds (interestBasis moneyReceived propertyCostShare : Int) : Int :=
  max interestBasis (moneyReceived + propertyCostShare)

/-- I-3, s. 622. Cost of undivided property interest including any permitted designation. -/
def memberPropertyUndividedDistributionCost (propertyCostShare authorizedDesignation : Nat) : Nat :=
  propertyCostShare + authorizedDesignation

/-- I-3, s. 623. FMV minus cost share ceiling for section 622 designation. -/
def undividedDistributionDesignationCap (fmvShare propertyCostShare : Nat) : Nat :=
  fmvShare - propertyCostShare

/-- I-3, s. 624. Threshold for deemed depreciable property cost adjustment. -/
def depreciableDistributionMemberThreshold (prescribedClassDepreciableAsset distributedToEligibleMember : Prop) : Prop :=
  prescribedClassDepreciableAsset ∧ distributedToEligibleMember

/-- I-3, s. 625. Partnership deemed to dispose of each distributed property at cost amount. -/
def ordinaryDissolutionPartnershipProceeds (preDistributionCostAmount : Nat) : Nat :=
  preDistributionCostAmount

/-- I-3, s. 626. Single successor dissolution rule with three-month window. -/
def singleSuccessorDissolutionGate (canadianPartnershipDissolved post1971 oneFormerMemberContinuesWithinThreeMonths : Prop) : Prop :=
  canadianPartnershipDissolved ∧ post1971 ∧ oneFormerMemberContinuesWithinThreeMonths

/-- I-3, s. 627. Greater of aggregate partnership-interest basis and property cost plus other proceeds. -/
def singleSuccessorDeemedProceeds (aggregateInterestBasis totalPropertyCost otherProceeds : Int) : Int :=
  max aggregateInterestBasis (totalPropertyCost + otherProceeds)

/-- I-3, s. 628. Deemed cost increases by eligible designation. -/
def singleSuccessorPropertyCost (preDissolutionCost eligibleDesignation : Nat) : Nat :=
  preDissolutionCost + eligibleDesignation

/-- I-3, s. 629. FMV excess ceiling for single successor designation. -/
def singleSuccessorDesignationFmvCap (fmv predecessorCost : Nat) : Nat :=
  fmv - predecessorCost

/-- I-3, s. 630. Threshold for depreciable property treatment in single successor. -/
def successorDepreciablePropertyThreshold (qualifiesUnder626 receivedDepreciableAssetOfPrescribedClass : Prop) : Prop :=
  qualifiesUnder626 ∧ receivedDepreciableAssetOfPrescribedClass

/-- I-3, s. 631. Deemed disposition at partnership’s cost amount. -/
def singleSuccessorPartnershipProceeds (preTransferCostAmount : Nat) : Nat :=
  preTransferCostAmount

/-- I-3, s. 632. Deeming gate for other interests acquired on single succession. -/
def remainingInterestAcquisitionGate (allOtherPreviousMembersDisposedToSingleSuccessorAtRelevantTime : Prop) : Prop :=
  allOtherPreviousMembersDisposedToSingleSuccessorAtRelevantTime

/-- I-3, s. 633. Continuity threshold in eligible Canadian partnership reorganization. -/
def canadianPartnershipMergerContinuityThreshold (canadianPartnershipDissolvedAfter1971 allPropertyTransferredToCanadianSuccessor allSuccessorMembersWereFormerMembers : Prop) : Prop :=
  canadianPartnershipDissolvedAfter1971 ∧ allPropertyTransferredToCanadianSuccessor ∧ allSuccessorMembersWereFormerMembers

/-- I-3, s. 634. Farming land sale loss deduction gate for qualifying member. -/
def farmLandPartnershipLossDeductionGate (memberAtYearEnd partnershipDisposedLandUsedInFarming : Prop) : Prop :=
  memberAtYearEnd ∧ partnershipDisposedLandUsedInFarming

/-- I-3, s. 635. No duplicative farming land loss deduction. -/
def farmlandLossNoDuplicateDeduction (alreadyDeductibleUnder205To207 previouslyDeducted : Prop) : Prop :=
  ¬ alreadyDeductibleUnder205To207 ∧ ¬ previouslyDeducted

/-- I-3, s. 635.1. Historical dates for replacing standard fraction in farming loss rules. -/
def historicalFarmLossFractionPeriod (containsFebruary28OrOctober17_2000 withinInterveningPeriod : Prop) : Prop :=
  containsFebruary28OrOctober17_2000 ∨ withinInterveningPeriod

/-- I-3, s. 636. Section 645(a)–(c) applies to qualifying partnership interest acquisition on death. -/
def partnershipInterestAcquiredAtDeath (acquiredByReasonOfDeath interestImmediatelyBeforeDeath : Prop) : Prop :=
  acquiredByReasonOfDeath ∧ interestImmediatelyBeforeDeath

/-- I-3, s. 637. Ordinary half of qualifying nondepreciable gain plus entire remainder. -/
def ordinarySpecialPartnershipGainRatio (taxableGain eligibleNondepreciableGain otherGain : Nat) : Prop :=
  2 * taxableGain = eligibleNondepreciableGain + 2 * otherGain

/-- I-3, s. 637.1. Buyer class required under section 637. -/
def specialPartnershipInterestBuyerGate (listedExemptOrNonresidentOrEntityBuyer : Prop) : Prop :=
  listedExemptOrNonresidentOrEntityBuyer

/-- I-3, s. 637.2. Exception for covered trust or partnership if statutory extent test satisfied. -/
def specialGainTrustOrPartnershipException (buyerIsListedPartnershipOrTrust statutoryExtentTest : Prop) : Prop :=
  buyerIsListedPartnershipOrTrust ∧ statutoryExtentTest

/-- I-3, s. 637.3. Excludes section 637 when the qualifying Canadian business property meets the 90% FMV test. -/
def specialGainNonresidentBusinessExceptionGate (nonresidentBuyer qualifiedCanadianEstablishmentUseBeforeAndAfter : Prop) (qualifiedPropertyValue totalPropertyValue : Nat) : Prop :=
  nonresidentBuyer ∧ qualifiedCanadianEstablishmentUseBeforeAndAfter ∧ 90 * totalPropertyValue ≤ 100 * qualifiedPropertyValue

/-- I-3, s. 637.4. Threshold for special gain treatment of certain partnership interest changes. -/
def partnershipDilutionSpecialTreatmentThreshold (dilutionReductionOrAlteration statutoryMainPurposeTest : Prop) : Prop :=
  dilutionReductionOrAlteration ∧ statutoryMainPurposeTest

/-- I-3, s. 638. Positive excess included alongside ordinary partnership disposition gain. -/
def partnershipDispositionNegativeBasisAddition (totalDeductions interestCost section255Additions : Nat) : Nat :=
  totalDeductions - (interestCost + section255Additions)

/-- I-3, s. 638.0.1. Threshold for rollover-related gain adjustment. -/
def amalgamationPartnershipInterestAdjustmentThreshold (interestFromPredecessor acquiredThroughAmalgamationOrMerger : Prop) : Prop :=
  interestFromPredecessor ∧ acquiredThroughAmalgamationOrMerger

/-- I-3, s. 638.1. Deemed loss net of hypothetical section 741.2 reductions. -/
def partnershipLossLookthroughAdjustment (otherwiseCapitalLoss hypotheticalLossReductions : Int) : Int :=
  otherwiseCapitalLoss - hypotheticalLossReductions

/-- I-3, s. 638.2. Threshold for deemed loss on qualifying later payment. -/
def postDispositionPaymentLossThreshold (qualifyingDisposalOfPartnershipInterest priorToPayment : Prop) : Prop :=
  qualifyingDisposalOfPartnershipInterest ∧ priorToPayment

/-- I-3, s. 639. Residual partnership chapter scope for departing member. -/
def formerMemberResidualChapterScope (wouldOtherwiseCeaseMembershipAfter1971 : Prop) : Prop :=
  wouldOtherwiseCeaseMembershipAfter1971

/-- I-3, s. 640. Former member deemed not to have disposed while qualifying rights remain. -/
def residualInterestNonDispositionGate (formerMemberUnder639 remainingStatutoryRights : Prop) : Prop :=
  formerMemberUnder639 ∧ remainingStatutoryRights

/-- I-3, s. 641. Deems no disposition earlier than fiscal period end despite earlier full settlement. -/
def residualInterestEarliestDisposalDate (periodOfMembershipCessationEnd : Nat) : Nat :=
  periodOfMembershipCessationEnd

end QuebecLaw.TaxationAct.Provisions2391To2540
