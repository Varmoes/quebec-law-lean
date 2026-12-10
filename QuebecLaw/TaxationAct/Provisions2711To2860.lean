import Std.Internal.Rat

namespace QuebecLaw.TaxationAct.Provisions2711To2860

open Std.Internal

/-- The caller verifies the edition and any governing transitional rules for the facts. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

private def smaller (a b : Rat) : Rat := if a < b then a else b

/-- I-3, s. 710. Identifies corporate gift deduction subject to ordering and carryover. -/
def corporateGiftDeductionGate (law : Applicability)
    (corporation eligibleGift compliesWith7111 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ eligibleGift ∧ compliesWith7111)

/-- I-3, s. 710.0.1. Identifies Québec land on the ecological gift branch. -/
def qualifyingEcologicalQuebecLand (law : Applicability)
    (landInQuebec ministerialEcologicalOpinion : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (landInQuebec ∧ ministerialEcologicalOpinion)

/-- I-3, s. 710.0.1.1. Models bordering jurisdiction as province or US state adjoining Québec. -/
def borderRegionDefinition (law : Applicability)
    (provinceOrUSState bordersQuebec : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (provinceOrUSState ∧ bordersQuebec)

/-- I-3, s. 710.0.2. Identifies ecological gift valuation under incorporated rule. -/
def ecologicalGiftValuationGateway (law : Applicability)
    (qualifyingGift valuationUnderApplicableDetermination : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifyingGift ∧ valuationUnderApplicableDetermination)

/-- I-3, s. 710.1. Identifies eligibility for prescribed cultural value treatment. -/
def culturalGiftValueParagraphIGateway (law : Applicability)
    (culturalPropertyUnderSpecifiedParagraph applicableCertifiedValue : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (culturalPropertyUnderSpecifiedParagraph ∧ applicableCertifiedValue)

/-- I-3, s. 710.2. Identifies separate cultural property valuation branch. -/
def culturalGiftValueParagraphIIGateway (law : Applicability)
    (secondCulturalPropertyClass applicableCertifiedValue : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (secondCulturalPropertyClass ∧ applicableCertifiedValue)

/-- I-3, s. 710.2.1. Identifies federal cultural property review determination. -/
def culturalExportReviewValueGateway (law : Applicability)
    (reviewBoardDetermination relevantGift : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (reviewBoardDetermination ∧ relevantGift)

/-- I-3, s. 710.2.1.1. Identifies override of ordinary cultural valuation rule. -/
def exceptionalCulturalGiftValueGateway (law : Applicability)
    (coveredCulturalGift specialStatutoryConditions : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredCulturalGift ∧ specialStatutoryConditions)

/-- I-3, s. 710.2.2. Allows written corporate request for environmental appraisal. -/
def environmentalValueRequest (law : Applicability)
    (corporation writtenNoticeToEnvironmentMinister : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ writtenNoticeToEnvironmentMinister)

/-- I-3, s. 710.2.3. Requires prompt environmental value determination. -/
def environmentalValueDeterminationTiming (law : Applicability)
    (validRequest determinedPromptly : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (validRequest → determinedPromptly)

/-- I-3, s. 710.2.4. Identifies post-notification redetermination route. -/
def environmentalRedeterminationGate (law : Applicability)
    (environmentMinisterNotifiedCorporation validRedeterminationRequest : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (environmentMinisterNotifiedCorporation ∧ validRedeterminationRequest)

/-- I-3, s. 710.2.5. Identifies qualifying environmental valuation for downstream effects. -/
def environmentalDeterminationTaxGateway (law : Applicability)
    (valueDeterminedUnder71023 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (valueDeterminedUnder71023)

/-- I-3, s. 710.2.6. Allows written corporate request for cultural fair market value. -/
def culturalValueRequest (law : Applicability)
    (corporation writtenNoticeToCultureMinister : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ writtenNoticeToCultureMinister)

/-- I-3, s. 710.2.7. Requires prompt cultural value determination. -/
def culturalValueDeterminationTiming (law : Applicability)
    (validRequest determinedPromptly : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (validRequest → determinedPromptly)

/-- I-3, s. 710.2.8. Identifies post-notification cultural redetermination route. -/
def culturalRedeterminationGate (law : Applicability)
    (cultureMinisterNotifiedCorporation validRedeterminationRequest : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (cultureMinisterNotifiedCorporation ∧ validRedeterminationRequest)

/-- I-3, s. 710.2.9. Identifies cultural determinations affecting tax treatment. -/
def culturalDeterminationTaxGateway (law : Applicability)
    (valueDeterminedUnder71027 validRedetermination : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (valueDeterminedUnder71027 ∨ validRedetermination)

/-- I-3, s. 710.3. Identifies assessment authority notwithstanding ordinary timing provisions. -/
def giftValueAssessmentAuthority (law : Applicability)
    (requiredToGiveEffectToValuation assessmentOrReassessment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (requiredToGiveEffectToValuation ∧ assessmentOrReassessment)

/-- I-3, s. 710.4. Identifies bare-ownership gift with reserved enjoyment. -/
def bareOwnershipGiftGateway (law : Applicability)
    (bareOwnership culturalPropertyOrWorkOfArt qualifyingReserve : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (bareOwnership ∧ culturalPropertyOrWorkOfArt ∧ qualifyingReserve)

/-- I-3, s. 710.5. Models 87, 74 and 61 percent bands for fixed duration in years. -/
def usufructGiftPercentage (law : Applicability)
    (duration : Option Rat)
    (rate : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ rate =
    match duration with
    | some years => if years ≤ 10 then 87/100 else if years ≤ 20 then 74/100 else 61/100
    | none => 61/100

/-- I-3, s. 711. Caps deduction at lesser of income and statutory adjusted sum. -/
def ordinaryCorporateGiftDeductionCap (law : Applicability)
    (income adjustedIncome b c d deduction : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (deduction ≤ smaller income (75/100 * adjustedIncome + 25/100 * (b + c + d)))

/-- I-3, s. 711.1. Models exhaustion of older gifts and remaining available amount. -/
def giftDeductionPriority (law : Applicability)
    (previousGiftsUnderSameParagraphExhausted : Prop)
    (eligible priorDeducted current : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (previousGiftsUnderSameParagraphExhausted ∧ current ≤ eligible - priorDeducted)

/-- I-3, s. 711.2. Identifies corporate change of control for deduction restrictions. -/
def corporateControlGiftRestrictionGate (law : Applicability)
    (controlAcquired giftWithinRelevantClass : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (controlAcquired ∧ giftWithinRelevantClass)

/-- I-3, s. 712. Requires proof by qualifying gift receipt. -/
def giftReceiptCondition (law : Applicability)
    (claimsUnder710 qualifiedReceipt : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (claimsUnder710 → qualifiedReceipt)

/-- I-3, s. 712.0.0.1. Requires prescribed handling for spoiled receipts. -/
def spoiledGiftReceiptHandling (law : Applicability)
    (spoiledReceiptForm compliesWithPrescribedRequirements : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (spoiledReceiptForm → compliesWithPrescribedRequirements)

/-- I-3, s. 712.0.1. Requires additional evidence for classified gift. -/
def specifiedGiftAdditionalEvidence (law : Applicability)
    (corporateGiftInReferencedCategory additionalRequiredEvidence : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporateGiftInReferencedCategory → additionalRequiredEvidence)

/-- I-3, s. 712.0.2. Requires document filing for ecological gift deduction. -/
def ecologicalGiftDocumentFiling (law : Applicability)
    (claimsUnder710ParagraphC filedRequiredDocumentWithReturn : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (claimsUnder710ParagraphC → filedRequiredDocumentWithReturn)

/-- I-3, s. 713.1. Identifies certified film subject to a deduction restriction. -/
def certifiedFilmGiftDeductionRestriction (law : Applicability)
    (certifiedQuebecFilm statutoryRestrictionApplies : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (certifiedQuebecFilm ∧ statutoryRestrictionApplies)

/-- I-3, s. 714. Identifies corporate partner eligible for allocated gift amount. -/
def partnershipGiftAttributionGateway (law : Applicability)
    (corporatePartner atPartnershipFiscalEnd : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporatePartner ∧ atPartnershipFiscalEnd)

/-- I-3, s. 714.1. Identifies work of art gift in the special valuation regime. -/
def specialArtGiftGateway (law : Applicability)
    (corporateGift describedWorkOfArt describedDonee : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporateGift ∧ describedWorkOfArt ∧ describedDonee)

/-- I-3, s. 714.2. Uses lesser of donee disposition consideration and market value. -/
def artGiftDeemedValue (law : Applicability)
    (netDispositionConsideration marketValueAtDoneeDisposition deemedOriginalValue : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (deemedOriginalValue = smaller netDispositionConsideration marketValueAtDoneeDisposition)

/-- I-3, s. 716. Identifies capital gift subject to second paragraph treatment. -/
def capitalGiftSpecialBasisGateway (law : Applicability)
    (corporation makesCapitalGift qualifyingDonee : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ makesCapitalGift ∧ qualifyingDonee)

/-- I-3, s. 716.0.1. Identifies gift-year treatment for classified work of art. -/
def giftYearArtDeductionGateway (law : Applicability)
    (corporation giftsWorkUnder7141 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ giftsWorkUnder7141)

/-- I-3, s. 716.0.1.1. Identifies category eligible for special amount adjustment. -/
def specifiedGiftEnhancementGateway (law : Applicability)
    (giftUnder710aOrD meetsEnhancementCriteria : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (giftUnder710aOrD ∧ meetsEnhancementCriteria)

/-- I-3, s. 716.0.1.2. Identifies alternate statutory enhancement route. -/
def additionalGiftEnhancementGateway (law : Applicability)
    (giftUnder710aOrD meetsAlternateEnhancementCriteria : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (giftUnder710aOrD ∧ meetsAlternateEnhancementCriteria)

/-- I-3, s. 716.0.1.3. Identifies excluded increase to eligible gift amount. -/
def giftEnhancementBar (law : Applicability)
    (giftWithinSpecifiedClass disqualificationApplies : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (giftWithinSpecifiedClass ∧ disqualificationApplies)

/-- I-3, s. 716.0.1.4. Identifies special calculation in paragraph a deduction. -/
def paragraphAGiftComputationScope (law : Applicability)
    (computedUnder710a giftSubjectToSpecialRule : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (computedUnder710a ∧ giftSubjectToSpecialRule)

/-- I-3, s. 716.0.2. Incorporates definitions from section 752.0.10.1. -/
def nonqualifyingSecurityDefinitions (law : Applicability)
    (exceptedGiftOrNonQualifyingSecurity interpretedBy7520101 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (exceptedGiftOrNonQualifyingSecurity → interpretedBy7520101)

/-- I-3, s. 716.0.3. Identifies eligible non-predecessor corporation subject to special gift rule. -/
def nonPredecessorGiftCorporationGate (law : Applicability)
    (corporation predecessorInCoveredAmalgamation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ ¬ predecessorInCoveredAmalgamation)

/-- I-3, s. 716.0.4. Ordinarily bars deduction for option grant. -/
def ordinaryOptionGiftDeductionBar (law : Applicability)
    (grantedOptionToQualifiedDonee exceptionUnder71606Or71607 deductedForOption : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((grantedOptionToQualifiedDonee ∧ ¬ exceptionUnder71606Or71607) → ¬ deductedForOption)

/-- I-3, s. 716.0.5. Identifies exercised option subject to section 716.0.6. -/
def qualifiedDoneeOptionExerciseGate (law : Applicability)
    (optionGrantedToQualifiedDonee exercised remainingConditions : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (optionGrantedToQualifiedDonee ∧ exercised ∧ remainingConditions)

/-- I-3, s. 716.0.6. Identifies option treatment overriding section 296(a). -/
def qualifiedOptionTaxTreatmentGate (law : Applicability)
    (appliesVia71605 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (appliesVia71605)

/-- I-3, s. 716.0.7. Identifies disposition rather than exercise of option. -/
def doneeOptionDispositionGateway (law : Applicability)
    (qualifiedDoneeReceivedOption doneeDisposedOfOption : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedDoneeReceivedOption ∧ doneeDisposedOfOption)

/-- I-3, s. 716.0.8. Identifies receipted gift relevant to returned property rule. -/
def giftReturnReceiptGateway (law : Applicability)
    (qualifiedDoneeIssuedSection712Receipt coveredGiftPropertyTransfer : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedDoneeIssuedSection712Receipt ∧ coveredGiftPropertyTransfer)

/-- I-3, s. 716.0.9. Identifies the antecedent for applying returned-property deeming. -/
def returnedPropertyDeemingGateway (law : Applicability)
    (appliesVia71608 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (appliesVia71608)

/-- I-3, s. 716.0.10. Identifies market value condition on returning property. -/
def returnedPropertyMarketValueGateway (law : Applicability)
    (section71609Applies returnedPropertyHasRequiredValue : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (section71609Applies ∧ returnedPropertyHasRequiredValue)

/-- I-3, s. 716.0.11. Identifies Minister’s exceptional reassessment authority. -/
def returnedPropertyReassessmentGate (law : Applicability)
    (section71609Applies returnedToCorporation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (section71609Applies ∧ returnedToCorporation)

/-- I-3, s. 725. Identifies exempt amount included in annual income potentially deducted. -/
def individualExemptIncomeDeduction (law : Applicability)
    (individual includedInIncome exemptAmountClass : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individual ∧ includedInIncome ∧ exemptAmountClass)

/-- I-3, s. 725.0.1. Incorporates the federal statutory band definition in one branch. -/
def bandDefinitionFederalBranch (law : Applicability)
    (bandUnderIndianAct : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (bandUnderIndianAct)

/-- I-3, s. 725.0.2. Identifies class for connection of office or employment income to reserve. -/
def reserveEmploymentIncomeGateway (law : Applicability)
    (classifiedPerson employmentIncome meetsSpecialOfficeOrEmploymentRules : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (classifiedPerson ∧ employmentIncome ∧ meetsSpecialOfficeOrEmploymentRules)

/-- I-3, s. 725.0.3. Identifies deductible corporate inclusion under paragraph g. -/
def corporateSection312InclusionDeduction (law : Applicability)
    (corporation includedUnder312g exemptSpecifiedAmount : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ includedUnder312g ∧ exemptSpecifiedAmount)

/-- I-3, s. 725.1.1. Matches deduction to incorporated federal amount. -/
def matchingFederalTaxableIncomeDeduction (law : Applicability)
    (federalDeductible provincialDeductible : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (provincialDeductible = federalDeductible)

/-- I-3, s. 725.1.2. Identifies electing individual other than a trust. -/
def electedIndividualDeductionGateway (law : Applicability)
    (individual trust elected : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individual ∧ ¬ trust ∧ elected)

/-- I-3, s. 725.1.3. Incorporates federal consolidated statements definition. -/
def consolidatedStatementsDefinition (law : Applicability)
    (statementsUnderFederal2338 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (statementsUnderFederal2338)

/-- I-3, s. 725.1.4. Identifies inputs for relevant qualified corporation rules. -/
def qualifiedCorporateAssetThresholdGateway (law : Applicability)
    (classifiedCorporateAssets calculatedUnderSpecialRule : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (classifiedCorporateAssets ∧ calculatedUnderSpecialRule)

/-- I-3, s. 725.1.5. Identifies association for qualified corporation asset treatment. -/
def associatedCorporationAssetsGateway (law : Applicability)
    (associatedCorporation coveredYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (associatedCorporation ∧ coveredYear)

/-- I-3, s. 725.1.6. Identifies special calculation for qualified corporation status. -/
def qualifiedCorporateSpecialMeasurementGate (law : Applicability)
    (identifiedCorporateAmount determinedByStatutoryMethod : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (identifiedCorporateAmount ∧ determinedByStatutoryMethod)

/-- I-3, s. 725.2. Ordinary employee option deduction of 25 percent. -/
def ordinaryOptionBenefitDeduction (law : Applicability)
    (classifiedEligibleBenefit : Prop)
    (benefit deduction : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (classifiedEligibleBenefit ∧ deduction = benefit/4)

/-- I-3, s. 725.2.0.1. Identifies threshold for modified section 725.2 calculation. -/
def qualifiedSecurityOptionRateAdjustmentGateway (law : Applicability)
    (section7252Applies qualifyingSecurityAgreement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (section7252Applies ∧ qualifyingSecurityAgreement)

/-- I-3, s. 725.2.0.1.1. Applies 50 percent for covered listed shares of specified corporation. -/
def listedShareSpecifiedCorporationHalfRate (law : Applicability)
    (section7252Applies listedClass employeeOfSpecifiedCorporation : Prop)
    (benefit deduction : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (section7252Applies ∧ listedClass ∧ employeeOfSpecifiedCorporation ∧ deduction = benefit/2)

/-- I-3, s. 725.2.0.2. Identifies transfer or disposition of option rights for special rule. -/
def optionRightsDispositionGateway (law : Applicability)
    (section7252Applies rightsTransferredOrDisposed : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (section7252Applies ∧ rightsTransferredOrDisposed)

/-- I-3, s. 725.2.1. Identifies covered amount for section 725.2 adjustment. -/
def optionAcquisitionPayableAmountGate (law : Applicability)
    (amountPayableForSecurity agreementUnderApplicableProvision : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (amountPayableForSecurity ∧ agreementUnderApplicableProvision)

/-- I-3, s. 725.2.2. Identifies eligible individual’s special deduction case. -/
def individualOptionShareDonationGateway (law : Applicability)
    (individual coveredOptionTransaction : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individual ∧ coveredOptionTransaction)

/-- I-3, s. 725.2.3. Identifies exercise of option in section 725.2.2 exception. -/
def alternativeOptionExerciseGateway (law : Applicability)
    (exercisedRight qualifyingPersonAgreedToSellOrIssue : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (exercisedRight ∧ qualifyingPersonAgreedToSellOrIssue)

/-- I-3, s. 725.2.4. Identifies reduction in option acquisition price. -/
def reducedOptionPriceGateway (law : Applicability)
    (optionUnder48 payableAmountReduced : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (optionUnder48 ∧ payableAmountReduced)

/-- I-3, s. 725.3. Ordinary 25 percent deduction on classified section 49 benefit. -/
def section49BenefitQuarterDeduction (law : Applicability)
    (coveredSection49Benefit : Prop)
    (benefit deduction : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredSection49Benefit ∧ deduction = benefit/4)

/-- I-3, s. 725.3.1. Replaces ordinary rate with 50 percent for eligible qualified-corporation share. -/
def qualifiedCorporationSection49HalfDeduction (law : Applicability)
    (section7253Applies qualifiedCorporation relevantSection48Agreement : Prop)
    (benefit deduction : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (section7253Applies ∧ qualifiedCorporation ∧ relevantSection48Agreement ∧ deduction = benefit/2)

/-- I-3, s. 725.4. Deducts half classified amount included under section 218(b). -/
def paragraph218bHalfDeduction (law : Applicability)
    (included deduction : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (deduction = included/2)

/-- I-3, s. 725.5. Deducts half classified amount included under section 888.1. -/
def section8881HalfDeduction (law : Applicability)
    (included deduction : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (deduction = included/2)

/-- I-3, s. 725.5.1. Identifies a deemed benefit potentially deductible by taxpayer. -/
def employerNonqualifiedBenefitDeductionGate (law : Applicability)
    (individualDeemedBenefit qualifyingNonQualifiedSecurity : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individualDeemedBenefit ∧ qualifyingNonQualifiedSecurity)

/-- I-3, s. 725.5.2. Identifies agreement subject to section 725.5.3. -/
def nonQualifiedSecurityRuleGateway (law : Applicability)
    (qualifyingPerson agreesToIssueOrSell coveredAgreement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifyingPerson ∧ agreesToIssueOrSell ∧ coveredAgreement)

/-- I-3, s. 725.5.3. Identifies securities entering classification rules. -/
def nonQualifiedSecurityClassificationGate (law : Applicability)
    (appliesThrough72552 securityUnderAgreement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (appliesThrough72552 ∧ securityUnderAgreement)

/-- I-3, s. 725.5.4. Identifies incorporated federal designation affecting qualification. -/
def federalNonQualifiedSecurityDesignationGate (law : Applicability)
    (federalDesignationUnder110Subsection14 byQualifyingPerson : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (federalDesignationUnder110Subsection14 ∧ byQualifyingPerson)

/-- I-3, s. 725.5.5. Identifies ambiguity resolved by statutory classification. -/
def ambiguousSecurityAcquisitionGateway (law : Applicability)
    (securityAcquiredUnderAgreement couldFitMultipleClasses : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (securityAcquiredUnderAgreement ∧ couldFitMultipleClasses)

/-- I-3, s. 725.5.6. Identifies multiple simultaneous agreements for option rules. -/
def simultaneousOptionAgreementGateway (law : Applicability)
    (agreementCount : Nat)
    (enteredAtSameTime : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (2 ≤ agreementCount ∧ enteredAtSameTime)

/-- I-3, s. 725.5.7. Identifies rights subject to section 725.5.8. -/
def optionRightSpecialRuleGate (law : Applicability)
    (rightToAcquireUnderAgreement section72553Applies : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (rightToAcquireUnderAgreement ∧ section72553Applies)

/-- I-3, s. 725.5.8. Applies special right classification after section 725.5.7 gateway. -/
def specialOptionRightDeemingGate (law : Applicability)
    (appliesThrough72557 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (appliesThrough72557)

/-- I-3, s. 725.5.9. Identifies non-qualified securities subject to reporting obligations. -/
def nonQualifiedSecurityNotificationGate (law : Applicability)
    (employeeAgreement qualifyingPerson nonQualifiedSecurity : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (employeeAgreement ∧ qualifyingPerson ∧ nonQualifiedSecurity)

/-- I-3, s. 725.7.1. Aggregates classified repayments paid in year. -/
def individualRepaymentDeductionSum (law : Applicability)
    (qualifyingAmounts : List Rat)
    (deduction : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (deduction = qualifyingAmounts.foldl (· + ·) 0)

/-- I-3, s. 725.7.2. Aggregates eligible disability savings repayments of amounts included due to section 905.0.14. -/
def disabilitySavingsRepaymentDeduction (law : Applicability)
    (amountsPreviouslyIncludedAndRepaid : List Rat)
    (deduction : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (deduction = amountsPreviouslyIncludedAndRepaid.foldl (· + ·) 0)

/-- I-3, s. 726.3. Matches individual deduction to section 965.32 amount. -/
def section96532Deduction (law : Applicability)
    (statutoryAmount deduction : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (deduction = statutoryAmount)

/-- I-3, s. 726.4. Combines deduction amounts from sections 965.37 and 965.39.4. -/
def section96537And965394Deduction (law : Applicability)
    (first second deduction : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (deduction = first + second)

/-- I-3, s. 726.4.0.1. Matches individual deduction to section 965.126 amount. -/
def section965126Deduction (law : Applicability)
    (statutoryAmount deduction : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (deduction = statutoryAmount)

/-- I-3, s. 726.4.0.2. Matches corporate deduction to section 979.38 amount. -/
def section97938Deduction (law : Applicability)
    (statutoryAmount deduction : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (deduction = statutoryAmount)

/-- I-3, s. 726.4.1. Identifies years eligible for special deduction. -/
def post1987DeductionYearGateway (law : Applicability)
    (individual : Prop)
    (taxYear : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (individual ∧ 1987 < taxYear)

/-- I-3, s. 726.4.2. Identifies deduction receiving special character for referenced provisions. -/
def priorSpecialDeductionDeemingGate (law : Applicability)
    (deductedUnder72641 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (deductedUnder72641)

/-- I-3, s. 726.4.3. Identifies partnership member timing for deduction. -/
def partnershipSpecialDeductionGateway (law : Applicability)
    (individual partnerAtFiscalPeriodEnd : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individual ∧ partnerAtFiscalPeriodEnd)

/-- I-3, s. 726.4.4. Models threshold for required excess deduction after 1987. -/
def requiredPost1987ExcessDeduction (law : Applicability)
    (individual : Prop)
    (taxYear : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (individual ∧ 1987 < taxYear)

/-- I-3, s. 726.4.5. Models special deduction net of prior amounts. -/
def post1987BlockedDeductionCarryover (law : Applicability)
    (taxYear : Nat)
    (otherwiseDeductible priorSectionDeduction currentDeduction : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (1987 < taxYear ∧ currentDeduction = otherwiseDeductible - priorSectionDeduction)

/-- I-3, s. 726.4.6. Identifies first purchaser under film deduction. -/
def firstPurchaserFilmDeductionGate (law : Applicability)
    (individual firstPurchaser certifiedQuebecFilm exceptionUnder72648 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individual ∧ firstPurchaser ∧ certifiedQuebecFilm ∧ ¬ exceptionUnder72648)

/-- I-3, s. 726.4.7. Identifies qualifying partner outside statutory bar. -/
def partnerFilmDeductionGateway (law : Applicability)
    (individual partnerAtFiscalPeriodEnd section72648Bar : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individual ∧ partnerAtFiscalPeriodEnd ∧ ¬ section72648Bar)

/-- I-3, s. 726.4.7.1. Identifies required facts for stated percentage. -/
def certifiedFilmStatedPercentageGateway (law : Applicability)
    (eligibleFilmInvestor filmClassAndCommitmentEstablished : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (eligibleFilmInvestor ∧ filmClassAndCommitmentEstablished)

/-- I-3, s. 726.4.7.2. Identifies motion-picture classification for film percentage. -/
def motionPictureFilmClassificationGateway (law : Applicability)
    (certifiedQuebecFilm motionPictureFilm : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (certifiedQuebecFilm ∧ motionPictureFilm)

/-- I-3, s. 726.4.7.3. Identifies other classified film under stated percentage. -/
def otherCertifiedFilmClassificationGateway (law : Applicability)
    (certifiedQuebecFilm coveredClassUnder726471 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (certifiedQuebecFilm ∧ coveredClassUnder726471)

/-- I-3, s. 726.4.7.4. Identifies investor and legal commitment scope. -/
def filmInvestorFinancialCommitmentGateway (law : Applicability)
    (investor individualOrPartnership qualifyingFinancialCommitment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (investor ∧ individualOrPartnership ∧ qualifyingFinancialCommitment)

/-- I-3, s. 726.4.8. Models prohibition when either statutory bar applies. -/
def filmDeductionRestriction (law : Applicability)
    (barInEitherStatutoryCase deductedUnder72646Or72647 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (barInEitherStatutoryCase → ¬ deductedUnder72646Or72647)

end QuebecLaw.TaxationAct.Provisions2711To2860
