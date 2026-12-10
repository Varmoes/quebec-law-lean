import Std.Internal.Rat

namespace QuebecLaw.QuebecSalesTax.Provisions086To170

open Std.Internal

/-- The caller verifies the edition and any governing transitional rules for the facts. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

/-- T-0.1, s. 22.17.1. Models the first-ticket continuous-journey route to Québec supply. -/
def continuousPassengerJourneyTicketBranch (law : Applicability)
    (ticketForFirstServiceSpecifiesOrigin originInQuebec endAndStopoversInCanada : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (ticketForFirstServiceSpecifiesOrigin ∧ originInQuebec ∧ endAndStopoversInCanada)

/-- T-0.1, s. 22.17.2. Identifies the pass and its passenger service for the place-of-supply rule. -/
def transportPassGateway (law : Applicability)
    (incorporealPassOrSimilar providesPassengerTransport : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (incorporealPassOrSimilar ∧ providesPassengerTransport)

/-- T-0.1, s. 22.17.3. Models the onboard supply made available during an intra-Québec leg. -/
def onboardQuebecSupply (law : Applicability)
    (notPassengerTransport suppliedOnboard passengerTransportBusiness legBeginsQuebec legEndsQuebec madeAvailableDuringLeg : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (notPassengerTransport ∧ suppliedOnboard ∧ passengerTransportBusiness ∧ legBeginsQuebec ∧ legEndsQuebec ∧ madeAvailableDuringLeg)

/-- T-0.1, s. 22.18. Models the linked-supply condition for classified ancillary services. -/
def relatedPassengerServiceGateway (law : Applicability)
    (coveredRelatedService sameSupplier relatedPassengerSupplyInQuebec : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredRelatedService ∧ sameSupplier ∧ relatedPassengerSupplyInQuebec)

/-- T-0.1, s. 22.18.1. Links specified ticket or reservation services to the same supplier’s passenger service. -/
def ticketServiceGateway (law : Applicability)
    (issuingOrChangingTicketVoucherOrReservation sameSupplier underlyingSupplyInQuebec : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (issuingOrChangingTicketVoucherOrReservation ∧ sameSupplier ∧ underlyingSupplyInQuebec)

/-- T-0.1, s. 22.19. Ordinary freight place rule based on destination. -/
def freightDestinationQuebec (law : Applicability)
    (destinationInQuebec specialMailRuleApplies : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (destinationInQuebec ∧ ¬ specialMailRuleApplies)

/-- T-0.1, s. 22.21. Classifies the permit imprint from authorization and evidentiary purpose. -/
def exclusivePostagePermitGateway (law : Applicability)
    (postageEvidence authorizedForExclusiveUse : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (postageEvidence ∧ authorizedForExclusiveUse)

/-- T-0.1, s. 22.22. Models the mail service branch including bill-of-lading and $5 outside-address exceptions. -/
def ordinaryPrepaidMailQuebec (law : Applicability)
    (authorizedStampOrItem noBusinessReplyIndicia deliveredInQuebec paysPostage billOfLading destinationOutsideQuebec : Prop)
    (consideration : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (authorizedStampOrItem ∧ noBusinessReplyIndicia ∧ deliveredInQuebec ∧ paysPostage ∧ ¬ billOfLading ∧ ¬ (5 ≤ consideration ∧ destinationOutsideQuebec))

/-- T-0.1, s. 22.23. Identifies supply subject to the postage-meter rule. -/
def meterImpressionGateway (law : Applicability)
    (canadaPostMailService paidByMeterImpression : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (canadaPostMailService ∧ paidByMeterImpression)

/-- T-0.1, s. 22.24. Identifies mail service outside a bill of lading paid by permit imprint. -/
def permitImprintMailGateway (law : Applicability)
    (canadaPostMailService permitImprint billOfLading : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (canadaPostMailService ∧ permitImprint ∧ ¬ billOfLading)

/-- T-0.1, s. 22.25. Selects ordinary facility location for qualifying accounts and initiation location otherwise. -/
def billingLocationQuebec (law : Applicability)
    (qualifyingRecipientAccount : Bool)
    (facilityOrdinarilyInQuebec facilityInitiatingInQuebec : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (if qualifyingRecipientAccount then facilityOrdinarilyInQuebec else facilityInitiatingInQuebec)

/-- T-0.1, s. 22.26. Identifies the services using ordinary telecommunications place rules. -/
def ordinaryTelecommunicationsGateway (law : Applicability)
    (telecommunicationService soleAccessUnder2227 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (telecommunicationService ∧ ¬ soleAccessUnder2227)

/-- T-0.1, s. 22.27. Models deemed Québec location for sole access between Québec and the rest of Canada. -/
def soleChannelAccessQuebec (law : Applicability)
    (soleAccess channelFromQuebec otherEndpointInCanadaOutsideQuebec : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (soleAccess ∧ channelFromQuebec ∧ otherEndpointInCanadaOutsideQuebec)

/-- T-0.1, s. 22.28. Identifies listed deemed-property supplies subject to the overriding location rule. -/
def deemedPropertySupplyOverride (law : Applicability)
    (listedDeemingProvision : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (listedDeemingProvision)

/-- T-0.1, s. 22.29. Recognizes an overriding Québec place rule elsewhere in the Act. -/
def otherProvisionQuebecOverride (law : Applicability)
    (otherwiseDeemedQuebec : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (otherwiseDeemedQuebec)

/-- T-0.1, s. 22.30. Prescribed property or service supply deemed in Québec. -/
def prescribedQuebecSupply (law : Applicability)
    (prescribedSupply : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (prescribedSupply)

/-- T-0.1, s. 22.31. Prescribed service deemed supplied outside Québec. -/
def prescribedOutsideQuebecService (law : Applicability)
    (prescribedService : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (prescribedService)

/-- T-0.1, s. 22.32. Deems outside Québec where the named provisions do not deem Québec supply. -/
def residualOutsideQuebec (law : Applicability)
    (deemedQuebecUnderListedProvisions : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ deemedQuebecUnderListedProvisions)

/-- T-0.1, s. 22.32.1. Models seven-day evidence gate and statutory exclusion input. -/
def roadVehicleOutOfProvinceRegistration (law : Applicability)
    (soldInQuebec evidenceSatisfactory permanentRegistrationInOtherProvince byRecipientOrAgent excludedSale : Prop)
    (daysFromDelivery : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (soldInQuebec ∧ evidenceSatisfactory ∧ permanentRegistrationInOtherProvince ∧ byRecipientOrAgent ∧ daysFromDelivery ≤ 7 ∧ ¬ excludedSale)

/-- T-0.1, s. 23. Models ordinary nonresident deeming outside Québec, subject to classified exceptions. -/
def nonresidentSupplyGateway (law : Applicability)
    (placeInQuebec movablePropertyOrService supplierNotResident exceptionApplies : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (placeInQuebec ∧ movablePropertyOrService ∧ supplierNotResident ∧ ¬ exceptionApplies)

/-- T-0.1, s. 23.1. Identifies unreleased property for the deemed place of supply. -/
def unreleasedCustomsGoods (law : Applicability)
    (propertyUnderExcise144 releasedUnderCustomsAct : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (propertyUnderExcise144 ∧ ¬ releasedUnderCustomsAct)

/-- T-0.1, s. 24.1. Overrides residual and nonresident rules for prescribed shipments to Québec. -/
def prescribedMailOrderSupply (law : Applicability)
    (prescribedCorporealMovable registrant sentByMailOrCourier recipientAddressInQuebec : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (prescribedCorporealMovable ∧ registrant ∧ sentByMailOrCourier ∧ recipientAddressInQuebec)

/-- T-0.1, s. 24.2. Identifies an outbound freight branch of the outside-Québec rule. -/
def crossBorderFreightCategory (law : Applicability)
    (freightService movesCorporealMovableProperty departsCanada : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (freightService ∧ movesCorporealMovableProperty ∧ departsCanada)

/-- T-0.1, s. 24.3. Classifies conduit transmission subject to ordinary non-transport deeming. -/
def transmissionCommodityOutsideTreatment (law : Applicability)
    (continuousTransmissionCommodity travelsThroughConduit enumeratedException : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (continuousTransmissionCommodity ∧ travelsThroughConduit ∧ ¬ enumeratedException)

/-- T-0.1, s. 25. Identifies businesses with establishments inside and outside Québec. -/
def crossEstablishmentBusinessGateway (law : Applicability)
    (businessThroughQuebecPermanentEstablishment businessThroughForeignOrOtherPermanentEstablishment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (businessThroughQuebecPermanentEstablishment ∧ businessThroughForeignOrOtherPermanentEstablishment)

/-- T-0.1, s. 26. Identifies dual-establishment business under section 18.0.1. -/
def importedSupplyCrossEstablishmentGate (law : Applicability)
    (businessThroughQuebecPermanentEstablishment businessThroughOtherPermanentEstablishment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (businessThroughQuebecPermanentEstablishment ∧ businessThroughOtherPermanentEstablishment)

/-- T-0.1, s. 26.0.1. Models the use condition and classified listed categories of incorporeal capital. -/
def incorporealCapitalUseGate (law : Applicability)
    (specifiedPerson consumedOrUsedByPerson classifiedListedCapital : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (specifiedPerson ∧ consumedOrUsedByPerson ∧ classifiedListedCapital)

/-- T-0.1, s. 26.0.2. Specified-person class during a taxation year. -/
def specifiedPersonDualEstablishment (law : Applicability)
    (financialInstitution outsideCanadaEstablishmentBusiness quebecEstablishmentBusiness : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ financialInstitution ∧ outsideCanadaEstablishmentBusiness ∧ quebecEstablishmentBusiness)

/-- T-0.1, s. 26.0.3. Identifies resources for the internal-use classification. -/
def internalUseResourceGate (law : Applicability)
    (specifiedPerson supportOrIncorporealResource statutoryUse : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (specifiedPerson ∧ supportOrIncorporealResource ∧ statutoryUse)

/-- T-0.1, s. 26.0.4. Identifies the trigger for support-resource deeming under section 18. -/
def internalSupportUseDeemingTrigger (law : Applicability)
    (specifiedPerson internalUseOfSupportResource : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (specifiedPerson ∧ internalUseOfSupportResource)

/-- T-0.1, s. 26.0.5. Identifies the trigger for incorporeal-resource deeming. -/
def internalIncorporealUseDeemingTrigger (law : Applicability)
    (specifiedPerson internalUseOfIncorporealResource : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (specifiedPerson ∧ internalUseOfIncorporealResource)

/-- T-0.1, s. 26.1. Identifies the branch using section 11.2 permanent establishment. -/
def quebecResidentPermanentEstablishmentReference (law : Applicability)
    (quebecResident otherwiseThanSpecifiedDeeming : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (quebecResident ∧ otherwiseThanSpecifiedDeeming)

/-- T-0.1, s. 26.2. Incorporates federal external-charge definition. -/
def externalChargeReference (law : Applicability)
    (classifiedUnderExcise217 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (classifiedUnderExcise217)

/-- T-0.1, s. 26.3. Identifies election-based recipient deeming branch. -/
def qualifyingTaxpayerWithElection (law : Applicability)
    (qualifyingTaxpayer quebecResident electedUnderExcise2172 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifyingTaxpayer ∧ quebecResident ∧ electedUnderExcise2172)

/-- T-0.1, s. 26.4. Identifies residual taxpayer recipient-deeming rule. -/
def qualifyingTaxpayerWithoutElectionRule (law : Applicability)
    (qualifyingTaxpayer quebecResident section263Applies : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifyingTaxpayer ∧ quebecResident ∧ ¬ section263Applies)

/-- T-0.1, s. 26.5. Separate deemed-residence gateway for sections 26.3–26.4. -/
def qualifyingTaxpayerResidenceGate (law : Applicability)
    (qualifyingTaxpayer meetsSection265Criteria : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifyingTaxpayer ∧ meetsSection265Criteria)

/-- T-0.1, s. 27. Deems supply at agreement formation. -/
def agreementSupplyTime (law : Applicability)
    (agreementToProvidePropertyOrService : Prop)
    (agreementDate deemedSupplyDate : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (agreementToProvidePropertyOrService ∧ agreementDate = deemedSupplyDate)

/-- T-0.1, s. 28. Identifies security transfer treated under the special rule. -/
def securityTransferGateway (law : Applicability)
    (agreementForDebtOrObligation transferredPropertyOrInterest asSecurity : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (agreementForDebtOrObligation ∧ transferredPropertyOrInterest ∧ asSecurity)

/-- T-0.1, s. 29. Identifies covered public sector services or intellectual-property licences. -/
def publicSectorServiceOrLicenceGateway (law : Applicability)
    (publicSectorSupplier service orListedLicence : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (publicSectorSupplier ∧ (service ∨ orListedLicence))

/-- T-0.1, s. 29.1. Identifies covered government and mandatary directions of supply. -/
def governmentMandatarySupplyGateway (law : Applicability)
    (governmentToPrescribedMandatary prescribedMandataryToEligibleRecipient : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (governmentToPrescribedMandatary ∨ prescribedMandataryToEligibleRecipient)

/-- T-0.1, s. 30. Classifies such use or right-to-use as a supply of the applicable property type. -/
def leaseUseAsSupplyOfProperty (law : Applicability)
    (leaseLicenceOrSimilar rightToUse immovableOrCorporealMovable : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (leaseLicenceOrSimilar ∧ rightToUse ∧ immovableOrCorporealMovable)

/-- T-0.1, s. 30.0.1. Deems electronically delivered movable property incorporeal. -/
def electronicMovableDeemedIncorporeal (law : Applicability)
    (movableSupplied deliveredElectronically deemedIncorporeal : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((movableSupplied ∧ deliveredElectronically) → deemedIncorporeal)

/-- T-0.1, s. 31. Identifies supplies containing both defined property portions. -/
def mixedImmovableSupplyGateway (law : Applicability)
    (immovableSupply includesParagraph1Property includesParagraph2Property : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (immovableSupply ∧ includesParagraph1Property ∧ includesParagraph2Property)

/-- T-0.1, s. 32. Identifies covered sale of a residential complex with an addition. -/
def complexAdditionSaleGateway (law : Applicability)
    (builderOfAddition multiUnitComplexOrInterest sold taxableApartFromSection : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (builderOfAddition ∧ multiUnitComplexOrInterest ∧ sold ∧ taxableApartFromSection)

/-- T-0.1, s. 32.1. Identifies increased-area residential trailer park supply. -/
def expandedTrailerParkSaleGateway (law : Applicability)
    (increasedParkArea suppliedParkOrInterest : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (increasedParkArea ∧ suppliedParkOrInterest)

/-- T-0.1, s. 32.2. Models separate supply for eligible property payment period. -/
def propertyBillingPeriodSupply (law : Applicability)
    (leaseLicenceOrSimilar paymentAttributedToPeriod deemedSeparateSupply : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((leaseLicenceOrSimilar ∧ paymentAttributedToPeriod) → deemedSeparateSupply)

/-- T-0.1, s. 32.2.1. Identifies a lease purchase option subject to separate treatment. -/
def leasePurchaseOptionGateway (law : Applicability)
    (corporealMovable leaseLicenceOrSimilar exercisedContractOption : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporealMovable ∧ leaseLicenceOrSimilar ∧ exercisedContractOption)

/-- T-0.1, s. 32.3. Models earliest billing period supply date. -/
def serviceBillingPeriodSupplyDate (law : Applicability)
    (periodWithinContractualPerformance : Prop)
    (periodStart dueDay paidDay deemedDay : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (periodWithinContractualPerformance ∧ deemedDay = min periodStart (min dueDay paidDay))

/-- T-0.1, s. 32.4. Identifies taxable immovable spanning Québec and another Canadian location. -/
def splitImmovableTerritorialGateway (law : Applicability)
    (taxableImmovableSupply partInQuebec partElsewhereInCanada : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (taxableImmovableSupply ∧ partInQuebec ∧ partElsewhereInCanada)

/-- T-0.1, s. 32.5. Identifies composite freight case for separate tax calculation. -/
def freightTaxCalculationGateway (law : Applicability)
    (section16FreightSupply containsCoveredFreightComponent : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (section16FreightSupply ∧ containsCoveredFreightComponent)

/-- T-0.1, s. 32.6. Identifies statutory telecommunications channel forms. -/
def telecommunicationsChannelDefinition (law : Applicability)
    (circuit line frequency channel partialChannel equivalentMeans : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (circuit ∨ line ∨ frequency ∨ channel ∨ partialChannel ∨ equivalentMeans)

/-- T-0.1, s. 32.7. Identifies sole-access channel service for special tax calculation. -/
def soleAccessChargePeriodGateway (law : Applicability)
    (telecommunicationSupply soleRecipientChannelAccess : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (telecommunicationSupply ∧ soleRecipientChannelAccess)

/-- T-0.1, s. 33. Deems usual packaging part of the property supplied. -/
def usualContainerPartOfProperty (law : Applicability)
    (corporealMovable usualCoverOrContainer includedInPropertySupply : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((corporealMovable ∧ usualCoverOrContainer) → includedInPropertySupply)

/-- T-0.1, s. 34. Models ancillary item bundled with the principal supply. -/
def incidentalSupplyBundling (law : Applicability)
    (suppliedTogether singleConsideration reasonablyIncidental : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (suppliedTogether ∧ singleConsideration ∧ reasonablyIncidental)

/-- T-0.1, s. 35. Identifies mixed supply subject to special financial-service rule. -/
def combinedFinancialSupplyGateway (law : Applicability)
    (financialService pairedWithNonFinancialServiceOrNonCapitalProperty : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (financialService ∧ pairedWithNonFinancialServiceOrNonCapitalProperty)

/-- T-0.1, s. 36. Identifies a security carrying linked rights. -/
def securityAssociatedRightsGateway (law : Applicability)
    (stockDebtSecurity ownershipConveysRight : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (stockDebtSecurity ∧ ownershipConveysRight)

/-- T-0.1, s. 39. Identifies rebate discount transaction outside section 35. -/
def discountedTaxRebateGateway (law : Applicability)
    (qualifyingDiscounter paidToAcquireTaxRefundRight : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifyingDiscounter ∧ paidToAcquireTaxRefundRight)

/-- T-0.1, s. 39.1. Classifies one qualifying feed category. -/
def livestockFeedGrainBranch (law : Applicability)
    (grainOrSeedUnder178 usedAsFeedForEligibleLivestock : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (grainOrSeedUnder178 ∧ usedAsFeedForEligibleLivestock)

/-- T-0.1, s. 39.2. Identifies bundled feedlot service and feed consideration. -/
def feedlotSupplyGateway (law : Applicability)
    (feedlotIsFarmingBusiness suppliedService feedAmountIncluded : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (feedlotIsFarmingBusiness ∧ suppliedService ∧ feedAmountIncluded)

/-- T-0.1, s. 39.3. Models the legal evidentiary basis of estimated mineral reserves. -/
def mineralReserveClassification (law : Applicability)
    (geologicalAndEngineeringData reasonableCertainty : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (geologicalAndEngineeringData ∧ reasonableCertainty)

/-- T-0.1, s. 39.4. Identifies written farmout agreement under the statute. -/
def writtenFarmoutGateway (law : Applicability)
    (writtenAgreement farmorAndFarmee coveredPropertyRight : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (writtenAgreement ∧ farmorAndFarmee ∧ coveredPropertyRight)

/-- T-0.1, s. 40. Models principal exploitative right categories deemed outside supply. -/
def naturalResourceRightsCategories (law : Applicability)
    (mineralRight peatRight forestryRight fisheryRight waterResourceRight : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (mineralRight ∨ peatRight ∨ forestryRight ∨ fisheryRight ∨ waterResourceRight)

/-- T-0.1, s. 41. Identifies right and circumstance limiting section 40. -/
def resourceRightsExemptionException (law : Applicability)
    (coveredRemovalOrEntryRight qualifyingStatutoryCase : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredRemovalOrEntryRight ∧ qualifyingStatutoryCase)

/-- T-0.1, s. 41.0.1. Identifies ordinary non-auction mandate for statutory election. -/
def mandataryElectionGateway (law : Applicability)
    (registrant commercialActivity mandatary supplyByAuction : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant ∧ commercialActivity ∧ mandatary ∧ ¬ supplyByAuction)

/-- T-0.1, s. 41.0.2. Identifies collection-only mandate branch. -/
def collectionOnlyMandataryGateway (law : Applicability)
    (registrant actsForSupplier chargesAndCollects didNotMakeSupply : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant ∧ actsForSupplier ∧ chargesAndCollects ∧ didNotMakeSupply)

/-- T-0.1, s. 41.0.3. Models joint revocation in prescribed form. -/
def jointElectionRevocation (law : Applicability)
    (existingElection jointlyRevoked prescribedFormAndInformation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (existingElection ∧ jointlyRevoked ∧ prescribedFormAndInformation)

/-- T-0.1, s. 41.1. Identifies property and taxable supplies subject to the mandate rule. -/
def taxableCorporealMandatorGateway (law : Applicability)
    (corporealMovable supplyExempt supplyZeroRated : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporealMovable ∧ ¬ supplyExempt ∧ ¬ supplyZeroRated)

/-- T-0.1, s. 41.2. Identifies covered auctioneer acting for a mandator. -/
def auctioneerMandataryGateway (law : Applicability)
    (registrant actsAsAuctioneer actsAsMandatary commercialActivity : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant ∧ actsAsAuctioneer ∧ actsAsMandatary ∧ commercialActivity)

/-- T-0.1, s. 41.2.1. Identifies prescribed auctioned property supplied for a registrant. -/
def prescribedAuctionSupplyGateway (law : Applicability)
    (auctioneerRegistrant suppliedByAuction prescribedProperty onBehalfOfRegistrant : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (auctioneerRegistrant ∧ suppliedByAuction ∧ prescribedProperty ∧ onBehalfOfRegistrant)

/-- T-0.1, s. 41.6. Identifies supplied intangible property for the prescribed intermediary rule. -/
def prescribedRegistrantAgencyGateway (law : Applicability)
    (prescribedRegistrant commercialActivity behalfOfOtherPerson incorporealSupply : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (prescribedRegistrant ∧ commercialActivity ∧ behalfOfOtherPerson ∧ incorporealSupply)

/-- T-0.1, s. 41.7. Identifies the two copyright collection entity definitions by reference. -/
def copyrightCollectionDefinitions (law : Applicability)
    (classifiedCollectingBody classifiedCollectiveSociety : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (classifiedCollectingBody ∨ classifiedCollectiveSociety)

/-- T-0.1, s. 41.8. Deducts consideration exclusively attributable to the covered levy service. -/
def copyrightLevyServiceConsideration (law : Applicability)
    (coveredTaxableSupply includesLevyCollectionOrDistribution : Prop)
    (ordinary exclusivelyService adjusted : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredTaxableSupply ∧ includesLevyCollectionOrDistribution ∧ adjusted = ordinary - exclusivelyService)

end QuebecLaw.QuebecSalesTax.Provisions086To170
