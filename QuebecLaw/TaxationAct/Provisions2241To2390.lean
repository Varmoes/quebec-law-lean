import Std

namespace QuebecLaw.TaxationAct.Provisions2241To2390

/-- I-3, s. 540.2. Models scope of the foreign-share exchange rule. -/
def foreignShareExchangeScope (verifiedApplicableVersion : Prop)
    (coveredExchange section540OrFederalException : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredExchange ∧ ¬ section540OrFederalException)

/-- I-3, s. 540.3. Models the no-inclusion basis rule for qualifying exchanged and replacement shares. -/
def foreignShareExchangeBasisContinuation (verifiedApplicableVersion : Prop)
    (noGainOrLossPortionIncluded : Prop) (priorBasis deemedProceeds replacementCost : Nat) : Prop :=
  verifiedApplicableVersion ∧ (noGainOrLossPortionIncluded → deemedProceeds = priorBasis ∧ replacementCost = priorBasis)

/-- I-3, s. 540.4. Models continuation of corresponding taxable status during the verified statutory period. -/
def foreignShareReplacementTaxableWindow (verifiedApplicableVersion : Prop)
    (oldShareTaxable replacementTaxable : Prop) (monthsFromExchange : Nat) : Prop :=
  verifiedApplicableVersion ∧ (oldShareTaxable ∧ monthsFromExchange ≤ 60 → replacementTaxable)

/-- I-3, s. 540.4.1. Models gateway to special new-share attribution. -/
def foreignCorporationNewShareAttributionScope (verifiedApplicableVersion : Prop)
    (foreignCorporationIssuesNewShares qualifyingExchange : Prop) : Prop :=
  verifiedApplicableVersion ∧ (foreignCorporationIssuesNewShares ∧ qualifyingExchange)

/-- I-3, s. 540.5. Models historical pre-2013 scope gate. -/
def siftWindUpUnitDispositionWindow (verifiedApplicableVersion : Prop)
    (siftWindUpInvestmentDisposed : Prop) (date : Nat) : Prop :=
  verifiedApplicableVersion ∧ (siftWindUpInvestmentDisposed ∧ date < 20130101)

/-- I-3, s. 540.6. Models the rule’s transaction and consideration context. -/
def siftWindUpShareExchangeScope (verifiedApplicableVersion : Prop)
    (dispositionWithin540point5 qualifyingExchangeConsideration : Prop) : Prop :=
  verifiedApplicableVersion ∧ (dispositionWithin540point5 ∧ qualifyingExchangeConsideration)

/-- I-3, s. 541. Models scope and date threshold. -/
def capitalReorganizationDispositionScope (verifiedApplicableVersion : Prop)
    (reorganizationOfCapital disposedCapitalPropertyToCorporation : Prop) (date : Nat) : Prop :=
  verifiedApplicableVersion ∧ (reorganizationOfCapital ∧ disposedCapitalPropertyToCorporation ∧ 19740506 < date)

/-- I-3, s. 542. Models separate categorization for determining cost. -/
def capitalReorganizationConsiderationSplit (verifiedApplicableVersion : Prop)
    (coveredSection541Disposition distinguishesNonShareFromShareConsideration : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredSection541Disposition → distinguishesNonShareFromShareConsideration)

/-- I-3, s. 543. Models deemed proceeds from the statutory aggregate of consideration costs. -/
def capitalReorganizationDeemedProceeds (verifiedApplicableVersion : Prop)
    (totalConsiderationCost proceeds : Nat) : Prop :=
  verifiedApplicableVersion ∧ (proceeds = totalConsiderationCost)

/-- I-3, s. 543.1. Models one value threshold for the override. -/
def capitalReorganizationValueExcessScope (verifiedApplicableVersion : Prop)
    (fairValueShares considerationValue : Nat) : Prop :=
  verifiedApplicableVersion ∧ (considerationValue < fairValueShares)

/-- I-3, s. 543.2. Models scope of mandated share-basis adjustment. -/
def reorganizationShareBasisAdjustmentScope (verifiedApplicableVersion : Prop)
    (shareReceivableOnSection541Disposition adjustedUnderRule : Prop) : Prop :=
  verifiedApplicableVersion ∧ (shareReceivableOnSection541Disposition → adjustedUnderRule)

/-- I-3, s. 544. Models qualifying entity and property/liability continuity elements. -/
def amalgamationPropertyAndLiabilityContinuity (verifiedApplicableVersion : Prop)
    (qualifyingCanadianCorporationsMerge allNonexcludedPropertyAndLiabilitiesTransfer : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingCanadianCorporationsMerge ∧ allNonexcludedPropertyAndLiabilitiesTransfer)

/-- I-3, s. 544.1. Models SIFT status deeming. -/
def siftStatusOnAmalgamation (verifiedApplicableVersion : Prop)
    (amalgamation predecessorSiftWindUp successorSiftWindUp : Prop) : Prop :=
  verifiedApplicableVersion ∧ (amalgamation ∧ predecessorSiftWindUp → successorSiftWindUp)

/-- I-3, s. 545. Models scope of the inclusion obligation. -/
def amalgamatedCorporationIncomeInclusionScope (verifiedApplicableVersion : Prop)
    (newCorporationFromAmalgamation qualifyingPredecessorAmounts : Prop) : Prop :=
  verifiedApplicableVersion ∧ (newCorporationFromAmalgamation ∧ qualifyingPredecessorAmounts)

/-- I-3, s. 546. Models required use of statutory valuation methods. -/
def amalgamationAssetLiabilityTaxValues (verifiedApplicableVersion : Prop)
    (amalgamation valuationsUseAppointedMethods : Prop) : Prop :=
  verifiedApplicableVersion ∧ (amalgamation → valuationsUseAppointedMethods)

/-- I-3, s. 546.1. Models the two cash-method gates. -/
def cashFarmingInventoryAmalgamationScope (verifiedApplicableVersion : Prop)
    (predecessorCashFarmingLastYear successorCashFarming : Prop) : Prop :=
  verifiedApplicableVersion ∧ (predecessorCashFarmingLastYear ∧ successorCashFarming)

/-- I-3, s. 547.1. Models scope for loss and expense determination. -/
def amalgamationLossSuccessionScope (verifiedApplicableVersion : Prop)
    (coveredAmalgamation relevantLossOrExpenseClass : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredAmalgamation ∧ relevantLossOrExpenseClass)

/-- I-3, s. 548. Models employment status continuity. -/
def amalgamationEmployeeContinuity (verifiedApplicableVersion : Prop)
    (employeeOrFormerEmployeeOfPredecessor treatedCorrespondinglyForSection34 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (employeeOrFormerEmployeeOfPredecessor → treatedCorrespondinglyForSection34)

/-- I-3, s. 549. Models general corporate continuation. -/
def amalgamationCorporateContinuation (verifiedApplicableVersion : Prop)
    (newCorporationFromAmalgamation contraryChapterOrRegulation corporateExistenceContinued : Prop) : Prop :=
  verifiedApplicableVersion ∧ (newCorporationFromAmalgamation ∧ ¬ contraryChapterOrRegulation → corporateExistenceContinued)

/-- I-3, s. 550. Models account and actor scope. -/
def amalgamatedDividendAccountsScope (verifiedApplicableVersion : Prop)
    (newCorporation capitalDividendOrCapitalGainsDividendAccount : Prop) : Prop :=
  verifiedApplicableVersion ∧ (newCorporation ∧ capitalDividendOrCapitalGainsDividendAccount)

/-- I-3, s. 550.0.1. Models qualification for special treatment. -/
def financialCooperativeAmalgamationDepositScope (verifiedApplicableVersion : Prop)
    (amalgamationGovernedByC67point3Section689 coveredInvestmentDeposit : Prop) : Prop :=
  verifiedApplicableVersion ∧ (amalgamationGovernedByC67point3Section689 ∧ coveredInvestmentDeposit)

/-- I-3, s. 550.3. Models date and new share for the specified provisions. -/
def historicalNewShareAmalgamationScope (verifiedApplicableVersion : Prop)
    (newCorporateShareIssuedOnAmalgamation : Prop) (date : Nat) : Prop :=
  verifiedApplicableVersion ∧ (newCorporateShareIssuedOnAmalgamation ∧ 19781116 < date)

/-- I-3, s. 550.4. Models date and debt gateways. -/
def historicalAmalgamationDebtScope (verifiedApplicableVersion : Prop)
    (newCorporationDebtFollowingAmalgamation : Prop) (date : Nat) : Prop :=
  verifiedApplicableVersion ∧ (newCorporationDebtFollowingAmalgamation ∧ 19781116 < date)

/-- I-3, s. 550.5. Models transaction and date gateway. -/
def newShareHistoricalAmalgamationOrMerger (verifiedApplicableVersion : Prop)
    (newShareIssuedFollowingMergerOrAmalgamation : Prop) (date : Nat) : Prop :=
  verifiedApplicableVersion ∧ (newShareIssuedFollowingMergerOrAmalgamation ∧ 19861127 < date)

/-- I-3, s. 550.6. Models date and listed-right gate. -/
def listedRightHistoricalMergerScope (verifiedApplicableVersion : Prop)
    (listedRightFollowingMergerOrAmalgamation : Prop) (date : Nat) : Prop :=
  verifiedApplicableVersion ∧ (listedRightFollowingMergerOrAmalgamation ∧ 19870618 < date)

/-- I-3, s. 550.7. Models predecessor gateway. -/
def developmentCorporationAmalgamationScope (verifiedApplicableVersion : Prop)
    (amalgamation allPredecessorsMeetVerifiedDevelopmentOrInactiveCondition : Prop) : Prop :=
  verifiedApplicableVersion ∧ (amalgamation ∧ allPredecessorsMeetVerifiedDevelopmentOrInactiveCondition)

/-- I-3, s. 550.8. Models transitional listing status before first ending event. -/
def successorShareDeemedListedScope (verifiedApplicableVersion : Prop)
    (verifiedSuccessorShare belowFirstEndingTime deemedListed : Prop) : Prop :=
  verifiedApplicableVersion ∧ (verifiedSuccessorShare ∧ belowFirstEndingTime → deemedListed)

/-- I-3, s. 550.9. Models parent-subsidiary gateway. -/
def whollyOwnedAmalgamationScope (verifiedApplicableVersion : Prop)
    (parentAmalgamates eachOtherCorporationWhollyOwnedSubsidiary : Prop) : Prop :=
  verifiedApplicableVersion ∧ (parentAmalgamates ∧ eachOtherCorporationWhollyOwnedSubsidiary)

/-- I-3, s. 551. Models ownership and property categories. -/
def amalgamationCapitalPropertyScope (verifiedApplicableVersion : Prop)
    (ownedImmediatelyBeforeAmalgamation coveredShareOptionOrDebtCapitalProperty : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ownedImmediatelyBeforeAmalgamation ∧ coveredShareOptionOrDebtCapitalProperty)

/-- I-3, s. 552. Models deemed proceeds for a verified section 551 taxpayer. -/
def amalgamationDisposalBasisProceeds (verifiedApplicableVersion : Prop)
    (oldAdjustedCostBase proceeds : Nat) : Prop :=
  verifiedApplicableVersion ∧ (proceeds = oldAdjustedCostBase)

/-- I-3, s. 553. Models ordinary replacement cost continuity. -/
def amalgamationReplacementCost (verifiedApplicableVersion : Prop)
    (section552Proceeds replacementCost : Nat) : Prop :=
  verifiedApplicableVersion ∧ (replacementCost = section552Proceeds)

/-- I-3, s. 553.1. Models threshold to consider the basis override. -/
def amalgamationShareFairValueOverrideScope (verifiedApplicableVersion : Prop)
    (qualifyingShareValueExcess : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingShareValueExcess)

/-- I-3, s. 553.2. Models property forms and cost gateway. -/
def amalgamationReceiptOptionDebtScope (verifiedApplicableVersion : Prop)
    (considerationIsQualifyingOptionOrDebt statutoryCostDetermination : Prop) : Prop :=
  verifiedApplicableVersion ∧ (considerationIsQualifyingOptionOrDebt ∧ statutoryCostDetermination)

/-- I-3, s. 554. Models taxable status continuation for the verified period. -/
def amalgamationReplacementTaxableWindow (verifiedApplicableVersion : Prop)
    (oldTaxableShareOrOption taxableReplacement : Prop) (monthsAfter : Nat) : Prop :=
  verifiedApplicableVersion ∧ (oldTaxableShareOrOption ∧ monthsAfter ≤ 60 → taxableReplacement)

/-- I-3, s. 555. Models threshold for applying foreign merger treatment. -/
def foreignMergerTaxRulesScope (verifiedApplicableVersion : Prop)
    (foreignMerger federalRuleException : Prop) : Prop :=
  verifiedApplicableVersion ∧ (foreignMerger ∧ ¬ federalRuleException)

/-- I-3, s. 555.0.1. Models nonresidence threshold for the definition. -/
def foreignMergerNonresidentPredecessors (verifiedApplicableVersion : Prop)
    (mergerOrCombination eachNonresidentImmediatelyBefore : Prop) : Prop :=
  verifiedApplicableVersion ∧ (mergerOrCombination ∧ eachNonresidentImmediatelyBefore)

/-- I-3, s. 555.0.2. Models one gate in special foreign merger definition rules. -/
def foreignMergerWindingUpExclusionScope (verifiedApplicableVersion : Prop)
    (mergerOrCombination notResultOfSpecifiedWindingUpDistribution : Prop) : Prop :=
  verifiedApplicableVersion ∧ (mergerOrCombination ∧ notResultOfSpecifiedWindingUpDistribution)

/-- I-3, s. 555.0.3. Models explicit disapplication for an eligible share. -/
def foreignMergerShareException (verifiedApplicableVersion : Prop)
    (verifiedForeignMergerException section555Applies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (verifiedForeignMergerException → ¬ section555Applies)

/-- I-3, s. 555.0.4. Models one qualifying cross-border merger gateway. -/
def foreignCorporateMergerDispositionScope (verifiedApplicableVersion : Prop)
    (mergerOfMultipleForeignCorporations participatingCorporationDisposesAsSpecified : Prop) : Prop :=
  verifiedApplicableVersion ∧ (mergerOfMultipleForeignCorporations ∧ participatingCorporationDisposesAsSpecified)

/-- I-3, s. 555.1. Models ordinary merger and control gate. -/
def controlledCanadianMergerScope (verifiedApplicableVersion : Prop)
    (multipleTaxableCanadianCorporationsMerge immediatelyControlledByTaxableCanadianCorporation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (multipleTaxableCanadianCorporationsMerge ∧ immediatelyControlledByTaxableCanadianCorporation)

/-- I-3, s. 555.2. Models scope of parent-share deeming. -/
def mergerParentShareTreatmentScope (verifiedApplicableVersion : Prop)
    (shareOfParticularCorporation inSpecifiedApplication : Prop) : Prop :=
  verifiedApplicableVersion ∧ (shareOfParticularCorporation ∧ inSpecifiedApplication)

/-- I-3, s. 555.2.1. Models consideration and purpose gateway. -/
def mergerSharesForPredecessorShares (verifiedApplicableVersion : Prop)
    (parentShareIssuedForDispositionOfPredecessorShare applicable550point3Or550point5 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (parentShareIssuedForDispositionOfPredecessorShare ∧ applicable550point3Or550point5)

/-- I-3, s. 555.2.2. Models the listed acquisition-right entry condition. -/
def listedRightMergerDeemingScope (verifiedApplicableVersion : Prop)
    (listedRightToAcquireParticularCorporationShare : Prop) : Prop :=
  verifiedApplicableVersion ∧ (listedRightToAcquireParticularCorporationShare)

/-- I-3, s. 555.2.2.1. Models the share-exchange gateway for section 550.7. -/
def developmentMergerParentShareScope (verifiedApplicableVersion : Prop)
    (particularCorporationIssuesShareForCoveredShare : Prop) : Prop :=
  verifiedApplicableVersion ∧ (particularCorporationIssuesShareForCoveredShare)

/-- I-3, s. 555.2.3. Models replacement of corporate reference for a right to acquire shares. -/
def mergerOptionReferencesReadAsParent (verifiedApplicableVersion : Prop)
    (applyingListedSectionsToMergerRight readsNewAsParticularCorporation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (applyingListedSectionsToMergerRight → readsNewAsParticularCorporation)

/-- I-3, s. 555.2.4. Models scope of the listed-share read-in. -/
def applyShareListingReferencesInMerger (verifiedApplicableVersion : Prop)
    (mergerUnderSpecialDivision applyingSection550point8 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (mergerUnderSpecialDivision ∧ applyingSection550point8)

/-- I-3, s. 555.3. Models the use of the statutory aggregate in place of ordinary cost. -/
def parentMergerShareAggregateCostScope (verifiedApplicableVersion : Prop)
    (sharesOfNewCorporationHeldByParticularCorporation usesStatutoryAggregate : Prop) : Prop :=
  verifiedApplicableVersion ∧ (sharesOfNewCorporationHeldByParticularCorporation → usesStatutoryAggregate)

/-- I-3, s. 555.4. Models where the allocation is made. -/
def mergerClassAmountsDeterminedInReturn (verifiedApplicableVersion : Prop)
    (particularCorporation allocatesStatutoryAmountInMergerYearReturn : Prop) : Prop :=
  verifiedApplicableVersion ∧ (particularCorporation → allocatesStatutoryAmountInMergerYearReturn)

/-- I-3, s. 556. Models threshold for each issued class using verified ownership percentage. -/
def ordinaryParentSubsidiaryWindUpShareThreshold (verifiedApplicableVersion : Prop)
    (taxableCanadianCorporations minorityArmLength : Prop) (parentSharePercent date : Nat) : Prop :=
  verifiedApplicableVersion ∧ (taxableCanadianCorporations ∧ minorityArmLength ∧ 90 ≤ parentSharePercent ∧ 19740506 < date)

/-- I-3, s. 557. Models scope of ordinary property disposal rule. -/
def windUpDistributedNonPartnershipPropertyScope (verifiedApplicableVersion : Prop)
    (propertyDistributedOnWindingUp partnershipInterest : Prop) : Prop :=
  verifiedApplicableVersion ∧ (propertyDistributedOnWindingUp ∧ ¬ partnershipInterest)

/-- I-3, s. 558. Models outer max and inner min for computed statutory inputs. -/
def windUpParentShareDispositionProceedsFormula (verifiedApplicableVersion : Prop)
    (minimumBranchA minimumBranchB alternativeBase proceeds : Nat) : Prop :=
  verifiedApplicableVersion ∧ (proceeds = max (min minimumBranchA minimumBranchB) alternativeBase)

/-- I-3, s. 559. Models entry to the special cost computation. -/
def windUpCapitalPropertyBumpScope (verifiedApplicableVersion : Prop)
    (parentReceivesCoveredCapitalProperty exceptionApplies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (parentReceivesCoveredCapitalProperty ∧ ¬ exceptionApplies)

/-- I-3, s. 560. Models the lesser-of rule with verified inputs. -/
def windUpCapitalCostBumpCeiling (verifiedApplicableVersion : Prop)
    (verifiedStatutoryCapA verifiedStatutoryCapB addition : Nat) : Prop :=
  verifiedApplicableVersion ∧ (addition = min verifiedStatutoryCapA verifiedStatutoryCapB)

/-- I-3, s. 560.1. Models the gateway to relationship deeming. -/
def nonArmLengthWindUpRelationshipScope (verifiedApplicableVersion : Prop)
    (parentAndPersonNonArmLengthBeforeWindUp : Prop) : Prop :=
  verifiedApplicableVersion ∧ (parentAndPersonNonArmLengthBeforeWindUp)

/-- I-3, s. 560.1.1. Models the parent category. -/
def parentIsSpecifiedPerson (verifiedApplicableVersion : Prop)
    (personIsParent specifiedPerson : Prop) : Prop :=
  verifiedApplicableVersion ∧ (personIsParent → specifiedPerson)

/-- I-3, s. 560.1.2. Models substitution gateway. -/
def substitutePropertyWindUpScope (verifiedApplicableVersion : Prop)
    (acquiredInSubstitutionForParticularProperty : Prop) : Prop :=
  verifiedApplicableVersion ∧ (acquiredInSubstitutionForParticularProperty)

/-- I-3, s. 560.1.2.0.1. Models affected property for value determination. -/
def windUpPartnershipInterestValueScope (verifiedApplicableVersion : Prop)
    (particularCapitalPropertyIsSubsidiaryPartnershipInterest : Prop) : Prop :=
  verifiedApplicableVersion ∧ (particularCapitalPropertyIsSubsidiaryPartnershipInterest)

/-- I-3, s. 560.1.2.1. Models type and verified definitional gates. -/
def specifiedCapitalShareClassScope (verifiedApplicableVersion : Prop)
    (classOfCapitalStock satisfiesOtherStatutoryConditions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (classOfCapitalStock ∧ satisfiesOtherStatutoryConditions)

/-- I-3, s. 560.1.3. Models one specified-property route. -/
def specifiedPropertyParentShareScope (verifiedApplicableVersion : Prop)
    (shareOfParent considerationForCoveredAcquisition : Prop) : Prop :=
  verifiedApplicableVersion ∧ (shareOfParent ∧ considerationForCoveredAcquisition)

/-- I-3, s. 560.1.4. Models the transaction trigger for the special control rule. -/
def controlThroughArticlesOfArrangementScope (verifiedApplicableVersion : Prop)
    (acquiredControlThroughArticlesOfArrangement : Prop) : Prop :=
  verifiedApplicableVersion ∧ (acquiredControlThroughArticlesOfArrangement)

/-- I-3, s. 560.2. Models scope of special acquisition-time determination. -/
def subsidiaryLastControlTimeScope (verifiedApplicableVersion : Prop)
    (determinesLastAcquisitionOfControl conditionsOfSection560point2Met : Prop) : Prop :=
  verifiedApplicableVersion ∧ (determinesLastAcquisitionOfControl ∧ conditionsOfSection560point2Met)

/-- I-3, s. 560.2.1. Models the federal amendment trigger. -/
def federalDesignationAmendmentScope (verifiedApplicableVersion : Prop)
    (amendsDesignationUnderFederal88Subsection1point8C : Prop) : Prop :=
  verifiedApplicableVersion ∧ (amendsDesignationUnderFederal88Subsection1point8C)

/-- I-3, s. 561. Models the first group of exclusions. -/
def specifiedProvisionsExcludedFromSection556WindUp (verifiedApplicableVersion : Prop)
    (windUpUnder556 section505OrI4Sections36To41point2Apply : Prop) : Prop :=
  verifiedApplicableVersion ∧ (windUpUnder556 → ¬ section505OrI4Sections36To41point2Apply)

/-- I-3, s. 562. Models the following-year reinclusion exception. -/
def subsidiaryWindUpReserveNoReinclusion (verifiedApplicableVersion : Prop)
    (qualifyingReserveClaimedInDistributionYear requiredToReincludeFollowingYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingReserveClaimedInDistributionYear → ¬ requiredToReincludeFollowingYear)

/-- I-3, s. 563. Models which transaction and deduction are addressed. -/
def subsidiaryGiftYearParentDeductionScope (verifiedApplicableVersion : Prop)
    (giftBySubsidiary computesParentSection710Deduction : Prop) : Prop :=
  verifiedApplicableVersion ∧ (giftBySubsidiary ∧ computesParentSection710Deduction)

/-- I-3, s. 564. Models incorporation subject to wind-up provisions. -/
def incorporateWindUpAmalgamationRulesScope (verifiedApplicableVersion : Prop)
    (coveredWindUp appliedSpecifiedRulesSubjectToSpecialProvisions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredWindUp → appliedSpecifiedRulesSubjectToSpecialProvisions)

/-- I-3, s. 564.0.1. Models insurance and computation scope. -/
def insuranceSubsidiaryInvestmentIncomeScope (verifiedApplicableVersion : Prop)
    (subsidiaryIsInsuranceCorporation calculatesSpecifiedGrossInvestmentRevenuePortion : Prop) : Prop :=
  verifiedApplicableVersion ∧ (subsidiaryIsInsuranceCorporation ∧ calculatesSpecifiedGrossInvestmentRevenuePortion)

/-- I-3, s. 564.0.2. Models year-end timing for the specified calculation. -/
def subsidiaryInsuranceTaxYearEndDeeming (verifiedApplicableVersion : Prop)
    (computesUnderSection851point22point15 yearEndedImmediatelyBeforeDistribution : Prop) : Prop :=
  verifiedApplicableVersion ∧ (computesUnderSection851point22point15 → yearEndedImmediatelyBeforeDistribution)

/-- I-3, s. 564.1. Models entry to the special dividend and share rules. -/
def windUpDividendShareContinuityScope (verifiedApplicableVersion : Prop)
    (shareAcquiredFromSubsidiaryUnder556 appliesListedDividendSections : Prop) : Prop :=
  verifiedApplicableVersion ∧ (shareAcquiredFromSubsidiaryUnder556 ∧ appliesListedDividendSections)

/-- I-3, s. 564.2. Models temporal gateway for loss treatment. -/
def parentPostCommencementLossRuleScope (verifiedApplicableVersion : Prop)
    (coveredOrAnalogousWindUp parentYearCommencesAfterWindUp : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredOrAnalogousWindUp ∧ parentYearCommencesAfterWindUp)

/-- I-3, s. 564.3. Models prohibition on reusing deducted losses. -/
def onlyUnusedSubsidiaryLossQualified (verifiedApplicableVersion : Prop)
    (lossDeductedBySubsidiary parentRuleAppliesToSameLoss : Prop) : Prop :=
  verifiedApplicableVersion ∧ (lossDeductedBySubsidiary → ¬ parentRuleAppliesToSameLoss)

/-- I-3, s. 564.4. Models entry gates to the net capital loss restriction. -/
def controlAcquisitionNetCapitalLossScope (verifiedApplicableVersion : Prop)
    (section564point2Applies controlOfParentOrSubsidiaryAcquired : Prop) : Prop :=
  verifiedApplicableVersion ∧ (section564point2Applies ∧ controlOfParentOrSubsidiaryAcquired)

/-- I-3, s. 564.4.1. Models separate timing issue for control-related loss treatment. -/
def parentOrSubsidiaryControlChangeLossScope (verifiedApplicableVersion : Prop)
    (controlAcquisitionInSpecifiedTime section564point2Applies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (controlAcquisitionInSpecifiedTime ∧ section564point2Applies)

/-- I-3, s. 564.4.2. Models aggregation of both eligible business income categories. -/
def windUpRelatedBusinessIncomeAggregate (verifiedApplicableVersion : Prop)
    (qualifyingIncome : Prop) (primaryBusinessIncome similarBusinessIncome amount : Nat) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingIncome ∧ amount = primaryBusinessIncome + similarBusinessIncome)

/-- I-3, s. 564.4.3. Models threshold for multi-tier treatment. -/
def multiTierWindUpLossScope (verifiedApplicableVersion : Prop)
    (subsidiaryWasInSpecifiedPriorWindUp section564point2Applies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (subsidiaryWasInSpecifiedPriorWindUp ∧ section564point2Applies)

/-- I-3, s. 564.4.4. Models covered election subject matter. -/
def parentElectionForLossOrExpensePortion (verifiedApplicableVersion : Prop)
    (otherwiseDeemedLossOrRestrictedExpense coveredParentElection : Prop) : Prop :=
  verifiedApplicableVersion ∧ (otherwiseDeemedLossOrRestrictedExpense ∧ coveredParentElection)

/-- I-3, s. 564.4.5. Models business deeming for listed loss rules. -/
def adventureDeemedCarriedOnBusiness (verifiedApplicableVersion : Prop)
    (adventureInNatureOfTrade classifiedForListedWindUpLossRules : Prop) : Prop :=
  verifiedApplicableVersion ∧ (adventureInNatureOfTrade → classifiedForListedWindUpLossRules)

/-- I-3, s. 564.5. Models temporal and statutory context. -/
def laterFormedParentRuleScope (verifiedApplicableVersion : Prop)
    (parentFormedAfterSpecifiedTime applyingListedProvisions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (parentFormedAfterSpecifiedTime ∧ applyingListedProvisions)

/-- I-3, s. 565. Models the depreciable property transfer trigger. -/
def windUpDepreciablePropertyScope (verifiedApplicableVersion : Prop)
    (subsidiaryDistributesDepreciablePropertyToParent : Prop) : Prop :=
  verifiedApplicableVersion ∧ (subsidiaryDistributesDepreciablePropertyToParent)

/-- I-3, s. 565.1. Models statutory context of special wind-up treatment. -/
def resourcePropertyWindUpScope (verifiedApplicableVersion : Prop)
    (coveredWindUp appliesListedResourceProvisions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredWindUp ∧ appliesListedResourceProvisions)

/-- I-3, s. 565.2. Models cash farm and covered wind-up gateway. -/
def cashFarmWindUpScope (verifiedApplicableVersion : Prop)
    (cashMethodFarmingCorporation dissolvesUnderCoveredRules : Prop) : Prop :=
  verifiedApplicableVersion ∧ (cashMethodFarmingCorporation ∧ dissolvesUnderCoveredRules)

/-- I-3, s. 566. Models residual wind-up scope and date. -/
def otherCanadianCorporationWindUpScope (verifiedApplicableVersion : Prop)
    (canadianCorporation windingUpAfter1978 excludedSubsidiary : Prop) : Prop :=
  verifiedApplicableVersion ∧ (canadianCorporation ∧ windingUpAfter1978 ∧ ¬ excludedSubsidiary)

/-- I-3, s. 566.1. Models application of modified provision for relevant year. -/
def windUpTaxYearSection87UReading (verifiedApplicableVersion : Prop)
    (taxYearIncludesSection566Time appliesModified87U : Prop) : Prop :=
  verifiedApplicableVersion ∧ (taxYearIncludesSection566Time → appliesModified87U)

/-- I-3, s. 567. Models required valuation time for the accounts. -/
def residualWindUpDividendAccountsTime (verifiedApplicableVersion : Prop)
    (determinesRelevantDividendAccount assessedImmediatelyBeforeSection566Time : Prop) : Prop :=
  verifiedApplicableVersion ∧ (determinesRelevantDividendAccount → assessedImmediatelyBeforeSection566Time)

/-- I-3, s. 568. Models trigger and share class gateway. -/
def section505DeemedDividendShareScope (verifiedApplicableVersion : Prop)
    (corporationDeemedToPayDividendUnder505 dividendOnSharesOfClass : Prop) : Prop :=
  verifiedApplicableVersion ∧ (corporationDeemedToPayDividendUnder505 ∧ dividendOnSharesOfClass)

/-- I-3, s. 569. Models cross-border property distribution gateway. -/
def foreignAffiliateDistributedPropertyScope (verifiedApplicableVersion : Prop)
    (propertyReceivedFromForeignAffiliate coveredDistribution : Prop) : Prop :=
  verifiedApplicableVersion ∧ (propertyReceivedFromForeignAffiliate ∧ coveredDistribution)

/-- I-3, s. 569.0.0.1. Models entry to the qualifying liquidation definition. -/
def foreignAffiliateQualifyingLiquidationScope (verifiedApplicableVersion : Prop)
    (foreignAffiliateLiquidationAndDissolution otherQualifyingConditions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (foreignAffiliateLiquidationAndDissolution ∧ otherQualifyingConditions)

/-- I-3, s. 569.0.0.2. Models A−B from verified components. -/
def foreignAffiliateNetDistribution (verifiedApplicableVersion : Prop)
    (distributedPropertyCost assumedOrCancelledObligations netDistribution : Nat) : Prop :=
  verifiedApplicableVersion ∧ (netDistribution = distributedPropertyCost - assumedOrCancelledObligations)

/-- I-3, s. 569.0.0.3. Models scope trigger for section 569 liquidation rules. -/
def qualifyingForeignAffiliateLiquidationEffectScope (verifiedApplicableVersion : Prop)
    (qualifyingLiquidationOfDisposingAffiliate : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingLiquidationOfDisposingAffiliate)

/-- I-3, s. 569.0.0.4. Models scope of deemed disposing-affiliate transfer. -/
def foreignAffiliateDistributedPropertyDispositionScope (verifiedApplicableVersion : Prop)
    (coveredDistributedProperty qualifyingRule : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredDistributedProperty ∧ qualifyingRule)

/-- I-3, s. 569.0.1. Models principal gates to section 569.0.2. -/
def siftTrustDistributionEligibilityScope (verifiedApplicableVersion : Prop)
    (distributionByTrust siftTrustWindUpEvent eligibleTrustStatus : Prop) : Prop :=
  verifiedApplicableVersion ∧ (distributionByTrust ∧ siftTrustWindUpEvent ∧ eligibleTrustStatus)

/-- I-3, s. 569.0.2. Models the trigger for imported wind-up and merger rules. -/
def siftTrustDistributionIncorporation (verifiedApplicableVersion : Prop)
    (section569point0point1ConditionsMet appliesSpecifiedRules : Prop) : Prop :=
  verifiedApplicableVersion ∧ (section569point0point1ConditionsMet → appliesSpecifiedRules)

/-- I-3, s. 570. Models one defined concept. -/
def paidUpCapitalFromPrescribedRules (verifiedApplicableVersion : Prop)
    (computedAccordingToPrescribedRules qualifiesAsPaidUpCapital : Prop) : Prop :=
  verifiedApplicableVersion ∧ (computedAccordingToPrescribedRules → qualifiesAsPaidUpCapital)

/-- I-3, s. 570.1. Models formation context for paragraph (l). -/
def amalgamatedMergerEntityDefinitionScope (verifiedApplicableVersion : Prop)
    (formedBySpecifiedMergerArrangementOrReorganization : Prop) : Prop :=
  verifiedApplicableVersion ∧ (formedBySpecifiedMergerArrangementOrReorganization)

/-- I-3, s. 571. Models sole and aggregate thresholds using verified percentages. -/
def foreignAffiliateEquityThresholds (verifiedApplicableVersion : Prop)
    (taxpayerResidentCanada corporationNonresident taxpayerNotExcludedInvestmentCorporation : Prop) (ownPercent relatedAggregatePercent : Nat) : Prop :=
  verifiedApplicableVersion ∧ (taxpayerResidentCanada ∧ corporationNonresident ∧ taxpayerNotExcludedInvestmentCorporation ∧ 1 ≤ ownPercent ∧ 10 ≤ relatedAggregatePercent)

/-- I-3, s. 572. Models the direct control branch. -/
def directlyControlledForeignAffiliate (verifiedApplicableVersion : Prop)
    (taxpayerResidentCanada affiliate controlledByTaxpayer : Prop) : Prop :=
  verifiedApplicableVersion ∧ (taxpayerResidentCanada ∧ affiliate ∧ controlledByTaxpayer)

/-- I-3, s. 572.1. Models scope of share attribution. -/
def foreignAffiliateControlAttributionScope (verifiedApplicableVersion : Prop)
    (sharesHeldOrDeemedAsSpecified applyingSection572ParagraphB : Prop) : Prop :=
  verifiedApplicableVersion ∧ (sharesHeldOrDeemedAsSpecified ∧ applyingSection572ParagraphB)

/-- I-3, s. 572.2. Models scope of the control assumption modifier. -/
def foreignAffiliateAssumedControlScope (verifiedApplicableVersion : Prop)
    (residentTaxpayer controlledStatusDeterminedUnderSection572ParagraphB : Prop) : Prop :=
  verifiedApplicableVersion ∧ (residentTaxpayer ∧ controlledStatusDeterminedUnderSection572ParagraphB)

/-- I-3, s. 572.2.1. Models tracking interest’s entity scope. -/
def trackingInterestDefinitionScope (verifiedApplicableVersion : Prop)
    (particularProperty relatesToTrackedPersonOrPartnership : Prop) : Prop :=
  verifiedApplicableVersion ∧ (particularProperty ∧ relatesToTrackedPersonOrPartnership)

/-- I-3, s. 572.2.2. Models applicability context of tracked interests. -/
def foreignAffiliateTrackingYearScope (verifiedApplicableVersion : Prop)
    (particularAffiliate taxationYearOfAffiliate verifiedTrackingCriteria : Prop) : Prop :=
  verifiedApplicableVersion ∧ (particularAffiliate ∧ taxationYearOfAffiliate ∧ verifiedTrackingCriteria)

/-- I-3, s. 572.2.3. Models entry to fallback control deeming. -/
def foreignAffiliateFallbackControlScope (verifiedApplicableVersion : Prop)
    (section572point2point2Inapplicable otherVerifiedConditions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (section572point2point2Inapplicable ∧ otherVerifiedConditions)

/-- I-3, s. 572.3. Models one express trust exclusion. -/
def eligibleTrustCharityExclusion (verifiedApplicableVersion : Prop)
    (charitableCreationOrMaintenance eligibleTrust : Prop) : Prop :=
  verifiedApplicableVersion ∧ (charitableCreationOrMaintenance → ¬ eligibleTrust)

/-- I-3, s. 573. Models statutory composition using verified common units. -/
def aggregateDirectAndIndirectEquity (verifiedApplicableVersion : Prop)
    (directEquity indirectEquity aggregate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (aggregate = directEquity + indirectEquity)

/-- I-3, s. 574. Models share and entity scope. -/
def shareParticipationPercentageScope (verifiedApplicableVersion : Prop)
    (ownsCorporateShare controlledForeignAffiliateAtYearEnd : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ownsCorporateShare ∧ controlledForeignAffiliateAtYearEnd)

/-- I-3, s. 575. Models ordinary accounting period and cap. -/
def foreignAffiliateAccountingYearCap (verifiedApplicableVersion : Prop)
    (ordinaryAccountingPeriod : Prop) (weeks : Nat) : Prop :=
  verifiedApplicableVersion ∧ (ordinaryAccountingPeriod ∧ weeks ≤ 53)

/-- I-3, s. 576. Models ordinary deeming and exception boundary. -/
def nonresidentIncomeBondDeemedShare (verifiedApplicableVersion : Prop)
    (incomeBondOrDebentureByNonresident verifiedException deemedShare : Prop) : Prop :=
  verifiedApplicableVersion ∧ (incomeBondOrDebentureByNonresident ∧ ¬ verifiedException → deemedShare)

/-- I-3, s. 576.1. Models incorporation of federal classification. -/
def foreignAffiliateExcludedPropertyReference (verifiedApplicableVersion : Prop)
    (propertyExcludedUnderReferencedFederalSubdivision classifiedExcludedProperty : Prop) : Prop :=
  verifiedApplicableVersion ∧ (propertyExcludedUnderReferencedFederalSubdivision → classifiedExcludedProperty)

/-- I-3, s. 577. Models ordinary foreign dividend income inclusion. -/
def foreignShareDividendReceiptIncome (verifiedApplicableVersion : Prop)
    (ownedShareOfNonresidentCorporation receivedDividendInYear includedInIncome : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ownedShareOfNonresidentCorporation ∧ receivedDividendInYear → includedInIncome)

/-- I-3, s. 577.1. Models scope of the override. -/
def prescribedReorganizationCommonShareScope (verifiedApplicableVersion : Prop)
    (heldCommonShareImmediatelyBefore prescribedCorporateReorganization : Prop) : Prop :=
  verifiedApplicableVersion ∧ (heldCommonShareImmediatelyBefore ∧ prescribedCorporateReorganization)

/-- I-3, s. 577.2. Models threshold for dividend categorization. -/
def foreignShareAmountDeemedDividendScope (verifiedApplicableVersion : Prop)
    (amountOnShareOfNonresidentCorporation meetsDeemingConditions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (amountOnShareOfNonresidentCorporation ∧ meetsDeemingConditions)

/-- I-3, s. 577.3. Models type of distribution covered by the exception inquiry. -/
def foreignDistributionPaidUpCapitalReductionScope (verifiedApplicableVersion : Prop)
    (distributionByForeignAffiliate reducesPaidUpCapitalOfCoveredShare : Prop) : Prop :=
  verifiedApplicableVersion ∧ (distributionByForeignAffiliate ∧ reducesPaidUpCapitalOfCoveredShare)

/-- I-3, s. 577.4. Models exclusion of verified payment. -/
def amountExcludedFromForeignDividendScope (verifiedApplicableVersion : Prop)
    (foreignAffiliateShare specifiedExcludedPayment dividend : Prop) : Prop :=
  verifiedApplicableVersion ∧ (foreignAffiliateShare ∧ specifiedExcludedPayment → ¬ dividend)

/-- I-3, s. 577.5. Models amount equal to federal subsection 90(6) inclusion. -/
def federalForeignAffiliateLoanInclusionAlignment (verifiedApplicableVersion : Prop)
    (coveredFederalLoanInclusion : Prop) (includedFederally includedQuebec : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredFederalLoanInclusion → includedQuebec = includedFederally)

/-- I-3, s. 577.8. Models amount equal to federal subsection 90(9) deduction. -/
def foreignAffiliateLoanDeductionMatchesFederal (verifiedApplicableVersion : Prop)
    (eligibleCorporateLoan : Prop) (federalAmount deduction : Nat) : Prop :=
  verifiedApplicableVersion ∧ (eligibleCorporateLoan ∧ deduction = federalAmount)

/-- I-3, s. 577.9. Models next-year inclusion of verified section 577.8 deduction. -/
def precedingLoanDeductionRecapture (verifiedApplicableVersion : Prop)
    (canadianResidentCorporation : Prop) (priorDeduction incomeInclusion : Nat) : Prop :=
  verifiedApplicableVersion ∧ (canadianResidentCorporation → incomeInclusion = priorDeduction)

/-- I-3, s. 577.11. Models amount linked to specified verified federal deduction. -/
def taxpayerLoanDeductionAlignment (verifiedApplicableVersion : Prop)
    (eligibleLoan : Prop) (federalAmount deduction : Nat) : Prop :=
  verifiedApplicableVersion ∧ (eligibleLoan ∧ deduction = federalAmount)

/-- I-3, s. 578. Models taxpayer and payment scope. -/
def foreignAffiliateStockDividendAmountScope (verifiedApplicableVersion : Prop)
    (stockDividendByForeignAffiliateOfResidentCorporation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (stockDividendByForeignAffiliateOfResidentCorporation)

/-- I-3, s. 578.1. Models one gateway to distribution classification. -/
def eligibleDistributionAllCommonSharesScope (verifiedApplicableVersion : Prop)
    (propertyDistributedToTaxpayer relatesToAllCoveredCommonShares : Prop) : Prop :=
  verifiedApplicableVersion ∧ (propertyDistributedToTaxpayer ∧ relatesToAllCoveredCommonShares)

/-- I-3, s. 578.2. Models a residence gate linked to section 578.1(c). -/
def distributionCorporationsResidenceScope (verifiedApplicableVersion : Prop)
    (bothCorporationsMeetResidenceConditionOnDistribution : Prop) : Prop :=
  verifiedApplicableVersion ∧ (bothCorporationsMeetResidenceConditionOnDistribution)

/-- I-3, s. 578.3. Models demonstration of the prescribed facts. -/
def corporateDistributionComplianceDemonstration (verifiedApplicableVersion : Prop)
    (particularCorporation establishesSpecifiedCompliance : Prop) : Prop :=
  verifiedApplicableVersion ∧ (particularCorporation → establishesSpecifiedCompliance)

/-- I-3, s. 578.4. Models both treatment exclusions. -/
def eligibleDistributionNotIncome (verifiedApplicableVersion : Prop)
    (eligibleDistribution includedInIncome section304Applies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (eligibleDistribution → ¬ includedInIncome ∧ ¬ section304Applies)

/-- I-3, s. 578.5. Models cost matching the verified reduction of original share basis. -/
def spinOffShareBasisAllocatedFromOriginal (verifiedApplicableVersion : Prop)
    (verifiedShareBasis reduction spinOffCost : Nat) : Prop :=
  verifiedApplicableVersion ∧ (reduction ≤ verifiedShareBasis ∧ spinOffCost = reduction)

/-- I-3, s. 578.6. Models inventory and transaction application sphere. -/
def spinOffInventoryValueScope (verifiedApplicableVersion : Prop)
    (spinOffShareDistributed propertyInBusinessInventory : Prop) : Prop :=
  verifiedApplicableVersion ∧ (spinOffShareDistributed ∧ propertyInBusinessInventory)

/-- I-3, s. 578.7. Models gateway to the limitation override. -/
def eligibleDistributionLateReassessmentScope (verifiedApplicableVersion : Prop)
    (ministerObtainsSpecifiedInformation ordinaryLimitationExpired : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerObtainsSpecifiedInformation ∧ ordinaryLimitationExpired)

/-- I-3, s. 579. Models alignment to verified federal amount. -/
def foreignAccrualPropertyIncomeImported (verifiedApplicableVersion : Prop)
    (verifiedFederalFAPIApplies : Prop) (federalAmount quebecAmount : Int) : Prop :=
  verifiedApplicableVersion ∧ (verifiedFederalFAPIApplies → quebecAmount = federalAmount)

/-- I-3, s. 580. Models taxpayer and property gates. -/
def residentControlledAffiliateShareIncomeScope (verifiedApplicableVersion : Prop)
    (residentTaxpayer ownsShareOfControlledForeignAffiliate : Prop) : Prop :=
  verifiedApplicableVersion ∧ (residentTaxpayer ∧ ownsShareOfControlledForeignAffiliate)

/-- I-3, s. 580.1. Models aggregation of verified end-of-year share percentages. -/
def aggregateParticipatingPercentages (verifiedApplicableVersion : Prop)
    (verifiedSharePercentages : List Nat) (aggregate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (aggregate = verifiedSharePercentages.sum)

/-- I-3, s. 580.2. Models threshold for application of section 580.3. -/
def foreignAffiliateRuleTriggerScope (verifiedApplicableVersion : Prop)
    (particularAffiliate particularTime verifiedConditions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (particularAffiliate ∧ particularTime ∧ verifiedConditions)

/-- I-3, s. 580.3. Models actors subject to verified attribution. -/
def foreignAffiliateAttributionScope (verifiedApplicableVersion : Prop)
    (section580point2Triggers taxpayerOrQualifyingConnectedActor : Prop) : Prop :=
  verifiedApplicableVersion ∧ (section580point2Triggers ∧ taxpayerOrQualifyingConnectedActor)

/-- I-3, s. 580.4. Models threshold for alternative application of section 580.3. -/
def fallbackForeignAffiliateRuleScope (verifiedApplicableVersion : Prop)
    (section580point2ConditionsNotMet fallbackActorAndConditionsVerified : Prop) : Prop :=
  verifiedApplicableVersion ∧ (section580point2ConditionsNotMet ∧ fallbackActorAndConditionsVerified)

end QuebecLaw.TaxationAct.Provisions2241To2390
