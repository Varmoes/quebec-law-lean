namespace QuebecLaw.TaxationAct.Provisions091To180

/-- Verify the controlling legal edition, dates and historical or transitional applicability. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 11.1. Captures Part I deeming despite section 11, with statutory exception. -/
def federalNonResidenceDeeming (c : Context)
    (federal250_5DeemsNonResident is772_6_1a : Prop)
    : Prop :=
  c.sectionApplies "11.1" ∧
    (federal250_5DeemsNonResident ∧ ¬ is772_6_1a)

/-- Section 11.1.1. Captures foreign-residence gateway. -/
def foreignShippingCorporateResidence (c : Context)
    (formedUnderForeignLaw principalInternationalShipping qualifyingHoldingsThroughout eligibleGrossRevenue noCanadianContinuanceBeforeYearEnd validFederalElection : Prop)
    : Prop :=
  c.sectionApplies "11.1.1" ∧
    (formedUnderForeignLaw ∧ (principalInternationalShipping ∨ qualifyingHoldingsThroughout) ∧ eligibleGrossRevenue ∧ noCanadianContinuanceBeforeYearEnd ∧ validFederalElection)

/-- Section 11.1.1.1. Captures deeming for §11.1.1 first paragraph b. -/
def allocatedPartnershipProfitCountsAsGrossRevenue (c : Context)
    (profitAllocatedToMemberInYear : Prop)
    : Prop :=
  c.sectionApplies "11.1.1.1" ∧
    (profitAllocatedToMemberInYear)

/-- Section 11.1.1.2. Captures gateway. -/
def shippingSupportEntityQualifies (c : Context)
    (corporationTrustOrPartnership notPrincipalShippingWithoutDeeming eligibleGrossRevenue eligibleEntityLink eligibleOwnershipThroughout : Prop)
    : Prop :=
  c.sectionApplies "11.1.1.2" ∧
    (corporationTrustOrPartnership ∧ notPrincipalShippingWithoutDeeming ∧ eligibleGrossRevenue ∧ eligibleEntityLink ∧ eligibleOwnershipThroughout)

/-- Section 11.1.1.3. Captures principal-business and designated service revenue deeming, limited to listed purposes. -/
def shippingSupportDeemingApplies (c : Context)
    (conditions11_1_1_2Met for11_1_1or489bOrB01 : Prop)
    : Prop :=
  c.sectionApplies "11.1.1.3" ∧
    (conditions11_1_1_2Met ∧ for11_1_1or489bOrB01)

/-- Section 11.1.1.4. Captures corporate eligible interest thresholds. -/
def eligibleCorporateShippingInterest (c : Context)
    (heldVotes totalVotes heldShareValue totalShareValue : Nat)
    : Prop :=
  c.sectionApplies "11.1.1.4" ∧
    (0 < totalVotes ∧ 4 * heldVotes ≥ totalVotes ∧ 4 * heldShareValue ≥ totalShareValue)

/-- Section 11.1.1.5. Captures attribution for eligible interests, including partnership affiliates. -/
def affiliateInterestAggregationApplies (c : Context)
    (corporateHolder corporateOther related affiliated : Prop)
    : Prop :=
  c.sectionApplies "11.1.1.5" ∧
    ((corporateHolder ∧ corporateOther ∧ related) ∨ ((¬ corporateHolder ∨ ¬ corporateOther) ∧ affiliated))

/-- Section 11.1.2. Captures residence deeming from cessation to year end. -/
def ceasedTrustDeemedResidentThroughYearEnd (c : Context)
    (ceasedToExist canadianResidentImmediatelyBefore provisionRequiresFullYearResidence : Prop)
    : Prop :=
  c.sectionApplies "11.1.2" ∧
    (ceasedToExist ∧ canadianResidentImmediatelyBefore ∧ provisionRequiresFullYearResidence)

/-- Section 11.3. Captures location deeming interval. -/
def continuanceDeterminesIncorporationJurisdiction (c : Context)
    (grantedContinuanceDocuments timeInContinuanceInterval : Prop)
    : Prop :=
  c.sectionApplies "11.3" ∧
    (grantedContinuanceDocuments ∧ timeInContinuanceInterval)

/-- Section 11.5. Captures taxation-year method default. -/
def nonresidentTaxYearFollowsResidentMethod (c : Context)
    (nonresident contraryContext ministerAllowsAnotherMethod : Prop)
    : Prop :=
  c.sectionApplies "11.5" ∧
    (nonresident ∧ ¬ contraryContext ∧ ¬ ministerAllowsAnotherMethod)

/-- Section 12. Captures basic location definition and fallback. -/
def establishmentAtBusinessPlace (c : Context)
    (fixedPlaceCarriesOnBusiness anyFixedBusinessPlace principalBusinessPlace : Prop)
    : Prop :=
  c.sectionApplies "12" ∧
    (fixedPlaceCarriesOnBusiness ∨ (¬ anyFixedBusinessPlace ∧ principalBusinessPlace))

/-- Section 13. Captures representation routes. -/
def establishmentViaDependentRepresentative (c : Context)
    (businessThroughRepresentativeEstablishedAtPlace generalContractAuthority regularlyFillsOrdersFromOwnedStock : Prop)
    : Prop :=
  c.sectionApplies "13" ∧
    (businessThroughRepresentativeEstablishedAtPlace ∧ (generalContractAuthority ∨ regularlyFillsOrdersFromOwnedStock))

/-- Section 14. Captures land-specific provincial establishment. -/
def landOwnershipEstablishmentDeemed (c : Context)
    (corporationWithCanadianEstablishment ownsLandInProvince : Prop)
    : Prop :=
  c.sectionApplies "14" ∧
    (corporationWithCanadianEstablishment ∧ ownsLandInProvince)

/-- Section 15. Captures deemed location and sports exception. -/
def machineryEstablishmentDeemed (c : Context)
    (taxpayerUsesSubstantialMachineryOrMaterialAtPlaceInYear section16_1_1Exception : Prop)
    : Prop :=
  c.sectionApplies "15" ∧
    (taxpayerUsesSubstantialMachineryOrMaterialAtPlaceInYear ∧ ¬ section16_1_1Exception)

/-- Section 16. Captures registered or permitted locations. -/
def insurerEstablishmentDeemed (c : Context)
    (insuranceCorporation registeredAtPlace permitAtPlace : Prop)
    : Prop :=
  c.sectionApplies "16" ∧
    (insuranceCorporation ∧ (registeredAtPlace ∨ permitAtPlace))

/-- Section 16.0.1. Captures articles-based fallback. -/
def headOfficeEstablishmentFallback (c : Context)
    (corporationOtherwiseWithoutEstablishment placeDesignatedInArticlesAsHeadOffice : Prop)
    : Prop :=
  c.sectionApplies "16.0.1" ∧
    (corporationOtherwiseWithoutEstablishment ∧ placeDesignatedInArticlesAsHeadOffice)

/-- Section 16.1. Captures listed Canadian activities and sports exception. -/
def nonresidentActivityEstablishmentDeemed (c : Context)
    (nonresidentCorporation listedActivityAtCanadianPlace section16_1_1Exception : Prop)
    : Prop :=
  c.sectionApplies "16.1" ∧
    (nonresidentCorporation ∧ listedActivityAtCanadianPlace ∧ ¬ section16_1_1Exception)

/-- Section 16.1.1. Captures exclusion from §§15 and 16.1 for related activities. -/
def sportsActivityExemptFromEstablishmentDeeming (c : Context)
    (qualifyingTeamWithOutsideQuebecEvent qualifyingClubWithMemberOutsideQuebecEvent : Prop)
    : Prop :=
  c.sectionApplies "16.1.1" ∧
    (qualifyingTeamWithOutsideQuebecEvent ∨ qualifyingClubWithMemberOutsideQuebecEvent)

/-- Section 16.1.2. Captures treaty override of §§12–16.1 for listed purposes. -/
def treatyEstablishmentMeaningApplies (c : Context)
    (listedStatutoryPurpose foreignResidentNotCanadian applicableTreatyDefinesPermanentEstablishment : Prop)
    : Prop :=
  c.sectionApplies "16.1.2" ∧
    (listedStatutoryPurpose ∧ foreignResidentNotCanadian ∧ applicableTreatyDefinesPermanentEstablishment)

/-- Section 16.2. Captures both live areas. -/
def offshoreAreaCountsAsProvince (c : Context)
    (novaScotiaOffshoreArea newfoundlandAndLabradorOffshoreArea : Prop)
    : Prop :=
  c.sectionApplies "16.2" ∧
    (novaScotiaOffshoreArea ∨ newfoundlandAndLabradorOffshoreArea)

/-- Section 17. Captures pairwise relatedness among distinct group members. -/
def relatedGroup (c : Context)
    (Person : Type)
    (member : Person → Prop)
    (related : Person → Person → Prop)
    : Prop :=
  c.sectionApplies "17" ∧
    (∀ x y, member x → member y → x ≠ y → related x y)

/-- Section 18. Captures Part I deeming. -/
def relatedPersonsNotAtArmsLength (c : Context)
    (relatedPersons : Prop)
    : Prop :=
  c.sectionApplies "18" ∧
    (relatedPersons)

/-- Section 19. Captures subsection 1(a). -/
def naturalPersonsRelated (c : Context)
    (connectedByBloodMarriageOrAdoption : Prop)
    : Prop :=
  c.sectionApplies "19" ∧
    (connectedByBloodMarriageOrAdoption)

/-- Section 20. Captures related-group deeming regardless of larger controlling group. -/
def groupControlDeemed (c : Context)
    (for19or21_19 relatedGroupInPositionToControl : Prop)
    : Prop :=
  c.sectionApplies "20" ∧
    (for19or21_19 ∧ relatedGroupInPositionToControl)

/-- Section 21. Captures blood relationship and exception. -/
def bloodRelationshipDefined (c : Context)
    (outside752_0_1To752_0_7 childDescendantOrSibling : Prop)
    : Prop :=
  c.sectionApplies "21" ∧
    (outside752_0_1To752_0_7 ∧ childDescendantOrSibling)

/-- Section 21.0.1. Captures strict majority by income or capital value, including applicable affiliates. -/
def majorityInterestBeneficiaryThreshold (c : Context)
    (affiliatedIncomeValue allIncomeValue affiliatedCapitalValue allCapitalValue : Nat)
    : Prop :=
  c.sectionApplies "21.0.1" ∧
    (allIncomeValue < 2 * affiliatedIncomeValue ∨ allCapitalValue < 2 * affiliatedCapitalValue)

/-- Section 21.0.2. Captures reflexive affiliation and partnership inclusion. -/
def selfAffiliationDeemed (c : Context)
    (isSamePersonOrIncludedPartnership : Prop)
    : Prop :=
  c.sectionApplies "21.0.2" ∧
    (isSamePersonOrIncludedPartnership)

/-- Section 21.0.3. Captures spouse route. -/
def spousesAreAffiliated (c : Context)
    (individualAndSpouse : Prop)
    : Prop :=
  c.sectionApplies "21.0.3" ∧
    (individualAndSpouse)

/-- Section 21.0.4. Captures conditional new and predecessor corporations’ affiliation. -/
def amalgamatedCorporationsDeemedAffiliated (c : Context)
    (twoOrMoreCorporationsAmalgamatedOrMerged wouldBeAffiliatedImmediatelyBeforeAssumingNewCorporationAndItsPostMergerShareholders : Prop)
    : Prop :=
  c.sectionApplies "21.0.4" ∧
    (twoOrMoreCorporationsAmalgamatedOrMerged ∧ wouldBeAffiliatedImmediatelyBeforeAssumingNewCorporationAndItsPostMergerShareholders)

/-- Section 21.0.5. Captures fixed-interest appointment-power exception. -/
def fixedTrustInterestRequiresRestrictedAppointmentPower (c : Context)
    (beneficiaryDisregardingSection7_11_1 discretionaryDistribution reasonableCommercial acceptableAtArmsLength noMaterialRelativeValueEffect : Prop)
    : Prop :=
  c.sectionApplies "21.0.5" ∧
    (beneficiaryDisregardingSection7_11_1 ∧ (discretionaryDistribution → reasonableCommercial ∧ acceptableAtArmsLength ∧ noMaterialRelativeValueEffect))

/-- Section 21.0.6. Captures corporate and trust routes. -/
def lossRestrictionEvent (c : Context)
    (corporationControlAcquired trustAfterMarch20_2013AndCreation newMajorityBeneficiaryOrGroup : Prop)
    : Prop :=
  c.sectionApplies "21.0.6" ∧
    (corporationControlAcquired ∨ (trustAfterMarch20_2013AndCreation ∧ newMajorityBeneficiaryOrGroup))

/-- Section 21.0.7. Captures paragraph f. -/
def investmentFundChangeExcluded (c : Context)
    (arisesSolelyFromEquityAcquisitionOrDisposition investmentFundImmediatelyBefore seriesIncludesCeasingToBeFund : Prop)
    : Prop :=
  c.sectionApplies "21.0.7" ∧
    (arisesSolelyFromEquityAcquisitionOrDisposition ∧ investmentFundImmediatelyBefore ∧ ¬ seriesIncludesCeasingToBeFund)

/-- Section 21.0.8. Captures paragraph a with two exceptions. -/
def newSubsidiaryMajorityInterestDeeming (c : Context)
    (section21_0_7Allows majorityBeneficiaryOrMemberAtAndBefore newlySubsidiary acquirerPreviouslyAffiliated priorDeemingInSameSeries : Prop)
    : Prop :=
  c.sectionApplies "21.0.8" ∧
    (section21_0_7Allows ∧ majorityBeneficiaryOrMemberAtAndBefore ∧ newlySubsidiary ∧ ¬ acquirerPreviouslyAffiliated ∧ ¬ priorDeemingInSameSeries)

/-- Section 21.0.9. Captures paragraph a(ii). -/
def familyMembersAffiliatedForTrustLossChapter (c : Context)
    (connectedByBloodMarriageOrAdoption : Prop)
    : Prop :=
  c.sectionApplies "21.0.9" ∧
    (connectedByBloodMarriageOrAdoption)

/-- Section 21.0.10. Captures start-of-day default and election exception. -/
def trustLossEventDeemedAtDayStart (c : Context)
    (trustHadEventDuringDay validFederal251_2_6Election : Prop)
    : Prop :=
  c.sectionApplies "21.0.10" ∧
    (trustHadEventDuringDay ∧ ¬ validFederal251_2_6Election)

/-- Section 21.0.11. Captures specified trust deadlines tied to balance-due day. -/
def trustBalanceDueDeadlineSubstitution (c : Context)
    (taxYearEndsImmediatelyBeforeLossEvent provisionUnderParagraphAorC : Prop)
    : Prop :=
  c.sectionApplies "21.0.11" ∧
    (taxYearEndsImmediatelyBeforeLossEvent ∧ provisionUnderParagraphAorC)

/-- Section 21.1. Routes listed purposes to §§21.2–21.3.1. -/
def corporateAcquisitionRulesApplyForListedPurpose (c : Context)
    (listedPurpose : Prop)
    : Prop :=
  c.sectionApplies "21.1" ∧
    (listedPurpose)

/-- Section 21.2. Captures paragraph b under its counterfactual test. -/
def amalgamationCausesAcquisitionOfPredecessorControl (c : Context)
    (controlsNewImmediatelyAfter lackedPredecessorControlImmediatelyBefore wouldAcquireControlIfAllPredecessorSharesAcquired : Prop)
    : Prop :=
  c.sectionApplies "21.2" ∧
    (controlsNewImmediatelyAfter ∧ lackedPredecessorControlImmediatelyBefore ∧ wouldAcquireControlIfAllPredecessorSharesAcquired)

/-- Section 21.2.1. Captures deemed control of acquirer and its immediately pre-exchange subsidiaries. -/
def shareExchangeControlDeemed (c : Context)
    (twoOrMoreTransferors exchangedTargetForAcquirerShares statutoryException : Prop)
    : Prop :=
  c.sectionApplies "21.2.1" ∧
    (twoOrMoreTransferors ∧ exchangedTargetForAcquirerShares ∧ ¬ statutoryException)

/-- Section 21.2.2. Captures qualifying SIFT/REIT exchange, redemption, surrender or distribution. -/
def siftExchangeControlDeemed (c : Context)
    (twoOrMoreAcquirers inSeries qualifyingSiftOrReitRoute statutoryException : Prop)
    : Prop :=
  c.sectionApplies "21.2.2" ∧
    (twoOrMoreAcquirers ∧ inSeries ∧ qualifyingSiftOrReitRoute ∧ ¬ statutoryException)

/-- Section 21.2.2.1. Captures trust or partnership transaction gateway. -/
def trustOrPartnershipExchangeControlDeemed (c : Context)
    (twoOrMoreAcquirers inSeries acquiredCorporationSharesOnQualifyingExchangeOrDistribution statutoryException : Prop)
    : Prop :=
  c.sectionApplies "21.2.2.1" ∧
    (twoOrMoreAcquirers ∧ inSeries ∧ acquiredCorporationSharesOnQualifyingExchangeOrDistribution ∧ ¬ statutoryException)

/-- Section 21.2.3. Captures deemed acquisition at event for corporation and pre-event subsidiaries. -/
def trustLossEventChangesCorporateControl (c : Context)
    (afterSeptember12_2013 trustLossEvent trustOrItsGroupControlledImmediatelyBefore : Prop)
    : Prop :=
  c.sectionApplies "21.2.3" ∧
    (afterSeptember12_2013 ∧ trustLossEvent ∧ trustOrItsGroupControlledImmediatelyBefore)

/-- Section 21.3. Captures exception in paragraph a(i). -/
def relatedTransferAloneNotControlAcquisition (c : Context)
    (soleCauseShareAcquisition transferorRelatedImmediatelyBefore independentlyOfSection20b : Prop)
    : Prop :=
  c.sectionApplies "21.3" ∧
    (soleCauseShareAcquisition ∧ transferorRelatedImmediatelyBefore ∧ independentlyOfSection20b)

/-- Section 21.3.1. Captures first-paragraph continuity rule. -/
def shareDispositionAloneNotControlAcquisition (c : Context)
    (considerationIncludesAcquirerShares commonControlImmediatelyAfter byPriorController noCessationInSeries : Prop)
    : Prop :=
  c.sectionApplies "21.3.1" ∧
    (considerationIncludesAcquirerShares ∧ commonControlImmediatelyAfter ∧ byPriorController ∧ noCessationInSeries)

/-- Section 21.3.2. Captures 50% threshold. -/
def historicalSignificantOwnerControlException (c : Context)
    (afterJune11_2003 significantOwnerOrGroup : Prop)
    (votes allPossibleVotes : Nat)
    : Prop :=
  c.sectionApplies "21.3.2" ∧
    (afterJune11_2003 ∧ significantOwnerOrGroup ∧ 0 < allPossibleVotes ∧ allPossibleVotes ≤ 2 * votes)

/-- Section 21.3.3. Captures first later acquisition trigger. -/
def deferredControlAcquisitionNowOccurs (c : Context)
    (earlierExceptionUnder21_3_2 firstLaterTimeNoSignificantOwnerOrGroupMeetsThreshold : Prop)
    : Prop :=
  c.sectionApplies "21.3.3" ∧
    (earlierExceptionUnder21_3_2 ∧ firstLaterTimeNoSignificantOwnerOrGroupMeetsThreshold)

/-- Section 21.3.4. Captures individual threshold for post-June 11 application. -/
def historicalSignificantShareholderThreshold (c : Context)
    (ownedImmediatelyBeforeJune12_2003 : Prop)
    (voteSharePercent valueSharePercent : Nat)
    : Prop :=
  c.sectionApplies "21.3.4" ∧
    (ownedImmediatelyBeforeJune12_2003 ∧ 25 ≤ voteSharePercent ∧ 25 ≤ valueSharePercent)

/-- Section 21.3.5. Captures one anti-double-counting deeming under paragraph b. -/
def intermediaryOwnershipDisregardedWhenAttributed (c : Context)
    (entityCorporationPartnershipOrTrust shareDeemedOwnedByAnotherThroughAttribution : Prop)
    : Prop :=
  c.sectionApplies "21.3.5" ∧
    (entityCorporationPartnershipOrTrust ∧ shareDeemedOwnedByAnotherThroughAttribution)

/-- Section 21.3.6. Captures 50% shareholder route. -/
def intermediaryCorporateShareAttributionThreshold (c : Context)
    (shareholderOfIntermediary : Prop)
    (votes totalPossibleAnnualMeetingVotes : Nat)
    : Prop :=
  c.sectionApplies "21.3.6" ∧
    (shareholderOfIntermediary ∧ 0 < totalPossibleAnnualMeetingVotes ∧ totalPossibleAnnualMeetingVotes ≤ 2 * votes)

/-- Section 21.3.7. Captures substitution of March 30 and 31, 2004 for June 11 and 12, 2003 respectively. -/
def modifiedHistoricControlDatesApply (c : Context)
    (usedFor771_13eOr1029_8_36_0_22_1b : Prop)
    : Prop :=
  c.sectionApplies "21.3.7" ∧
    (usedFor771_13eOr1029_8_36_0_22_1b)

/-- Section 21.4. Captures deemed absence of control only under full statutory conditions. -/
def contingentControlDisregard (c : Context)
    (otherwiseControlled conditionsOfSecondParagraphEstablished : Prop)
    : Prop :=
  c.sectionApplies "21.4" ∧
    (otherwiseControlled ∧ conditionsOfSecondParagraphEstablished)

/-- Section 21.4.0.1. Captures direct upper corporation and its controllers. -/
def tieredCorporateControl (c : Context)
    (lowerWouldBeControlledByUpperAssumingIndependentUpper claimantIsUpper claimantControlsUpper : Prop)
    : Prop :=
  c.sectionApplies "21.4.0.1" ∧
    (lowerWouldBeControlledByUpperAssumingIndependentUpper ∧ (claimantIsUpper ∨ claimantControlsUpper))

/-- Section 21.4.0.2. Captures first-tier and replacement-group routes. -/
def firstTierGroupControl (c : Context)
    (controlAssumingIndependentCorporateMembers claimantIsFirstTierGroup claimantIncludesMemberOrControllerForEach : Prop)
    : Prop :=
  c.sectionApplies "21.4.0.2" ∧
    (controlAssumingIndependentCorporateMembers ∧ (claimantIsFirstTierGroup ∨ claimantIncludesMemberOrControllerForEach))

/-- Section 21.4.0.3. Captures direct or indirect control reading for §§21.4.0.1–.2. -/
def expandedControlConstructionApplies (c : Context)
    (section21_25Circumstances : Prop)
    : Prop :=
  c.sectionApplies "21.4.0.3" ∧
    (section21_25Circumstances)

/-- Section 21.4.1. Captures immediate, absolute exercise deeming when statutory purpose verified. -/
def qualifyingRightTreatedAsExercised (c : Context)
    (acquiredSection20bRight statutoryMainPurpose : Prop)
    : Prop :=
  c.sectionApplies "21.4.1" ∧
    (acquiredSection20bRight ∧ statutoryMainPurpose)

/-- Section 21.4.1.1. Captures single-class share capital and participant-shareholder deeming. -/
def nonShareCorporationDeemedShares (c : Context)
    (corporationFormedWithoutShareCapital listedControlPurpose : Prop)
    : Prop :=
  c.sectionApplies "21.4.1.1" ∧
    (corporationFormedWithoutShareCapital ∧ listedControlPurpose)

/-- Section 21.4.2. Captures day-start rule and exceptions. -/
def corporateAcquisitionDeemedAtDayStart (c : Context)
    (controlAcquiredDuringDay smallBusinessOrCcpcStatusPurpose validFederal256_9ElectionAfterDecember19_2006 : Prop)
    : Prop :=
  c.sectionApplies "21.4.2" ∧
    (controlAcquiredDuringDay ∧ ¬ smallBusinessOrCcpcStatusPurpose ∧ ¬ validFederal256_9ElectionAfterDecember19_2006)

/-- Section 21.4.2.1. Captures definition. -/
def attributeTradingRestrictionDefined (c : Context)
    (restrictsTaxAttributeUse arisesFromEnumeratedProvision : Prop)
    : Prop :=
  c.sectionApplies "21.4.2.1" ∧
    (restrictsTaxAttributeUse ∧ arisesFromEnumeratedProvision)

/-- Section 21.4.2.2. Captures strict 75% threshold crossing and anti-avoidance conditions. -/
def valueThresholdCrossingTriggersControlRules (c : Context)
    (nowHeld nowTotal beforeHeld beforeTotal : Nat)
    (noControl mainReasonAvoidsSpecifiedProvision : Prop)
    : Prop :=
  c.sectionApplies "21.4.2.2" ∧
    (3 * nowTotal < 4 * nowHeld ∧ 4 * beforeHeld ≤ 3 * beforeTotal ∧ noControl ∧ mainReasonAvoidsSpecifiedProvision)

/-- Section 21.4.2.3. Captures acquisition timing for corporation and controlled corporations. -/
def attributeTradingControlAcquisitionDeemed (c : Context)
    (section21_4_2_2Met atSpecifiedTime : Prop)
    : Prop :=
  c.sectionApplies "21.4.2.3" ∧
    (section21_4_2_2Met ∧ atSpecifiedTime)

/-- Section 21.4.2.4. Captures disregard under paragraph a. -/
def thresholdAvoidanceTransactionsDisregarded (c : Context)
    (oneReasonForSeriesEventsIsToAvoidExceeding75Percent : Prop)
    : Prop :=
  c.sectionApplies "21.4.2.4" ∧
    (oneReasonForSeriesEventsIsToAvoidExceeding75Percent)

/-- Section 21.4.2.5. Captures both statutory valuation assumptions. -/
def nilValueAssumedIncomeAndNetAssets (c : Context)
    (nilShareValue usedFor21_4_2_2To4 : Prop)
    (netAssetsDollars incomeDollars : Nat)
    : Prop :=
  c.sectionApplies "21.4.2.5" ∧
    (nilShareValue ∧ usedFor21_4_2_2To4 ∧ netAssetsDollars = 100000 ∧ incomeDollars = 100000)

/-- Section 21.4.2.6. Captures deemed application as if other corporation control acquired then. -/
def attributeTradingRestrictionsExtendToOtherCorporation (c : Context)
    (corporateControlAcquiredInTransactionOrSeries mainReasonAvoidsSpecifiedProvisionForOtherCorporation : Prop)
    : Prop :=
  c.sectionApplies "21.4.2.6" ∧
    (corporateControlAcquiredInTransactionOrSeries ∧ mainReasonAvoidsSpecifiedProvisionForOtherCorporation)

/-- Section 21.4.3. Captures characterization for listed purposes. -/
def foreignDividendDeemedInterest (c : Context)
    (afterJune18_1987 foreignPayer noActualOrHypotheticalSubstantialInterest hypotheticalDeductionPrecluded section21_4_3_1Excluded : Prop)
    : Prop :=
  c.sectionApplies "21.4.3" ∧
    (afterJune18_1987 ∧ foreignPayer ∧ noActualOrHypotheticalSubstantialInterest ∧ hypotheticalDeductionPrecluded ∧ ¬ section21_4_3_1Excluded)

/-- Section 21.4.3.1. Captures exclusion for qualifying portion. -/
def dividendExcludedFromInterestDeeming (c : Context)
    (hypotheticallyWithin257jiiAbsentForeignAffiliateStatus : Prop)
    : Prop :=
  c.sectionApplies "21.4.3.1" ∧
    (hypotheticallyWithin257jiiAbsentForeignAffiliateStatus)

/-- Section 21.4.4. Captures chapter gateway and elector status. -/
def electionCoordinationChapterApplies (c : Context)
    (particularProvisionRefersToChapter federalOrQuebecElection : Prop)
    : Prop :=
  c.sectionApplies "21.4.4" ∧
    (particularProvisionRefersToChapter ∧ federalOrQuebecElection)

/-- Section 21.4.5. Captures actual date for specified Québec purposes. -/
def actualAmendmentDateControls (c : Context)
    (preDecember20_2006ElectionOrDeadline federalReliefProvisionApplies electionMadeOrAmended : Prop)
    : Prop :=
  c.sectionApplies "21.4.5" ∧
    (preDecember20_2006ElectionOrDeadline ∧ federalReliefProvisionApplies ∧ electionMadeOrAmended)

/-- Section 21.4.6. Captures later of 30 days and filing deadline on serial days. -/
def federalElectionNoticeTimely (c : Context)
    (qualifyingFederalElectionAfterDecember19_2006 liabilityException : Prop)
    (electionDay filingDueDay actualNoticeDay : Nat)
    : Prop :=
  c.sectionApplies "21.4.6" ∧
    (qualifyingFederalElectionAfterDecember19_2006 ∧ ¬ liabilityException ∧ actualNoticeDay ≤ max (electionDay + 30) filingDueDay)

/-- Section 21.4.6.1. Captures late-emerging notification trigger. -/
def firstLiabilityElectionNotificationRequired (c : Context)
    (qualifyingElectionAfterDecember19_2006 excludedElection noOriginalTaxLiability inForceInFirstLaterLiabilityYear : Prop)
    : Prop :=
  c.sectionApplies "21.4.6.1" ∧
    (qualifyingElectionAfterDecember19_2006 ∧ ¬ excludedElection ∧ noOriginalTaxLiability ∧ inForceInFirstLaterLiabilityYear)

/-- Section 21.4.7. Captures per-day amount and cap. -/
def omissionPenaltyDollars (c : Context)
    (noncomplianceWith21_4_6Or6_1 : Prop)
    (daysOmission penalty : Nat)
    : Prop :=
  c.sectionApplies "21.4.7" ∧
    (noncomplianceWith21_4_6Or6_1 ∧ penalty = min 2500 (25 * daysOmission))

/-- Section 21.4.8. Captures penalty formula. -/
def federalElectionReliefPenaltyDollars (c : Context)
    (federal220_3_2ReliefApplies : Prop)
    (completeMonths penalty : Nat)
    : Prop :=
  c.sectionApplies "21.4.8" ∧
    (federal220_3_2ReliefApplies ∧ penalty = min 5000 (100 * completeMonths))

/-- Section 21.4.9. Captures prior-version continuity subject to referenced exceptions. -/
def olderQuebecElectionKeepsPriorRules (c : Context)
    (validQuebecElectionBeforeDecember20_2006 laterValidFederalElectionOnSameSubject otherException : Prop)
    : Prop :=
  c.sectionApplies "21.4.9" ∧
    (validQuebecElectionBeforeDecember20_2006 ∧ ¬ laterValidFederalElectionOnSameSubject ∧ ¬ otherException)

/-- Section 21.4.10. Captures penalty formula for Minister-granted relief. -/
def federalElectionMinisterialReliefPenalty (c : Context)
    (ministerGrantedApplicationUnderParagraphB : Prop)
    (completeMonths penalty : Nat)
    : Prop :=
  c.sectionApplies "21.4.10" ∧
    (ministerGrantedApplicationUnderParagraphB ∧ penalty = min 5000 (100 * completeMonths))

/-- Section 21.4.11. Captures penalty formula for granted application. -/
def quebecElectionMinisterialReliefPenalty (c : Context)
    (ministerGrantedApplicationUnderFirstParagraphA : Prop)
    (completeMonths penalty : Nat)
    : Prop :=
  c.sectionApplies "21.4.11" ∧
    (ministerGrantedApplicationUnderFirstParagraphA ∧ penalty = min 5000 (100 * completeMonths))

/-- Section 21.4.12. Captures Minister’s determination and notice authority. -/
def partnershipPenaltyAssessmentPermitted (c : Context)
    (partnershipOwesPenaltyUnderChapter : Prop)
    : Prop :=
  c.sectionApplies "21.4.12" ∧
    (partnershipOwesPenaltyUnderChapter)

/-- Section 21.4.13. Captures aggregate cap for a particular election. -/
def combinedElectionPenaltyWithinCap (c : Context)
    (totalPenalty greatestOtherwiseApplicableSinglePenalty : Nat)
    : Prop :=
  c.sectionApplies "21.4.13" ∧
    (totalPenalty ≤ greatestOtherwiseApplicableSinglePenalty)

/-- Section 21.4.14. Captures consequential assessments despite §§1010–1011. -/
def electionConsequentialAssessmentRequired (c : Context)
    (specifiedElectionOrProvisionApplication assessmentNecessaryToAccountForEffect : Prop)
    : Prop :=
  c.sectionApplies "21.4.14" ∧
    (specifiedElectionOrProvisionApplication ∧ assessmentNecessaryToAccountForEffect)

/-- Section 21.4.15. Captures election construction for listed acts including rescission and certain arrangements. -/
def coveredOperationTreatedAsElection (c : Context)
    (provisionRefersToChapter listedOperation : Prop)
    : Prop :=
  c.sectionApplies "21.4.15" ∧
    (provisionRefersToChapter ∧ listedOperation)

/-- Section 21.4.16. Captures chapter definition. -/
def canadianCurrencyYear (c : Context)
    (year firstFunctionalCurrencyYear : Nat)
    : Prop :=
  c.sectionApplies "21.4.16" ∧
    (year < firstFunctionalCurrencyYear)

/-- Section 21.4.17. Captures spot conversion to Canadian currency on origin day. -/
def defaultForeignAmountUsesOriginDayRate (c : Context)
    (foreignAmountRelevantForQuebecTaxResults statutoryException : Prop)
    (originDay rateDay : Nat)
    : Prop :=
  c.sectionApplies "21.4.17" ∧
    (foreignAmountRelevantForQuebecTaxResults ∧ ¬ statutoryException ∧ originDay = rateDay)

/-- Section 21.4.18. Captures Québec gateway via federal result. -/
def functionalCurrencyRulesApply (c : Context)
    (federal261_5AppliesBecauseOfFederal261_3 : Prop)
    : Prop :=
  c.sectionApplies "21.4.18" ∧
    (federal261_5AppliesBecauseOfFederal261_3)

/-- Section 21.4.19. Captures paragraph b. -/
def statutoryDollarReferenceUsesFirstDayRate (c : Context)
    (functionalCurrencyRulesApply referenceToSpecifiedCanadianDollarAmount penaltyOrFine contraryContext : Prop)
    (firstDay rateDay : Nat)
    : Prop :=
  c.sectionApplies "21.4.19" ∧
    (functionalCurrencyRulesApply ∧ referenceToSpecifiedCanadianDollarAmount ∧ ¬ penaltyOrFine ∧ ¬ contraryContext ∧ rateDay = firstDay)

/-- Section 21.4.20. Captures initial partnership fiscal period. -/
def partnershipFirstFunctionalPeriodGate (c : Context)
    (taxpayerFunctionalOrReversionaryYear earliestQualifyingPeriod taxpayerMemberDuringPeriod : Prop)
    (periodStart firstTaxpayerFunctionalYearStart : Nat)
    : Prop :=
  c.sectionApplies "21.4.20" ∧
    (taxpayerFunctionalOrReversionaryYear ∧ earliestQualifyingPeriod ∧ taxpayerMemberDuringPeriod ∧ 20071213 < periodStart ∧ firstTaxpayerFunctionalYearStart ≤ periodStart)

/-- Section 21.4.21. Routes determination to regulations under §579 accounting for federal §261(6.1). -/
def foreignAffiliateIncomeCurrencyRuleApplies (c : Context)
    (functionalOrReversionaryYear foreignAffiliateIncome : Prop)
    : Prop :=
  c.sectionApplies "21.4.21" ∧
    (functionalOrReversionaryYear ∧ foreignAffiliateIncome)

/-- Section 21.4.22. Captures conversion to elected functional currency. -/
def eligibleCarryoverCurrencyRateDay (c : Context)
    (functionalCurrencyYear enumeratedAmount : Prop)
    (lastCanadianYearEnd rateDay : Nat)
    : Prop :=
  c.sectionApplies "21.4.22" ∧
    (functionalCurrencyYear ∧ enumeratedAmount ∧ rateDay = lastCanadianYearEnd)

/-- Section 21.4.23. Captures issue and opening principal rate date for other-currency debt. -/
def preTransitionDebtConversionRateDay (c : Context)
    (functionalCurrencyYear preTransitionDebt denominatedInElectedCurrency : Prop)
    (lastCanadianYearEnd rateDay : Nat)
    : Prop :=
  c.sectionApplies "21.4.23" ∧
    (functionalCurrencyYear ∧ preTransitionDebt ∧ ¬ denominatedInElectedCurrency ∧ rateDay = lastCanadianYearEnd)

/-- Section 21.4.24. Captures issue immediately before first functional currency year for listed purposes only. -/
def preTransitionDebtIssueTimeDeemed (c : Context)
    (preTransitionDebt otherCurrency functionalCurrencyYear coveredFluctuationExcluding21_4_25 section485_3_1_lPurpose : Prop)
    : Prop :=
  c.sectionApplies "21.4.24" ∧
    (preTransitionDebt ∧ otherCurrency ∧ functionalCurrencyYear ∧ (coveredFluctuationExcluding21_4_25 ∨ section485_3_1_lPurpose))

/-- Section 21.4.25. Captures exact proportional formula. -/
def deemedDebtPaymentCurrencyResult (c : Context)
    (qualifyingPaymentInFunctionalOrReversionaryYear : Prop)
    (convertedHypotheticalResult paymentPrincipal openingPrincipal deemedResult : Int)
    : Prop :=
  c.sectionApplies "21.4.25" ∧
    (qualifyingPaymentInFunctionalOrReversionaryYear ∧ 0 < openingPrincipal ∧ deemedResult * openingPrincipal = convertedHypotheticalResult * paymentPrincipal)

/-- Section 11.1.1(a)(ii). Compare verified cost amounts at every point in the year. -/
def shippingHoldingCostThresholdThroughout (c : Context) (inYear : Nat → Prop)
    (holdsEligibleInterest : Nat → Prop) (eligibleInterestAndDebtCost allPropertyCost : Nat → Nat) :
    Prop :=
  c.sectionApplies "11.1.1" ∧ ∀ time, inYear time →
    holdsEligibleInterest time ∧ allPropertyCost time ≤ 2 * eligibleInterestAndDebtCost time

/-- Section 11.1.1.4(b)–(c). Relevant beneficiary or member interest value. -/
def eligibleTrustOrPartnershipShippingInterest (c : Context) (qualifyingInterestType : Prop)
    (interestValue allInterestValue : Nat) : Prop :=
  c.sectionApplies "11.1.1.4" ∧ qualifyingInterestType ∧ allInterestValue ≤ 4 * interestValue

/-- Section 19(2). Relatedness to the same corporation for subsection 1 and section 18. -/
def corporationsRelatedThroughSameCorporation (c : Context)
    (purposeOfSubsection19_1OrSection18 bothRelatedToSameCorporationUnder19_1 : Prop) : Prop :=
  c.sectionApplies "19" ∧ purposeOfSubsection19_1OrSection18 ∧
    bothRelatedToSameCorporationUnder19_1

/-- Section 21.4.6. The Québec notice includes every document sent federally in connection
with the election. Apply only after verifying the original liability exception. -/
def federalElectionNoticePackageComplies (c : Context)
    (noticeRequired written copiesOfEveryFederalDocumentIncluded : Prop) : Prop :=
  c.sectionApplies "21.4.6" ∧
    (noticeRequired → written ∧ copiesOfEveryFederalDocumentIncluded)

end QuebecLaw.TaxationAct.Provisions091To180
