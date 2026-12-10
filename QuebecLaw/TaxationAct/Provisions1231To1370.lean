import Std

namespace QuebecLaw.TaxationAct.Provisions1231To1370

/-- Applicability is independently established for the event and legal text. -/
structure Applicability where
  verifiedTextForEvent : Prop
  verifiedTemporalAndPlanScope : Prop

def Applicability.verified (a : Applicability) : Prop :=
  a.verifiedTextForEvent ∧ a.verifiedTemporalAndPlanScope

/-- Section 234.0.2. Special capital gain treatment for amount deemed under registered election. -/
def electedAmountCapitalGain (a : Applicability) (validElection108628 qualifyingDeemedAmount : Prop) : Prop :=
  a.verified ∧ (validElection108628 ∧ qualifyingDeemedAmount)

/-- Section 234.1. Use one-tenth and nine-year substitutions for covered intergenerational property. -/
def childFarmReserveExtension (a : Applicability) (disposedToChild childResidentCanadaImmediatelyBefore qualifyingFarmFishingProperty : Prop) : Prop :=
  a.verified ∧ (disposedToChild ∧ childResidentCanadaImmediatelyBefore ∧ qualifyingFarmFishingProperty)

/-- Section 234.2. Use one-tenth and nine instead of ordinary reserve fractions where section 517.5.2.1 applies. -/
def corporateTransferReserveExtension (a : Applicability) (canadianResidentCorporationShares transferredToCorporation section517521Applies : Prop) : Prop :=
  a.verified ∧ (canadianResidentCorporationShares ∧ transferredToCorporation ∧ section517521Applies)

/-- Section 235. Disqualifying tax status and controlled or partnership purchaser categories. -/
def reserveDisqualification (a : Applicability) (nonResidentAtRelevantTime taxExemptAtRelevantTime controlledCorporatePurchaser qualifyingPartnershipPurchaser : Prop) : Prop :=
  a.verified ∧ (nonResidentAtRelevantTime ∨ taxExemptAtRelevantTime ∨ controlledCorporatePurchaser ∨ qualifyingPartnershipPurchaser)

/-- Section 236. Positive loss equals adjusted cost and disposition expenses less proceeds. -/
def propertyDispositionLoss (a : Applicability) (adjustedCost dispositionExpenses proceeds loss : Nat) : Prop :=
  a.verified ∧ (loss = adjustedCost + dispositionExpenses - proceeds)

/-- Section 236.1. Business investment loss for eligible share reduced by verified statutory amount. -/
def shareBusinessInvestmentLoss (a : Applicability) (ordinaryLoss excludedAmount netLoss : Nat)  (eligibleShare : Prop) : Prop :=
  a.verified ∧ (eligibleShare ∧ netLoss = ordinaryLoss - excludedAmount)

/-- Section 236.2. Corporate capital share losses subject to statutory reduction. -/
def corporateShareLossReduction (a : Applicability) (lossBeforeReduction verifiedReduction netLoss : Nat)  (corporateTaxpayer shareDisposition : Prop) : Prop :=
  a.verified ∧ (corporateTaxpayer ∧ shareDisposition ∧ netLoss = lossBeforeReduction - verifiedReduction)

/-- Section 236.3. Apply predecessor history in section 236.2 for qualifying amalgamation. -/
def amalgamationShareLossContinuity (a : Applicability) (amalgamationUnder544 successorShareRelevant predecessorFactsCarriedOver : Prop) : Prop :=
  a.verified ∧ (amalgamationUnder544 ∧ successorShareRelevant ∧ predecessorFactsCarriedOver)

/-- Section 237. Disallow loss on identical reacquisition within sixty-one-day window and continued interest at end. -/
def superficialLossBar (a : Applicability) (identicalPropertyAcquiredWithinThirtyDaysEitherSide byTaxpayerOrAffiliate retainedOrRightAtThirtyDays : Prop) : Prop :=
  a.verified ∧ (identicalPropertyAcquiredWithinThirtyDaysEitherSide ∧ byTaxpayerOrAffiliate ∧ retainedOrRightAtThirtyDays)

/-- Section 238. Exclude enumerated transactions from section 237. -/
def superficialLossException (a : Applicability) (deemedDispositionUnderFormer242 anotherEnumeratedDisposition : Prop) : Prop :=
  a.verified ∧ (deemedDispositionUnderFormer242 ∨ anotherEnumeratedDisposition)

/-- Section 238.1. Suspension route for loss where loss property or identical property is reacquired within applicable conditions. -/
def affiliatedTransferorLossSuspension (a : Applicability) (corporateTrustOrPartnershipTransferor dispositionCovered identicalPropertyAffiliatedAcquisition retainedAtTestDate : Prop) : Prop :=
  a.verified ∧ (corporateTrustOrPartnershipTransferor ∧ dispositionCovered ∧ identicalPropertyAffiliatedAcquisition ∧ retainedAtTestDate)

/-- Section 238.2. Deem most rights to acquire to be identical property, excluding rights held as security only. -/
def rightTreatedAsIdentical (a : Applicability) (rightToAcquire securityOnlyRight : Prop) : Prop :=
  a.verified ∧ (rightToAcquire ∧ ¬ securityOnlyRight)

/-- Section 238.3. Special affiliated corporation transfer loss treatment. -/
def affiliatedShareConsiderationLossScope (a : Applicability) (dispositionToCorporation affiliatedImmediatelyAfter coveredConsideration : Prop) : Prop :=
  a.verified ∧ (dispositionToCorporation ∧ affiliatedImmediatelyAfter ∧ coveredConsideration)

/-- Section 238.3.1. Special adjustment to succession capital loss in stipulated case. -/
def successionLossAdjustment (a : Applicability) (lossOfDeceasedSuccession computedWithoutReferencedRules qualifyingEvent : Prop) : Prop :=
  a.verified ∧ (lossOfDeceasedSuccession ∧ computedWithoutReferencedRules ∧ qualifyingEvent)

/-- Section 238.4. Special individual loss calculation for designated trust or succession provisions. -/
def deathLossSpecialComputation (a : Applicability) (individualLoss linkedTrustOrSuccessionProvisions verifiedAdjustments : Prop) : Prop :=
  a.verified ∧ (individualLoss ∧ linkedTrustOrSuccessionProvisions ∧ verifiedAdjustments)

/-- Section 240. Loss on debt or receivable allowed only for eligible income purpose or arm’s-length capital consideration. -/
def allowDebtDispositionLoss (a : Applicability) (acquiredToProduceNonExemptIncome considerationForArmLengthCapitalDisposition : Prop) : Prop :=
  a.verified ∧ (acquiredToProduceNonExemptIncome ∨ considerationForArmLengthCapitalDisposition)

/-- Section 241. Disallow losses on covered dispositions to registered-plan trusts. -/
def registeredPlanTrustLossBar (a : Applicability) (dispositionInFavourOfCoveredRegisteredPlanTrust : Prop) : Prop :=
  a.verified ∧ (dispositionInFavourOfCoveredRegisteredPlanTrust)

/-- Section 241.0.1. Loss adjustment for disposition of designated corporation share. -/
def specifiedCorporateShareLossAdjustment (a : Applicability) (disposesCoveredShare requiredShareAdjustment : Prop) : Prop :=
  a.verified ∧ (disposesCoveredShare ∧ requiredShareAdjustment)

/-- Section 241.0.2. Special treatment for individual disposition of covered class A or C share. -/
def classAOrCShareLossScope (a : Applicability) (individual disposesClassAOrC qualifyingCorporation : Prop) : Prop :=
  a.verified ∧ (individual ∧ disposesClassAOrC ∧ qualifyingCorporation)

/-- Section 241.0.3. For qualifying class B share use A − (B − C), with verified B and C. -/
def classBShareLossFormula (a : Applicability) (otherwiseLoss statutoryDeduction priorReduction netLoss : Int)  (qualifyingClassBShare : Prop) : Prop :=
  a.verified ∧ (qualifyingClassBShare ∧ netLoss = otherwiseLoss - (statutoryDeduction - priorReduction))

/-- Section 247.2. Deemed disposition on qualifying designated exchange listing and valid federal election. -/
def publicListingTriggeredElection (a : Applicability) (individual ownsCapitalShare businessCeasesSmallBusinessStatusDueToListing validFederal481Election : Prop) : Prop :=
  a.verified ∧ (individual ∧ ownsCapitalShare ∧ businessCeasesSmallBusinessStatusDueToListing ∧ validFederal481Election)

/-- Section 247.2.1. Requirements for Québec treatment linked to federal listing election. -/
def correspondingQuebecPublicListingElection (a : Applicability) (validFederalElection prescribedDocumentsSent : Prop) : Prop :=
  a.verified ∧ (validFederalElection ∧ prescribedDocumentsSent)

/-- Section 247.5. Statutory adjustment where qualifying election made for share. -/
def listingElectionSpecialAmount (a : Applicability) (validElectionUnder24721 shareCovered sectionSpecificAdjustment : Prop) : Prop :=
  a.verified ∧ (validElectionUnder24721 ∧ shareCovered ∧ sectionSpecificAdjustment)

/-- Section 247.6. Minister examines listing election materials promptly and assesses under statutory procedure. -/
def processListingElection (a : Applicability) (prescribedDocumentsReceived ministerExaminesAndAssesses : Prop) : Prop :=
  a.verified ∧ (prescribedDocumentsReceived → ministerExaminesAndAssesses)

/-- Section 248. Disposition includes qualifying transactions and events except express exclusions. -/
def propertyDispositionScope (a : Applicability) (transactionOrEventOfCoveredType expressException : Prop) : Prop :=
  a.verified ∧ (transactionOrEventOfCoveredType ∧ ¬ expressException)

/-- Section 248.1. Special treatment for qualifying redemptions or cancellations in historical window. -/
def historicShareRedemption (a : Applicability) (dateKey : Nat)  (shareRedemptionAcquisitionOrCancellation coveredCase : Prop) : Prop :=
  a.verified ∧ (19711231 < dateKey ∧ dateKey < 19981224 ∧ shareRedemptionAcquisitionOrCancellation ∧ coveredCase)

/-- Section 249. Capital property includes depreciable property and other property whose disposition yields capital gain or loss. -/
def capitalPropertyDefinition (a : Applicability) (depreciableProperty dispositionCreatesCapitalGainOrLoss : Prop) : Prop :=
  a.verified ∧ (depreciableProperty ∨ dispositionCreatesCapitalGainOrLoss)

/-- Section 250.1. Eligible elected Canadian securities treated as capital property. -/
def canadianSecurityElection (a : Applicability) (canadianSecurityDisposed validFederalElection exception2503 : Prop) : Prop :=
  a.verified ∧ (canadianSecurityDisposed ∧ validFederalElection ∧ ¬ exception2503)

/-- Section 250.1.1. Apply Canadian security election provisions to qualifying partnership dispositions at member level. -/
def partnerCanadianSecurityElectionScope (a : Applicability) (taxpayerIsPartner securityDisposedByPartnership : Prop) : Prop :=
  a.verified ∧ (taxpayerIsPartner ∧ securityDisposedByPartnership)

/-- Section 250.2. Defines Canadian security using listed instruments and prescribed exclusions. -/
def canadianSecurityDefinition (a : Applicability) (shareDebtOrTrustUnitOfCoveredCanadianType prescribedExcludedSecurity : Prop) : Prop :=
  a.verified ∧ (shareDebtOrTrustUnitOfCoveredCanadianType ∧ ¬ prescribedExcludedSecurity)

/-- Section 250.3. Disapply capital treatment election for excluded taxpayer class except mutual fund exception. -/
def securityElectionExclusion (a : Applicability) (taxpayerInExcludedClass mutualFundException : Prop) : Prop :=
  a.verified ∧ (taxpayerInExcludedClass ∧ ¬ mutualFundException)

/-- Section 250.4. Special rule on transfer of substantially all qualified business assets. -/
def businessAssetTransferTreatment (a : Applicability) (allOrSubstantiallyAllQualifiedBusinessAssets transferredToCorporation statutoryControlConditions : Prop) : Prop :=
  a.verified ∧ (allOrSubstantiallyAllQualifiedBusinessAssets ∧ transferredToCorporation ∧ statutoryControlConditions)

/-- Section 250.5. Selected specified capital property interests. -/
def specifiedCapitalProperty (a : Applicability) (capitalProperty share partnershipInterest trustInterest : Prop) : Prop :=
  a.verified ∧ (capitalProperty ∧ (share ∨ partnershipInterest ∨ trustInterest))

/-- Section 251. Proceeds include imported statutory elements for capital gain purposes. -/
def dispositionProceedsDefinition (a : Applicability) (amountMatchesImportedProceedsElement : Prop) : Prop :=
  a.verified ∧ (amountMatchesImportedProceedsElement)

/-- Section 251.1. Exempt capital gains balance for qualifying individual before 2005. -/
def legacyExemptGainBalanceScope (a : Applicability) (yearEndDate : Nat)  (individual eligibleFlowThroughEntity : Prop) : Prop :=
  a.verified ∧ (yearEndDate < 20050101 ∧ individual ∧ eligibleFlowThroughEntity)

/-- Section 251.2. Special gain adjustment applies to covered flow-through disposition after February 22, 1994. -/
def legacyFlowThroughDisposition (a : Applicability) (dateKey : Nat)  (disposedCoveredFlowThroughInterest : Prop) : Prop :=
  a.verified ∧ (19940222 < dateKey ∧ disposedCoveredFlowThroughInterest)

/-- Section 251.3. Reduce designated taxable capital gains by verified balance limitation. -/
def legacyDesignationGainAdjustment (a : Applicability) (otherwiseGain verifiedReduction adjustedGain : Nat)  (designationUnder668 : Prop) : Prop :=
  a.verified ∧ (designationUnder668 ∧ adjustedGain = otherwiseGain - verifiedReduction)

/-- Section 251.4. Apply verified legacy adjustment to individual’s partnership gain share. -/
def legacyPartnershipGainAdjustment (a : Applicability) (otherwiseGain verifiedReduction adjustedGain : Nat)  (shareOfPartnershipGain : Prop) : Prop :=
  a.verified ∧ (shareOfPartnershipGain ∧ adjustedGain = otherwiseGain - verifiedReduction)

/-- Section 251.6. Aggregated gain categories subject to legacy capital gains balance adjustment. -/
def legacyAggregateCapitalGains (a : Applicability) (individual gainsUnderListedProvisions applicableBalanceReduction : Prop) : Prop :=
  a.verified ∧ (individual ∧ gainsUnderListedProvisions ∧ applicableBalanceReduction)

/-- Section 251.7. Special balance treatment upon exit from covered flow-through entity. -/
def cessationOfFlowThroughMembership (a : Applicability) (ceasesMembershipShareholderOrBeneficiary verifiedBalanceTreatment : Prop) : Prop :=
  a.verified ∧ (ceasesMembershipShareholderOrBeneficiary ∧ verifiedBalanceTreatment)

/-- Section 252. Depreciable property adjusted cost base equals capital cost. -/
def depreciablePropertyAdjustedCostBase (a : Applicability) (capitalCost adjustedCostBase : Nat)  (depreciable : Prop) : Prop :=
  a.verified ∧ (depreciable ∧ adjustedCostBase = capitalCost)

/-- Section 252.1. Special cost-base adjustment for qualifying reacquisition. -/
def reacquiredPropertyCostBase (a : Applicability) (reacquiredAfterDisposition priorDispositionOfSpecifiedKind statutoryAdjustmentsApplied : Prop) : Prop :=
  a.verified ∧ (reacquiredAfterDisposition ∧ priorDispositionOfSpecifiedKind ∧ statutoryAdjustmentsApplied)

/-- Section 253. Adjusted cost base must never be negative. -/
def nonnegativeAdjustedCostBase (a : Applicability) (base : Int) : Prop :=
  a.verified ∧ (0 ≤ base)

/-- Section 254. The portion reasonably attributable to the disposed part is its cost base. -/
def disposedPartCostBase (a : Applicability) (wholeBase allocated : Nat)  (reasonablyAttributable : Prop) : Prop :=
  a.verified ∧ (reasonablyAttributable ∧ allocated ≤ wholeBase)

/-- Section 254.1. Covered servitude deemed a partial disposition, excluding section 259. -/
def servitudeDeemedPartialDisposition (a : Applicability) (landEncumberedByQualifyingServitude forCoveredCostBaseRules : Prop) : Prop :=
  a.verified ∧ (landEncumberedByQualifyingServitude ∧ forCoveredCostBaseRules)

/-- Section 254.1.1. Special deemed partial disposition for qualifying principal residence servitude. -/
def principalResidenceServitudeTreatment (a : Applicability) (eligiblePrincipalResidence qualifyingRealServitude : Prop) : Prop :=
  a.verified ∧ (eligiblePrincipalResidence ∧ qualifyingRealServitude)

/-- Section 254.2. Special adjusted cost calculation for qualifying partial trust capital interest. -/
def partialTrustCapitalInterest (a : Applicability) (wouldBePartialDispositionButForExcludedSubparagraphs qualifyingTrustInterest : Prop) : Prop :=
  a.verified ∧ (wouldBePartialDispositionButForExcludedSubparagraphs ∧ qualifyingTrustInterest)

/-- Section 255. Add qualifying amounts to property cost when computing adjusted cost base. -/
def addSpecifiedCostBaseAmounts (a : Applicability) (cost verifiedAdditions afterAdditions : Nat) : Prop :=
  a.verified ∧ (afterAdditions = cost + verifiedAdditions)

/-- Section 255.1. Determine section 255(c.6) addition under special flow-through rules. -/
def flowThroughInterestAdditionScope (a : Applicability) (flowThroughInterest applies255C6 verifiedAdditionalConditions : Prop) : Prop :=
  a.verified ∧ (flowThroughInterest ∧ applies255C6 ∧ verifiedAdditionalConditions)

/-- Section 256. Historical pre-May 7, 1974 disposition rule linked to section 255(e). -/
def historicExchangeCostBaseAddition (a : Applicability) (dateKey : Nat)  (dispositionConsiderationCovered : Prop) : Prop :=
  a.verified ∧ (dateKey < 19740507 ∧ dispositionConsiderationCovered)

/-- Section 257. Deduct statutory adjustments, with floor applied separately. -/
def deductSpecifiedCostBaseAmounts (a : Applicability) (previousBase verifiedDeductions remainingBase : Nat) : Prop :=
  a.verified ∧ (remainingBase = previousBase - verifiedDeductions)

/-- Section 257.1. Specified federal deduction recognized in linked cost-base subtraction rules. -/
def federalDeductionCostBaseAdjustment (a : Applicability) (federalSubsection5Deduction relevant257D_L_N : Prop) : Prop :=
  a.verified ∧ (federalSubsection5Deduction ∧ relevant257D_L_N)

/-- Section 257.2. Special receipt condition for section 257(f.2). -/
def precludedPaymentCostBaseAdjustment (a : Applicability) (receivedOtherwiseQualifiedAmount wouldQualifyButForStatutoryProvision : Prop) : Prop :=
  a.verified ∧ (receivedOtherwiseQualifiedAmount ∧ wouldQualifyButForStatutoryProvision)

/-- Section 257.2.1. Special partnership loss adjustment of member’s interest cost base. -/
def partnershipLossCostBaseAdjustment (a : Applicability) (partnershipLossForFiscalPeriod relevantMember applies257L_i : Prop) : Prop :=
  a.verified ∧ (partnershipLossForFiscalPeriod ∧ relevantMember ∧ applies257L_i)

/-- Section 257.4. Special calculation for qualifying trust interest under section 257. -/
def trustInterestCostBaseAdjustment (a : Applicability) (taxpayerTrustInterest section257N_i1_3 relevantTrustCondition : Prop) : Prop :=
  a.verified ∧ (taxpayerTrustInterest ∧ section257N_i1_3 ∧ relevantTrustCondition)

/-- Section 258. Enumerated nonresident-trust property classes used by section 257(o). -/
def nonresidentTrustPropertyScope (a : Applicability) (nonresidentTrust propertyWithinEnumeratedClasses : Prop) : Prop :=
  a.verified ∧ (nonresidentTrust ∧ propertyWithinEnumeratedClasses)

/-- Section 259. Average cost for post-1971 identical properties. -/
def meanCostIdenticalProperties (a : Applicability) (previousBases addedCosts count meanCost : Nat)  (acquiredAfter1971 identicalQualifyingProperties : Prop) : Prop :=
  a.verified ∧ (acquiredAfter1971 ∧ identicalQualifyingProperties ∧ 0 < count ∧ meanCost * count = previousBases + addedCosts)

/-- Section 259.0.1. Special treatment for qualifying employee security acquired after February 27, 2000. -/
def employeeSecurityExceptionToPooling (a : Applicability) (dateKey : Nat)  (securityUnder4718 specialConditions : Prop) : Prop :=
  a.verified ∧ (20000227 < dateKey ∧ securityUnder4718 ∧ specialConditions)

/-- Section 259.1. Special cost-base treatment on qualified transfer of specified property. -/
def specifiedPropertyTransferScope (a : Applicability) (vendorDisposesSpecifiedProperty coveredTransfereeConditions : Prop) : Prop :=
  a.verified ∧ (vendorDisposesSpecifiedProperty ∧ coveredTransfereeConditions)

/-- Section 259.2. Special continued adjustment where specified vendor transfer qualifies. -/
def specifiedPropertyVendorContinuation (a : Applicability) (vendorTransaction coveredPartnershipOrPersonTransfer meetsSecondParagraphConditions : Prop) : Prop :=
  a.verified ∧ (vendorTransaction ∧ coveredPartnershipOrPersonTransfer ∧ meetsSecondParagraphConditions)

/-- Section 259.3. Apply special inherited basis rules to new corporate entity. -/
def specifiedPropertyNewEntityBasis (a : Applicability) (newCorporateEntity acquiresCapitalSpecifiedProperty coveredReorganization : Prop) : Prop :=
  a.verified ∧ (newCorporateEntity ∧ acquiresCapitalSpecifiedProperty ∧ coveredReorganization)

/-- Section 261. Ordinary negative adjusted-cost-base trigger, excluding section 261.1 and verified excluded amounts. -/
def ordinaryNegativeCostBaseTrigger (a : Applicability) (baseBeforeDeductions required257Deductions : Nat)  (section2611Applies : Prop) : Prop :=
  a.verified ∧ (¬ section2611Applies ∧ baseBeforeDeductions < required257Deductions)

/-- Section 261.1. Special negative-basis treatment for limited or specified partnership interests at fiscal period-end. -/
def limitedPartnerNegativeBasisTrigger (a : Applicability) (baseBeforeDeductions requiredDeductions : Nat)  (endOfFiscalPeriod limitedOrSpecifiedPartner : Prop) : Prop :=
  a.verified ∧ (endOfFiscalPeriod ∧ limitedOrSpecifiedPartner ∧ baseBeforeDeductions < requiredDeductions)

/-- Section 261.2. Special end-period adjustment for qualifying partnership member. -/
def partnershipInterestYearEndScope (a : Applicability) (taxpayerMember atEndOfPartnershipFiscalPeriod meetsSpecialStatus : Prop) : Prop :=
  a.verified ∧ (taxpayerMember ∧ atEndOfPartnershipFiscalPeriod ∧ meetsSpecialStatus)

/-- Section 261.3. Apply special partner classification for basis adjustments. -/
def partnerStatusForCostBase (a : Applicability) (sections255To258Apply wouldBeCoveredMemberExceptForSpecialRule : Prop) : Prop :=
  a.verified ∧ (sections255To258Apply ∧ wouldBeCoveredMemberExceptForSpecialRule)

/-- Section 261.3.1. Statutory purpose test for specified-member treatment. -/
def antiAvoidanceSpecifiedMember (a : Applicability) (avoidedSpecifiedMemberStatus mainReasonToObtainSpecifiedTaxOutcome : Prop) : Prop :=
  a.verified ∧ (avoidedSpecifiedMemberStatus ∧ mainReasonToObtainSpecifiedTaxOutcome)

/-- Section 261.4. Special limited partner status treatment for interests acquired after February 22, 1994. -/
def post1994PartnerClassification (a : Applicability) (acquisitionDateKey : Nat)  (acquiredPartnershipInterest qualifyingDeemingConditions : Prop) : Prop :=
  a.verified ∧ (19940222 < acquisitionDateKey ∧ acquiredPartnershipInterest ∧ qualifyingDeemingConditions)

/-- Section 261.5. Apply statutory limited partner conditions at relevant time. -/
def limitedPartnerDefinition (a : Applicability) (memberOfPartnership verifiedStatutoryLimitedPartnerCondition : Prop) : Prop :=
  a.verified ∧ (memberOfPartnership ∧ verifiedStatutoryLimitedPartnerCondition)

/-- Section 261.6. Qualifying active partnership interest excluded where continuity criteria met. -/
def excludedPartnershipInterestScope (a : Applicability) (interestInActivePartnership respectsStatutoryContinuityConditions : Prop) : Prop :=
  a.verified ∧ (interestInActivePartnership ∧ respectsStatutoryContinuityConditions)

/-- Section 261.7. Treat listed capital or debt increase as not substantial. -/
def nonSubstantialContributionException (a : Applicability) (capitalContributionOrIncreasedDebt qualifiesForListedException : Prop) : Prop :=
  a.verified ∧ (capitalContributionOrIncreasedDebt ∧ qualifiesForListedException)

/-- Section 261.8. Apply statutory continuation deeming for partnerships subject to specified exceptions. -/
def historicalPartnershipContinuation (a : Applicability) (qualifiesUnder2617AToF : Prop) : Prop :=
  a.verified ∧ (qualifiesUnder2617AToF)

/-- Section 261.9. Net covered currency gain or loss after $200 threshold in cents. -/
def individualCurrencyDeMinimis (a : Applicability) (gains losses netGain netLoss : Nat)  (individualNotTrust qualifiedCurrencyDispositions : Prop) : Prop :=
  a.verified ∧ (individualNotTrust ∧ qualifiedCurrencyDispositions ∧ netGain = gains - (losses + 20000) ∧ netLoss = losses - (gains + 20000))

/-- Section 262. Special currency treatment excludes capital dispositions already governed by other rules and own-share events. -/
def foreignCurrencyFluctuationScope (a : Applicability) (after1971 foreignExchangeGainOrLoss coveredBy232Or2619 ownShareTransaction : Prop) : Prop :=
  a.verified ∧ (after1971 ∧ foreignExchangeGainOrLoss ∧ ¬ coveredBy232Or2619 ∧ ¬ ownShareTransaction)

/-- Section 262.0.0.1. Special foreign-exchange consequence when debtor’s obligation becomes parked. -/
def parkedObligationCurrencyRule (a : Applicability) (debtOwingByTaxpayer obligationParked meetsCurrencyAdjustmentCondition : Prop) : Prop :=
  a.verified ∧ (debtOwingByTaxpayer ∧ obligationParked ∧ meetsCurrencyAdjustmentCondition)

/-- Section 262.0.0.2. Deeming test for parked debt obligation subject to exact conditions. -/
def parkedDebtDefinition (a : Applicability) (outstandingDebt qualifyingHolderRelationship qualifyingAcquisition : Prop) : Prop :=
  a.verified ∧ (outstandingDebt ∧ qualifyingHolderRelationship ∧ qualifyingAcquisition)

/-- Section 262.0.0.3. Incorporate statutory interpretive rules for parked debt. -/
def parkedDebtDefinitionsImported (a : Applicability) (parkedDebtAnalysis appliesReferencedTaxRule : Prop) : Prop :=
  a.verified ∧ (parkedDebtAnalysis ∧ appliesReferencedTaxRule)

/-- Section 262.0.1. Special currency treatment for covered borrowing party and associated entity. -/
def canadianBorrowerCurrencyRule (a : Applicability) (canadianCorporationOrQualifyingPartnership coveredBorrowingParty meetsSpecifiedGroupConditions : Prop) : Prop :=
  a.verified ∧ (canadianCorporationOrQualifyingPartnership ∧ coveredBorrowingParty ∧ meetsSpecifiedGroupConditions)

/-- Section 262.0.2. Corporate borrowing party itself is qualifying entity for section 262.0.1. -/
def qualifyingCorporateBorrowingEntity (a : Applicability) (borrowerIsCorporation entityIsBorrower : Prop) : Prop :=
  a.verified ∧ (borrowerIsCorporation ∧ entityIsBorrower)

/-- Section 262.1. Section 262.2 adjustment applies to statutorily connected new gain or loss. -/
def currencyNewGainLossSpecialRule (a : Applicability) (currencyGainOrLossOnEligibleEvent thresholdConditions : Prop) : Prop :=
  a.verified ∧ (currencyGainOrLossOnEligibleEvent ∧ thresholdConditions)

/-- Section 262.2. Compute signed new gain or loss as A plus B less C. -/
def adjustedNewCurrencyGainOrLoss (a : Applicability) (priorSignedAmount statutoryAdds statutorySubtractions amount : Int) : Prop :=
  a.verified ∧ (amount = priorSignedAmount + statutoryAdds - statutorySubtractions)

/-- Section 262.3. Compute exemption threshold separately for each specified flow-through share class and time. -/
def flowThroughExemptionThresholdScope (a : Applicability) (flowThroughShareClass thresholdAtRelevantTime : Prop) : Prop :=
  a.verified ∧ (flowThroughShareClass ∧ thresholdAtRelevantTime)

/-- Section 262.4. Threshold carryover on qualifying rollover transaction or series. -/
def transferFlowThroughShareThreshold (a : Applicability) (coveredRolloverOrSeries transferredFlowThroughProperty statutoryTransferConditions : Prop) : Prop :=
  a.verified ∧ (coveredRolloverOrSeries ∧ transferredFlowThroughProperty ∧ statutoryTransferConditions)

/-- Section 262.5. Special gain treatment upon disposition of class property under verified threshold. -/
def flowThroughClassDispositionScope (a : Applicability) (disposedPropertyInFlowThroughClass applicableExemptionDeduction : Prop) : Prop :=
  a.verified ∧ (disposedPropertyInFlowThroughClass ∧ applicableExemptionDeduction)

/-- Section 263. Capital treatment of issuer’s legacy debt repurchase. -/
def issuerRepurchasedObligation (a : Applicability) (issuedOwnBondOrSimilar repurchasedAfter1971 : Prop) : Prop :=
  a.verified ∧ (issuedOwnBondOrSimilar ∧ repurchasedAfter1971)

/-- Section 264. Reduce corporate bond disposition loss by qualifying receipts. -/
def corporateBondDispositionLossReduction (a : Applicability) (otherwiseLoss coveredReceipts netLoss : Nat)  (corporateBondOrDebenture : Prop) : Prop :=
  a.verified ∧ (corporateBondOrDebenture ∧ netLoss = otherwiseLoss - coveredReceipts)

/-- Section 264.0.1. Special loss treatment on transfer to specified person or partnership. -/
def relatedLossTransferScope (a : Applicability) (lossFromDisposition specifiedPurchaser statutoryTransferredLossConditions : Prop) : Prop :=
  a.verified ∧ (lossFromDisposition ∧ specifiedPurchaser ∧ statutoryTransferredLossConditions)

/-- Section 264.0.2. Special treatment of loss on settlement or extinguishment of commercial obligation. -/
def commercialObligationSettlementLoss (a : Applicability) (settlementOrExtinguishment commercialObligation lossSustained : Prop) : Prop :=
  a.verified ∧ (settlementOrExtinguishment ∧ commercialObligation ∧ lossSustained)

/-- Section 264.1. Special treatment of unused federal share-purchase tax credit. -/
def unusedSharePurchaseCreditAdjustment (a : Applicability) (unusedSharePurchaseCreditUnderFederal1272_6 coveredLossOrCostCalculation : Prop) : Prop :=
  a.verified ∧ (unusedSharePurchaseCreditUnderFederal1272_6 ∧ coveredLossOrCostCalculation)

/-- Section 264.2. Special treatment of unused federal SR&ED credit. -/
def unusedResearchCreditAdjustment (a : Applicability) (unusedResearchCreditUnderSpecifiedRule eligibleAdjustment : Prop) : Prop :=
  a.verified ∧ (unusedResearchCreditUnderSpecifiedRule ∧ eligibleAdjustment)

/-- Section 264.3. Separate unused SR&ED credit route under cited statutory definition. -/
def unusedResearchCreditAlternateAdjustment (a : Applicability) (unusedResearchCreditUnderReferencedParagraph eligibleAlternateAdjustment : Prop) : Prop :=
  a.verified ∧ (unusedResearchCreditUnderReferencedParagraph ∧ eligibleAlternateAdjustment)

/-- Section 264.4. Reduce individual non-trust business investment loss by statutory amount. -/
def individualInvestmentLossReduction (a : Applicability) (ordinaryLoss verifiedDeduction reducedLoss : Nat)  (individualNotTrust : Prop) : Prop :=
  a.verified ∧ (individualNotTrust ∧ reducedLoss = ordinaryLoss - verifiedDeduction)

/-- Section 264.5. Reduce trust business investment loss by statutory amount. -/
def trustInvestmentLossReduction (a : Applicability) (ordinaryLoss verifiedDeduction reducedLoss : Nat)  (trust : Prop) : Prop :=
  a.verified ∧ (trust ∧ reducedLoss = ordinaryLoss - verifiedDeduction)

/-- Section 264.6. Taxable capital gain equals excess of half of qualifying recovery over section 87(i.1) amount. -/
def previousBadDebtRecovery (a : Applicability) (receivedCents section87AmountCents taxableGainCents : Nat)  (previouslyDeductedUnder142_1 : Prop) : Prop :=
  a.verified ∧ (previouslyDeductedUnder142_1 ∧ 2 * taxableGainCents = receivedCents - 2 * section87AmountCents)

/-- Section 264.7. Aggregate covered amounts paid in taxation year. -/
def allocatePaidAmounts (a : Applicability) (paidInYear amountsInEnumeratedCategories aggregateComputed : Prop) : Prop :=
  a.verified ∧ (paidInYear ∧ amountsInEnumeratedCategories ∧ aggregateComputed)

/-- Section 264.8. Special capital treatment for covered disposed class property. -/
def flowThroughCapitalGainDisposition (a : Applicability) (disposedPropertyIncludedInClass taxpayerCovered : Prop) : Prop :=
  a.verified ∧ (disposedPropertyIncludedInClass ∧ taxpayerCovered)

/-- Section 264.9. Special individual capital gain treatment for covered disposition. -/
def individualSpecifiedClassGain (a : Applicability) (individual disposalOfQualifyingClassProperty : Prop) : Prop :=
  a.verified ∧ (individual ∧ disposalOfQualifyingClassProperty)

/-- Section 265. Ordinary inclusion of half net gain on covered precious property. -/
def preciousPropertyTaxableGain (a : Applicability) (netGain taxableAmount : Nat)  (personalUsePreciousProperty special2000Period : Prop) : Prop :=
  a.verified ∧ (personalUsePreciousProperty ∧ ¬ special2000Period ∧ 2 * taxableAmount = netGain)

/-- Section 266. Net precious property gain after verified current and available other-year losses. -/
def preciousPropertyNetGain (a : Applicability) (totalGains currentLosses permittedOtherLosses netGain : Nat) : Prop :=
  a.verified ∧ (netGain = totalGains - currentLosses - permittedOtherLosses)

/-- Section 267. Deduct amount of qualifying precious property loss only to extent unused. -/
def remainingPreciousLossDeduction (a : Applicability) (deductibleLoss previousDeductions currentDeduction : Nat) : Prop :=
  a.verified ∧ (currentDeduction ≤ deductibleLoss - previousDeductions)

/-- Section 268. Apply older similar losses first, with deduction limited by eligible gain amount. -/
def oldestPreciousLossFirst (a : Applicability) (deduction amountUnder266A : Nat)  (priorSimilarLossesExhausted : Prop) : Prop :=
  a.verified ∧ (priorSimilarLossesExhausted ∧ deduction ≤ amountUnder266A)

/-- Section 269. Precious property net loss equals excess of aggregate losses over gains. -/
def preciousPropertyLoss (a : Applicability) (gains losses netLoss : Nat) : Prop :=
  a.verified ∧ (netLoss = losses - gains)

/-- Section 270. Covered warranty or conditional obligation consideration deemed disposition proceeds by specified date. -/
def warrantyConsiderationProceeds (a : Applicability) (warrantyCovenantOrConditionalObligation relatedToDisposedProperty receivedOrReceivableBySpecifiedDate : Prop) : Prop :=
  a.verified ∧ (warrantyCovenantOrConditionalObligation ∧ relatedToDisposedProperty ∧ receivedOrReceivableBySpecifiedDate)

/-- Section 271. Principal residence gain formula after verification of B, C and D factors, expressed before rounding. -/
def principalResidenceGainFormula (a : Applicability) (ordinaryGain qualifyingYears ownershipYears otherAdjustment taxableGain : Int) : Prop :=
  a.verified ∧ (0 < ownershipYears ∧ taxableGain * ownershipYears = ordinaryGain * ownershipYears - ordinaryGain * qualifyingYears - otherAdjustment * ownershipYears)

/-- Section 271.1. Special gain treatment for covered real servitude over principal residence. -/
def principalResidenceServitudeExemption (a : Applicability) (principalResidenceInRelevantYear qualifyingRealServitude applicableSpecialComputation : Prop) : Prop :=
  a.verified ∧ (principalResidenceInRelevantYear ∧ qualifyingRealServitude ∧ applicableSpecialComputation)

/-- Section 272. Apply principal residence continuity rules on qualifying spouse or trust transfer. -/
def spousalTransferPrincipalResidenceScope (a : Applicability) (propertyTransferredToSpouseOrTrust rolloverUnder440OrRelatedRule : Prop) : Prop :=
  a.verified ∧ (propertyTransferredToSpouseOrTrust ∧ rolloverUnder440OrRelatedRule)

/-- Section 273. Special principal residence gain treatment for farm land including housing unit. -/
def farmLandResidenceScope (a : Applicability) (disposedLand usedInTaxpayerFarm includesHousingUnit : Prop) : Prop :=
  a.verified ∧ (disposedLand ∧ usedInTaxpayerFarm ∧ includesHousingUnit)

/-- Section 274. Selected occupancy and designation gate for principal residence of individual. -/
def individualPrincipalResidenceScope (a : Applicability) (individualNotPersonalTrust qualifiedProperty ordinarilyInhabited designatedAsRequired : Prop) : Prop :=
  a.verified ∧ (individualNotPersonalTrust ∧ qualifiedProperty ∧ ordinarilyInhabited ∧ designatedAsRequired)

/-- Section 274.0.1. Selected rules for principal residence designation by covered personal trust. -/
def trustPrincipalResidenceScope (a : Applicability) (personalTrust qualifyingOccupant designatedAsRequired statutoryTrustCategory : Prop) : Prop :=
  a.verified ∧ (personalTrust ∧ qualifyingOccupant ∧ designatedAsRequired ∧ statutoryTrustCategory)

/-- Section 274.0.2. Qualifying individual for specified trust principal residence restriction. -/
def qualifyingTrustIndividual (a : Applicability) (connectedToTrust satisfiesSpecificStatutoryCategory : Prop) : Prop :=
  a.verified ∧ (connectedToTrust ∧ satisfiesSpecificStatutoryCategory)

/-- Section 274.1. Transitional residence designation for covered continuously held historic property. -/
def historicPrincipalResidenceDesignation (a : Applicability) (ownedAtHistoricDate continuouslyOwned qualifiesForTransition : Prop) : Prop :=
  a.verified ∧ (ownedAtHistoricDate ∧ continuouslyOwned ∧ qualifiesForTransition)

/-- Section 274.1.1. Special 2016 continuity rule for trust-owned principal residence. -/
def trust2016PrincipalResidenceTransition (a : Applicability) (trustOwnedAtEndOf2016 continuingRequiredOwnership qualifiesForTransition : Prop) : Prop :=
  a.verified ∧ (trustOwnedAtEndOf2016 ∧ continuingRequiredOwnership ∧ qualifiesForTransition)

/-- Section 274.2. Residence continuity in qualifying succession transfer. -/
def successionResidenceContinuity (a : Applicability) (acquiredUnder688 notCoveredBy691 designatedHome : Prop) : Prop :=
  a.verified ∧ (acquiredUnder688 ∧ notCoveredBy691 ∧ designatedHome)

/-- Section 274.3. Special residence adjustment after historical qualifying election. -/
def principalResidenceElectionAdjustment (a : Applicability) (electionUnder72692 concernedPrincipalResidence : Prop) : Prop :=
  a.verified ∧ (electionUnder72692 ∧ concernedPrincipalResidence)

/-- Section 274.4. Scope of historic nonresident taxable Québec residence exception. -/
def nonResidentHistoricResidenceScope (a : Applicability) (nonResident disposesTaxableQuebecProperty lastAcquiredBeforeApril27_1995 : Prop) : Prop :=
  a.verified ∧ (nonResident ∧ disposesTaxableQuebecProperty ∧ lastAcquiredBeforeApril27_1995)

/-- Section 275.1. Consequences for qualifying individual of trust designation. -/
def trustDesignationPropertyConsequences (a : Applicability) (trustDesignatedUnder27401SecondParagraph qualifyingIndividualAffected : Prop) : Prop :=
  a.verified ∧ (trustDesignatedUnder27401SecondParagraph ∧ qualifyingIndividualAffected)

/-- Section 277. Include subjacent and necessary contiguous land, with proof for excess beyond half hectare. -/
def landPrincipalResidenceScope (a : Applicability) (areaSquareMetres : Nat)  (contributesToUse excessProvenNecessary : Prop) : Prop :=
  a.verified ∧ (contributesToUse ∧ (areaSquareMetres ≤ 5000 ∨ excessProvenNecessary))

/-- Section 277.1. Deem retained life estate disposed at fair market value and immediately reacquired at that cost. -/
def remainderInterestTransferScope (a : Applicability) (retainedLifeEstateMarketValue deemedProceeds deemedReacquisitionCost : Nat)  (disposedRemainderInterest immovableProperty retainedLifeEstate applicableException : Prop) : Prop :=
  a.verified ∧ (disposedRemainderInterest ∧ immovableProperty ∧ retainedLifeEstate ∧ ¬ applicableException ∧ deemedProceeds = retainedLifeEstateMarketValue ∧ deemedReacquisitionCost = deemedProceeds)

/-- Section 277.2. Deem disposition immediately before death at the former holder’s adjusted cost base. -/
def terminationOfLifeEstateAtDeath (a : Applicability) (lifeEstateAdjustedCost deemedProceeds : Nat)  (lifeEstateUnder2771 terminatedByIndividualsDeath : Prop) : Prop :=
  a.verified ∧ (lifeEstateUnder2771 ∧ terminatedByIndividualsDeath ∧ deemedProceeds = lifeEstateAdjustedCost)

/-- Section 278. Special replacement property rules for qualifying former property notwithstanding reserve provision. -/
def capitalReplacementPropertyRolloverScope (a : Applicability) (proceedsOfDispositionBecomeReceivable coveredFormerProperty qualifyingReplacementConditions : Prop) : Prop :=
  a.verified ∧ (proceedsOfDispositionBecomeReceivable ∧ coveredFormerProperty ∧ qualifyingReplacementConditions)

/-- Section 278.1. Deem late replacement timely when Minister finds statutory inability caused by nature of former property. -/
def lateReplacementPropertyDeeming (a : Applicability) (replacementAcquiredAfterPeriod ministerFindsDelayDueToFormerPropertyNature : Prop) : Prop :=
  a.verified ∧ (replacementAcquiredAfterPeriod ∧ ministerFindsDelayDueToFormerPropertyNature)

end QuebecLaw.TaxationAct.Provisions1231To1370
