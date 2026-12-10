import Std.Internal.Rat

namespace QuebecLaw.QuebecSalesTax.Provisions171To270

open Std.Internal

/-- The caller verifies the edition and any governing transitional rules for the facts. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

/-- T-0.1, s. 42.0.1. Models the three endeavour categories. -/
def endeavourSelectedClasses (law : Applicability)
    (business tradeAdventure ownImmovableSupplyOrRelatedAct : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (business ∨ tradeAdventure ∨ ownImmovableSupplyOrRelatedAct)

/-- T-0.1, s. 42.0.1.1. Excludes nominal consideration for the specified rules. -/
def nominalConsiderationExcluded (law : Applicability)
    (nominal treatedAsConsideration : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (nominal → ¬ treatedAsConsideration)

/-- T-0.1, s. 42.0.1.2. Identifies qualifying kinds of monetary assistance. -/
def monetaryAssistanceGateway (law : Applicability)
    (grantOrSubsidyOrForgivableLoanOrAssistance monetary considerationForSupply : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (grantOrSubsidyOrForgivableLoanOrAssistance ∧ monetary ∧ ¬ considerationForSupply)

/-- T-0.1, s. 42.0.2. Models commercial purpose for an allocated part of the acquisition. -/
def commercialAcquisitionPurpose (law : Applicability)
    (acquiredOrBroughtIntoQuebec forUseInEndeavour forTaxableSupplyForConsideration : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (acquiredOrBroughtIntoQuebec ∧ forUseInEndeavour ∧ forTaxableSupplyForConsideration)

/-- T-0.1, s. 42.0.3. Models noncommercial purpose for an allocated part of the acquisition. -/
def noncommercialAcquisitionPurpose (law : Applicability)
    (acquiredOrBroughtIntoQuebec forUseInEndeavour forNonQualifyingSupply orOtherPurpose : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (acquiredOrBroughtIntoQuebec ∧ forUseInEndeavour ∧ (forNonQualifyingSupply ∨ orOtherPurpose))

/-- T-0.1, s. 42.0.4. Models commercial consumption or use for taxable supply for consideration. -/
def commercialConsumptionPurpose (law : Applicability)
    (usedInEndeavour forTaxableSupplyForConsideration : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (usedInEndeavour ∧ forTaxableSupplyForConsideration)

/-- T-0.1, s. 42.0.5. Models noncommercial use for nonqualifying supply or another purpose. -/
def noncommercialConsumptionPurpose (law : Applicability)
    (usedInEndeavour forNonQualifyingSupply otherPurpose : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (usedInEndeavour ∧ (forNonQualifyingSupply ∨ otherPurpose))

/-- T-0.1, s. 42.0.6. Identifies a free supply for the special-purpose rule. -/
def freeTaxableSupplyGateway (law : Applicability)
    (taxable suppliedInEndeavour qualifyingPromotionPurpose noConsideration nominalConsideration : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (taxable ∧ suppliedInEndeavour ∧ qualifyingPromotionPurpose ∧ (noConsideration ∨ nominalConsideration))

/-- T-0.1, s. 42.0.7. Requires fair and reasonable allocation outside special rules. -/
def ordinaryAllocationMethodGate (law : Applicability)
    (specialFinancialMethodApplies fair reasonable : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ specialFinancialMethodApplies ∧ fair ∧ reasonable)

/-- T-0.1, s. 42.0.8. Identifies a separate deeming rule that depends on consumption or use. -/
def otherDeemingDependsOnUse (law : Applicability)
    (otherDeemingProvision dependsOnUse : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (otherDeemingProvision ∧ dependsOnUse)

/-- T-0.1, s. 42.0.9. Classifies the three deemed facts disregarded for sections 42.0.1–42.0.6. -/
def deemedConsiderationGateway (law : Applicability)
    (deemedNotConsideration deemedFreeSupply deemedNotMade : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (deemedNotConsideration ∨ deemedFreeSupply ∨ deemedNotMade)

/-- T-0.1, s. 42.0.10. Lists the three business input classes. -/
def businessInputCategories (law : Applicability)
    (excludedInput exclusiveInput residualInput : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (excludedInput ∨ exclusiveInput ∨ residualInput)

/-- T-0.1, s. 42.0.11. Excludes nominal consideration for specified financial-institution rules. -/
def financialRulesNominalConsiderationExclusion (law : Applicability)
    (nominal treatedAsConsideration : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (nominal → ¬ treatedAsConsideration)

/-- T-0.1, s. 42.0.12. Identifies inputs governed by the exclusive-input rules. -/
def exclusiveFinancialInputGateway (law : Applicability)
    (financialInstitution exclusiveInput : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (financialInstitution ∧ exclusiveInput)

/-- T-0.1, s. 42.0.13. Identifies residual inputs of qualifying institutions. -/
def qualifyingInstitutionResidualInput (law : Applicability)
    (qualifyingInFiscalYear residualInput : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifyingInFiscalYear ∧ residualInput)

/-- T-0.1, s. 42.0.14. Identifies threshold class for the election. -/
def financialInstitutionElectionGateway (law : Applicability)
    (prescribedFinancialClassThroughoutFiscalYear qualifyingInstitution : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (prescribedFinancialClassThroughoutFiscalYear ∧ ¬ qualifyingInstitution)

/-- T-0.1, s. 42.0.15. Identifies institutions subject to non-election attribution rules. -/
def nonElectingInstitutionMethodGateway (law : Applicability)
    (financialInstitution qualifyingInstitution madeElection : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (financialInstitution ∧ ¬ qualifyingInstitution ∧ ¬ madeElection)

/-- T-0.1, s. 42.0.16. Identifies institutions subject to the second non-election method rule. -/
def nonElectingInstitutionResidualMethodGateway (law : Applicability)
    (financialInstitution qualifyingInstitution madeElection : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (financialInstitution ∧ ¬ qualifyingInstitution ∧ ¬ madeElection)

/-- T-0.1, s. 42.0.17. Requires specified method for excluded inputs in the ordinary branch. -/
def excludedInputUsesSpecifiedMethod (law : Applicability)
    (financialInstitution excludedInput specifiedMethod : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((financialInstitution ∧ excludedInput) → specifiedMethod)

/-- T-0.1, s. 42.0.18. Requires fair and reasonable method under sections 42.0.15–17. -/
def financialAllocationMethodStandards (law : Applicability)
    (requiredMethod fair reasonable : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (requiredMethod → (fair ∧ reasonable))

/-- T-0.1, s. 42.0.19. Identifies the point at which restriction on changing allocation methods applies. -/
def postFilingMethodChangeGateway (law : Applicability)
    (methodUnderListedSections filingCutoffPassed : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (methodUnderListedSections ∧ filingCutoffPassed)

/-- T-0.1, s. 42.0.20. Identifies federally authorized methods for provincial treatment. -/
def federallyAuthorizedMethods (law : Applicability)
    (authorizedUnderFederal14102Subsection20 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (authorizedUnderFederal14102Subsection20)

/-- T-0.1, s. 42.0.21. Identifies federal election triggering override of ordinary input rules. -/
def federalElectionOverrideGate (law : Applicability)
    (validFederalElectionUnder14102Subsection27 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (validFederalElectionUnder14102Subsection27)

/-- T-0.1, s. 42.0.22. Identifies the review proceedings and subject matter of the special rule. -/
def contestationOrAppealGateway (law : Applicability)
    (financialInstitution contestationOrAppealUnderTaxAdministrationAct concernsAllocation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (financialInstitution ∧ contestationOrAppealUnderTaxAdministrationAct ∧ concernsAllocation)

/-- T-0.1, s. 42.0.23. Identifies federal direction superseding ordinary calculation methods. -/
def federalDirectionOverrideGate (law : Applicability)
    (federalDirectionUnder14102Subsection32 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (federalDirectionUnder14102Subsection32)

/-- T-0.1, s. 42.0.24. Links required new method to assessment of net tax. -/
def assessUsingRequiredNewMethod (law : Applicability)
    (requiredNewMethodUnder42023 assessedOnNewMethod : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (requiredNewMethodUnder42023 → assessedOnNewMethod)

/-- T-0.1, s. 42.1. Models nonexempt movable supply gateway. -/
def commercialMovableSupplyGate (law : Applicability)
    (movableSupply supplyExempt : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (movableSupply ∧ ¬ supplyExempt)

/-- T-0.1, s. 42.2. Models a threshold excluding lease, licence and similar supplies. -/
def noncommercialMovableSupplyGate (law : Applicability)
    (movableSupply leaseLicenceOrSimilar : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (movableSupply ∧ ¬ leaseLicenceOrSimilar)

/-- T-0.1, s. 42.3. Identifies the form and subject of a sale for commercial deeming. -/
def commercialSaleGateway (law : Applicability)
    (sale movablePropertyOrService : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (sale ∧ movablePropertyOrService)

/-- T-0.1, s. 42.4. Identifies the sale and qualifying exclusive acquisition or production purpose. -/
def exclusivePurposeSaleGate (law : Applicability)
    (sale movablePropertyOrService exclusivelyForStatutoryPurpose : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (sale ∧ movablePropertyOrService ∧ exclusivelyForStatutoryPurpose)

/-- T-0.1, s. 42.5. Includes non-supply acts connected with a commercial activity lifecycle. -/
def commercialActivityLifecycleAct (law : Applicability)
    (nonSupplyAct connectedToCommercialEstablishmentAcquisitionDispositionOrTermination : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (nonSupplyAct ∧ connectedToCommercialEstablishmentAcquisitionDispositionOrTermination)

/-- T-0.1, s. 42.6. Identifies non-supply acts connected with a noncommercial activity lifecycle. -/
def nonCommercialActivityLifecycleAct (law : Applicability)
    (nonSupplyAct connectedToNoncommercialActivityLifecycle : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (nonSupplyAct ∧ connectedToNoncommercialActivityLifecycle)

/-- T-0.1, s. 42.6.1. Nonexempt municipal sale deemed in commercial activity. -/
def municipalMovableSale (law : Applicability)
    (municipality saleOfMovable exempt : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (municipality ∧ saleOfMovable ∧ ¬ exempt)

/-- T-0.1, s. 42.6.2. Threshold for nonexempt sale by designated municipality. -/
def designatedMunicipalitySaleGate (law : Applicability)
    (designatedMunicipality saleOfMovable exempt : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (designatedMunicipality ∧ saleOfMovable ∧ ¬ exempt)

/-- T-0.1, s. 43. Entire-use deeming for qualifying actual commercial use. -/
def substantiallyAllCommercialUse (law : Applicability)
    (financialInstitution substantiallyAllActualUseCommercial : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ financialInstitution ∧ substantiallyAllActualUseCommercial)

/-- T-0.1, s. 44. Entire-purpose deeming for qualifying acquisition or importation. -/
def substantiallyAllCommercialPurpose (law : Applicability)
    (financialInstitution substantiallyAllIntendedUseCommercial : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ financialInstitution ∧ substantiallyAllIntendedUseCommercial)

/-- T-0.1, s. 45. Entire-use deeming for qualifying noncommercial actual use. -/
def substantiallyAllNoncommercialUse (law : Applicability)
    (financialInstitution substantiallyAllActualUseNoncommercial : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ financialInstitution ∧ substantiallyAllActualUseNoncommercial)

/-- T-0.1, s. 46. Entire-purpose deeming for qualifying noncommercial intended use. -/
def substantiallyAllNoncommercialPurpose (law : Applicability)
    (financialInstitution substantiallyAllIntendedUseNoncommercial : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ financialInstitution ∧ substantiallyAllIntendedUseNoncommercial)

/-- T-0.1, s. 47. Treats the two parts separately for sections 43–46. -/
def separateMixedImmovableComponents (law : Applicability)
    (containsResidentialComplex containsOtherPart deemedSeparate : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((containsResidentialComplex ∧ containsOtherPart) → deemedSeparate)

/-- T-0.1, s. 48. Identifies supplies within this commercial-activity clarification. -/
def governmentSupplyForConsiderationGate (law : Applicability)
    (governmentOrMunicipalBody forConsideration listedSupply : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (governmentOrMunicipalBody ∧ forConsideration ∧ listedSupply)

/-- T-0.1, s. 48.1. Deems specified sponsor supplies outside commercial activity. -/
def foreignConventionSupplyGate (law : Applicability)
    (sponsorOfForeignConvention listedSupply : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (sponsorOfForeignConvention ∧ listedSupply)

/-- T-0.1, s. 51. Uses amount for money and market value otherwise. -/
def considerationValuation (law : Applicability)
    (inMoney : Bool)
    (monetaryAmount marketValue deemedValue : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (deemedValue = (if inMoney then monetaryAmount else marketValue))

/-- T-0.1, s. 52. Identifies provincial levy by source. -/
def provincialLevyDefinitionGateway (law : Applicability)
    (dutyFeeOrTax imposedByListedLegislature : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (dutyFeeOrTax ∧ imposedByListedLegislature)

/-- T-0.1, s. 53. Identifies linked consideration within the special rule. -/
def multipleConsiderationsGateway (law : Applicability)
    (firstSupplyPaid otherSupplyOrMatterPaid statutoryLink : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (firstSupplyPaid ∧ otherSupplyOrMatterPaid ∧ statutoryLink)

/-- T-0.1, s. 54. Identifies case for nil valuation of consideration. -/
def nilConsiderationGateway (law : Applicability)
    (coveredPropertyClass receivedQualifyingConsideration statutoryConditions : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredPropertyClass ∧ receivedQualifyingConsideration ∧ statutoryConditions)

/-- T-0.1, s. 54.1. Identifies ordinary trade-in for special valuation. -/
def tradeInValueGateway (law : Applicability)
    (corporealMovableSupply tradeInAcceptedAsConsideration : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporealMovableSupply ∧ tradeInAcceptedAsConsideration)

/-- T-0.1, s. 54.1.1. Identifies sale and parties for leaseback treatment. -/
def saleLeasebackGateway (law : Applicability)
    (corporealMovableSale supplierBecomesLessee buyerBecomesLessor : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporealMovableSale ∧ supplierBecomesLessee ∧ buyerBecomesLessor)

/-- T-0.1, s. 54.1.2. Classifies statutory remaining payment measure. -/
def remainingLeasePaymentDefinitionGate (law : Applicability)
    (particularLease relevantTime determinedUnderStatutoryMethod : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (particularLease ∧ relevantTime ∧ determinedUnderStatutoryMethod)

/-- T-0.1, s. 54.1.3. Identifies later leases related to original leaseback. -/
def subsequentLeaseDefinitionGateway (law : Applicability)
    (originatesFromOriginalLeaseback qualifyingFurtherLease : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (originatesFromOriginalLeaseback ∧ qualifyingFurtherLease)

/-- T-0.1, s. 54.1.4. Three selected contractual actions engaging special lease rules. -/
def changedLeaseAgreementGateway (law : Applicability)
    (renewed varied terminatedOtherThanPurchase : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (renewed ∨ varied ∨ terminatedOtherThanPurchase)

/-- T-0.1, s. 54.1.5. Identifies sale following exercise of option outside specified exclusion. -/
def leaseOptionPurchaseGateway (law : Applicability)
    (saleUnderLesseePurchaseOption section542Paragraph1Purpose : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (saleUnderLesseePurchaseOption ∧ ¬ section542Paragraph1Purpose)

/-- T-0.1, s. 54.1.6. Identifies sale relations relevant to special leaseback value rule. -/
def nonArmLengthLeaseSaleGateway (law : Applicability)
    (soldProperty notArmLength : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (soldProperty ∧ notArmLength)

/-- T-0.1, s. 54.2. Identifies one comparison purpose excluding sections 54.1 and 54.1.1. -/
def excludedTradeInMatchingPurpose (law : Applicability)
    (determinesWhetherConsiderationEqualsSpecifiedValue : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (determinesWhetherConsiderationEqualsSpecifiedValue)

/-- T-0.1, s. 54.3. Identifies transactions involving recovery and associated consideration rules. -/
def straddlePlantTransactionGateway (law : Applicability)
    (gasTransportedByPipeline recoveryAtStraddlePlant : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (gasTransportedByPipeline ∧ recoveryAtStraddlePlant)

/-- T-0.1, s. 55. Identifies related-party zero or undervalue consideration gateway. -/
def nonArmLengthUndervalue (law : Applicability)
    (notArmLength noConsideration belowMarketValue : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (notArmLength ∧ (noConsideration ∨ belowMarketValue))

/-- T-0.1, s. 55.0.1. Identifies taxable used vehicle sale subject to special valuation. -/
def usedVehicleRegistrationGateway (law : Applicability)
    (taxableSale usedRoadVehicle requiresRegistrationOnRecipientApplication : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (taxableSale ∧ usedRoadVehicle ∧ requiresRegistrationOnRecipientApplication)

/-- T-0.1, s. 55.0.2. Identifies listed-price valuation branch. -/
def listedWholesaleValueGateway (law : Applicability)
    (averageWholesaleListed mostRecentEdition : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (averageWholesaleListed ∧ mostRecentEdition)

/-- T-0.1, s. 55.0.3. Identifies damaged or worn vehicle exception with timely evidence. -/
def damagedVehicleAssessmentGateway (law : Applicability)
    (section5501Applies damaged unusualWear qualifyingEvidenceAtSupply : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (section5501Applies ∧ (damaged ∨ unusualWear) ∧ qualifyingEvidenceAtSupply)

/-- T-0.1, s. 55.1. Identifies ministerial valuation authority for statutory cases. -/
def ministerDeterminesConsiderationGateway (law : Applicability)
    (taxableSupply specifiedMinisterialGround : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (taxableSupply ∧ specifiedMinisterialGround)

/-- T-0.1, s. 56. Converts stated consideration using a classified Canadian-dollar rate. -/
def foreignCurrencyConversion (law : Applicability)
    (foreignAmount canadianRate converted : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (0 < canadianRate ∧ converted = foreignAmount * canadianRate)

/-- T-0.1, s. 57. Identifies invoiced consideration eligible for the early-payment rule. -/
def promptPaymentInvoiceGateway (law : Applicability)
    (coveredGoodsOrServices invoiceReductionForTimelyPayment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredGoodsOrServices ∧ invoiceReductionForTimelyPayment)

/-- T-0.1, s. 58.3. Identifies participation by reason of union or association membership. -/
def unionMemberActivityGateway (law : Applicability)
    (memberOfListedAssociation participatedBecauseOfMembership : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (memberOfListedAssociation ∧ participatedBecauseOfMembership)

/-- T-0.1, s. 60. Identifies what constitutes a classified bet for deemed supply. -/
def bettingSupplyGateway (law : Applicability)
    (amountBet onChanceGameRaceOrEvent : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (amountBet ∧ onChanceGameRaceOrEvent)

/-- T-0.1, s. 62. Classifies competitor prize contributions not treated as consideration in the ordinary case. -/
def competitorPrizeContribution (law : Applicability)
    (competitor contributionToEventPrizes : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (competitor ∧ contributionToEventPrizes)

/-- T-0.1, s. 62.1. Identifies the two categories of payments in the consideration disregard rule. -/
def demurrageOrRollingStockPenalty (law : Applicability)
    (demurrage railwayPenaltyForFailureToReturnRollingStock : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (demurrage ∨ railwayPenaltyForFailureToReturnRollingStock)

/-- T-0.1, s. 63. Models ratio from classified package component and total price. -/
def tourBaseFraction (law : Applicability)
    (allocatedPortion packagePrice fraction : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (0 < packagePrice ∧ fraction = allocatedPortion / packagePrice)

/-- T-0.1, s. 64. Computes first supplier consideration as taxable share times total. -/
def firstTourSupplierTaxableConsideration (law : Applicability)
    (taxableFraction total adjusted : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (adjusted = taxableFraction * total)

/-- T-0.1, s. 65. Applies upstream taxable share to downstream consideration. -/
def laterTourSupplierTaxableConsideration (law : Applicability)
    (upstreamTaxable upstreamTotal downstreamTotal adjusted : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (0 < upstreamTotal ∧ adjusted = (upstreamTaxable / upstreamTotal) * downstreamTotal)

/-- T-0.1, s. 66. Deems taxable and remaining parts separately supplied. -/
def separateTourSupplies (law : Applicability)
    (taxableAndOtherPortions separateSupplies : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (taxableAndOtherPortions → separateSupplies)

/-- T-0.1, s. 66.1. Identifies supply linked to the statutory charitable calculation. -/
def charityDonationReceiptSupplyGateway (law : Applicability)
    (charityOrPublicInstitution taxableSupply includedInStatutoryAmount : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (charityOrPublicInstitution ∧ taxableSupply ∧ includedInStatutoryAmount)

/-- T-0.1, s. 68. Identifies small supplier timing for the tax rule. -/
def smallSupplierTimingGateway (law : Applicability)
    (taxableSupply smallAtEarlierOfDueOrPayment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (taxableSupply ∧ smallAtEarlierOfDueOrPayment)

/-- T-0.1, s. 69. Rounds the tax by half-cent threshold. -/
def fractionalCentTaxRounding (law : Applicability)
    (whole rounded : Nat)
    (fraction : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (0 ≤ fraction ∧ fraction < 1 ∧ rounded = whole + (if fraction < 1/2 then 0 else 1))

/-- T-0.1, s. 69.1. Models rounding to five cents for eligible coin telephone payments. -/
def coinPhoneTaxRounding (law : Applicability)
    (wholeNickels roundedNickels : Nat)
    (fractionalNickel : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (0 ≤ fractionalNickel ∧ fractionalNickel < 1 ∧ roundedNickels = wholeNickels + (if fractionalNickel < 1/2 then 0 else 1))

/-- T-0.1, s. 69.3.1. Identifies the cash-register treatment gateway. -/
def cashRegisterSpecialRoundingGateway (law : Applicability)
    (registrant routinelyUsesRegisterForTax registerMeetsStatutoryCondition : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant ∧ routinelyUsesRegisterForTax ∧ registerMeetsStatutoryCondition)

/-- T-0.1, s. 69.4.1. One percent penalty for misusing cash-register rules. -/
def improperRoundingPenalty (law : Applicability)
    (misappliedSection6931 : Prop)
    (taxCollected penalty : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (misappliedSection6931 ∧ penalty = taxCollected / 100)

/-- T-0.1, s. 69.5. Zero tax for qualifying single-coin supply costing no more than 25 cents. -/
def singleCoinTaxZero (law : Applicability)
    (mechanicalDevice acceptsOnlyOneCoin dispensesPropertyOrRendersService : Prop)
    (coinCents tax : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (mechanicalDevice ∧ acceptsOnlyOneCoin ∧ dispensesPropertyOrRendersService ∧ coinCents ≤ 25 ∧ tax = 0)

/-- T-0.1, s. 69.6. Permits computing tax on total stated consideration for two or more supplies. -/
def aggregateInvoiceTaxOption (law : Applicability)
    (supplyCount : Nat)
    (sameInvoiceAgreementOrReceipt : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (2 ≤ supplyCount ∧ sameInvoiceAgreementOrReceipt)

/-- T-0.1, s. 71. Identifies the gateway for coin-operated supply timing and payment deeming. -/
def coinOperatedSupplyGateway (law : Applicability)
    (supplyMadeThroughDevice considerationPaidThroughDevice : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (supplyMadeThroughDevice ∧ considerationPaidThroughDevice)

/-- T-0.1, s. 75. Identifies qualifying business transfer for joint election. -/
def businessSaleElectionGateway (law : Applicability)
    (businessOrPart suppliedByQualifyingSupplier recipientObtainsSubstantiallyAllNecessaryProperty : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (businessOrPart ∧ suppliedByQualifyingSupplier ∧ recipientObtainsSubstantiallyAllNecessaryProperty)

/-- T-0.1, s. 75.1. Identifies properly filed election branch. -/
def businessSaleElectionFilingGateway (law : Applicability)
    (jointElection filedWithinApplicableTime : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (jointElection ∧ filedWithinApplicableTime)

/-- T-0.1, s. 75.2. Excludes reasonably attributable goodwill consideration from covered sale tax. -/
def goodwillExcludedFromBusinessSaleTaxBase (law : Applicability)
    (qualifyingBusinessSale substantiallyAllNecessaryProperty : Prop)
    (total reasonablyAttributedGoodwill taxBase : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifyingBusinessSale ∧ substantiallyAllNecessaryProperty ∧ taxBase = total - reasonablyAttributedGoodwill)

end QuebecLaw.QuebecSalesTax.Provisions171To270
