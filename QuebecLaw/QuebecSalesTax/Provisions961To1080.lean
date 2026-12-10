import Std.Internal.Rat

namespace QuebecLaw.QuebecSalesTax.Provisions961To1080

open Std.Internal

/-- The caller verifies the edition and any governing transitional rules for the facts. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

/-- T-0.1, s. 350.16. Two grounds on which Minister may revoke a buyer designation. -/
def buyerDesignationRevocationGate (law : Applicability)
    (buyerDesignated applicationByBuyer violatedCondition : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (buyerDesignated ∧ (applicationByBuyer ∨ violatedCondition))

/-- T-0.1, s. 350.17. Identifies covered pass-through supply while buyer designation is effective. -/
def passThroughBuyerGateway (law : Applicability)
    (passThroughSupply propertyOrService buyerDesignationEffective : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (passThroughSupply ∧ propertyOrService ∧ buyerDesignationEffective)

/-- T-0.1, s. 350.17.1. Defines specified services using classified exceptions. -/
def specifiedServiceResidualClass (law : Applicability)
    (service listedException : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (service ∧ ¬ listedException)

/-- T-0.1, s. 350.17.2. Charity application to Minister using prescribed form and information. -/
def charityDesignationRequest (law : Applicability)
    (charity prescribedFormAndInformation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (charity ∧ prescribedFormAndInformation)

/-- T-0.1, s. 350.17.3. Models Minister's designation on written notice after application. -/
def charityDesignationWrittenNotice (law : Applicability)
    (validCharityApplication ministerWrittenDesignation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (validCharityApplication ∧ ministerWrittenDesignation)

/-- T-0.1, s. 350.17.4. Written revocation effective on first day of specified reporting period. -/
def charityRevocationEffectiveDate (law : Applicability)
    (ministerWrittenRevocation : Prop)
    (firstSpecifiedReportingDay effectiveDay : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (ministerWrittenRevocation ∧ effectiveDay = firstSpecifiedReportingDay)

/-- T-0.1, s. 350.23.1. Identifies property types and possession for added-property definition. -/
def addedPropertyGateway (law : Applicability)
    (corporealMovableOrSoftware inPossession satisfiesAddedPropertyConditions : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporealMovableOrSoftware ∧ inPossession ∧ satisfiesAddedPropertyConditions)

/-- T-0.1, s. 350.23.2. Ratio of qualifying non-basic cost to denominator for finished inventory. -/
def nonBasicFinishedInventoryFraction (law : Applicability)
    (nonBasicCost totalCost fraction : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (0 < totalCost ∧ fraction = nonBasicCost / totalCost)

/-- T-0.1, s. 350.23.3. Uses section 350.23.2 ratio with basic service costs included. -/
def totalFinishedInventoryFraction (law : Applicability)
    (totalAttributedCost totalCost fraction : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (0 < totalCost ∧ fraction = totalAttributedCost / totalCost)

/-- T-0.1, s. 350.23.4. Non-basic customer goods consideration divided by that consideration plus base values. -/
def nonBasicCustomerGoodsFraction (law : Applicability)
    (nonBasicConsideration baseValues fraction : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (0 < nonBasicConsideration + baseValues ∧ fraction = nonBasicConsideration / (nonBasicConsideration + baseValues))

/-- T-0.1, s. 350.23.5. Customer goods ratio with basic service amounts included. -/
def totalCustomerGoodsFraction (law : Applicability)
    (totalConsideration baseValues fraction : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (0 < totalConsideration + baseValues ∧ fraction = totalConsideration / (totalConsideration + baseValues))

/-- T-0.1, s. 350.23.6. Identifies shipping and value-added calculations subject to adjustment. -/
def associatedCalculationGateway (law : Applicability)
    (shippingRevenueOrValueAdded fiscalYear applicableAdjustment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (shippingRevenueOrValueAdded ∧ fiscalYear ∧ applicableAdjustment)

/-- T-0.1, s. 350.23.7. Threshold for authorization to use distribution centre certificate. -/
def shippingCertificateAuthorizationGateway (law : Applicability)
    (applied personRegistered exclusivelyCommercial : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (applied ∧ personRegistered ∧ exclusivelyCommercial)

/-- T-0.1, s. 350.23.8. Requires prescribed certificate authorization application. -/
def shippingAuthorizationApplicationForm (law : Applicability)
    (authorizationRequested prescribedFormAndInformation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (authorizationRequested → prescribedFormAndInformation)

/-- T-0.1, s. 350.23.9. Requires written notice of authorization. -/
def shippingCertificateWrittenNotice (law : Applicability)
    (ministerAuthorized gaveWrittenNotice : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (ministerAuthorized → gaveWrittenNotice)

/-- T-0.1, s. 350.23.10. Identifies authorization and statutory ground for revocation. -/
def shippingAuthorizationRevocationGateway (law : Applicability)
    (authorizationUnder350237 ministerialRevocationGround : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (authorizationUnder350237 ∧ ministerialRevocationGround)

/-- T-0.1, s. 350.23.11. Identifies default revocation subject to prior provision. -/
def deemedShippingAuthorizationRevocation (law : Applicability)
    (section3502310Overrides ordinaryTrigger : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ section3502310Overrides ∧ ordinaryTrigger)

/-- T-0.1, s. 350.23.12. Uses the earlier statutory day as the exclusive authorization boundary. -/
def shippingAuthorizationExpiry (law : Applicability)
    (revocationDay otherEndDay expiryBoundary : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (expiryBoundary = min revocationDay otherEndDay)

/-- T-0.1, s. 350.23.13. Bars earlier reacquisition of authorization. -/
def shippingReauthorizationDateRestriction (law : Applicability)
    (proposedEffectiveDate applicableMinimumDate : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (applicableMinimumDate ≤ proposedEffectiveDate)

/-- T-0.1, s. 350.42.3. Identifies compulsory deposit amount for container class. -/
def compulsoryContainerAmountGateway (law : Applicability)
    (returnableContainer statutoryClass compulsoryConsumerAmount : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (returnableContainer ∧ statutoryClass ∧ compulsoryConsumerAmount)

/-- T-0.1, s. 350.42.4. Identifies covered beverage supply for container-charge valuation. -/
def filledContainerTaxableBeverageGate (law : Applicability)
    (taxableSupply zeroRated beverageFilledAndSealedReturnableContainer : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (taxableSupply ∧ ¬ zeroRated ∧ beverageFilledAndSealedReturnableContainer)

/-- T-0.1, s. 350.42.5. Identifies covered empty container or compacted material supply. -/
def emptyContainerSupplyGateway (law : Applicability)
    (usedAndEmpty returnableContainerOrCompactMaterial section350426Exception : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (usedAndEmpty ∧ returnableContainerOrCompactMaterial ∧ ¬ section350426Exception)

/-- T-0.1, s. 350.42.6. Two purposes expressly excluded from section 350.42.5. -/
def depositRulePurposeException (law : Applicability)
    (forSection1385 forSection152 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (forSection1385 ∨ forSection152)

/-- T-0.1, s. 350.42.7. Identifies beverage holdings affected by container adjustment. -/
def containedBeverageHoldingGate (law : Applicability)
    (filledAndSealed beverageInReturnableContainer hasReturnableCharge : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (filledAndSealed ∧ beverageInReturnableContainer ∧ hasReturnableCharge)

/-- T-0.1, s. 350.42.8. Computes net-tax addition on covered empty-container disposition. -/
def specifiedBeverageRetailerAddition (law : Applicability)
    (specifiedRetailer taxableValuationParagraphsApply disposedEmptyForConsideration boughtEmptyForConsideration : Prop)
    (factorA factorB addition : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (specifiedRetailer ∧ taxableValuationParagraphsApply ∧ disposedEmptyForConsideration ∧ ¬ boughtEmptyForConsideration ∧ addition = factorA * factorB)

/-- T-0.1, s. 350.44. Identifies operator and occupant subject to filing and posting duties. -/
def fleaMarketOperatorDutyGate (law : Applicability)
    (operator providesSpace fleaMarketOrSimilar occupant : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (operator ∧ providesSpace ∧ fleaMarketOrSimilar ∧ occupant)

/-- T-0.1, s. 350.45. Occupant must furnish listed information on request. -/
def fleaMarketOccupantInformationDuty (law : Applicability)
    (occupant operatorRequests coveredInformation furnished : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((occupant ∧ operatorRequests ∧ coveredInformation) → furnished)

/-- T-0.1, s. 350.46. One hundred dollars per day of classified filing or posting failure. -/
def fleaMarketFailurePenalty (law : Applicability)
    (days penalty : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (penalty = 100 * days)

/-- T-0.1, s. 350.48. Identifies goods excluded from clothing definition. -/
def clothingDefinitionExclusions (law : Applicability)
    (footwear jewellery : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (footwear ∨ jewellery)

/-- T-0.1, s. 350.49. Requires filing with return each reporting period. -/
def clothingManufacturerPeriodicFiling (law : Applicability)
    (clothingManufacturer filedRequiredReportWithReturn : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (clothingManufacturer → filedRequiredReportWithReturn)

/-- T-0.1, s. 350.50. Identifies one restaurant establishment branch. -/
def restaurantEstablishmentDefinitionGateway (law : Applicability)
    (placeLayOutForStatutoryServices : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (placeLayOutForStatutoryServices)

/-- T-0.1, s. 350.51. Identifies taxable meal outside zero-rating subject to invoicing rule. -/
def restaurantInvoiceTaxableMealGateway (law : Applicability)
    (restaurantOperator taxableMeal zeroRated : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (restaurantOperator ∧ taxableMeal ∧ ¬ zeroRated)

/-- T-0.1, s. 350.51.1. Identifies a covered person at or near the restaurant entrance. -/
def restaurantRelatedPersonInvoiceGateway (law : Applicability)
    (coveredEstablishment coveredPersonActivityAtOrNearEntrance : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredEstablishment ∧ coveredPersonActivityAtOrNearEntrance)

/-- T-0.1, s. 350.51.2. Identifies public service body excluded from section 350.51. -/
def publicServiceSmallSupplierExclusion (law : Applicability)
    (publicServiceBody smallSupplier : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (publicServiceBody ∧ smallSupplier)

/-- T-0.1, s. 350.52. Requires a register kept by prescribed means for covered operators. -/
def restaurantRegisterDuty (law : Applicability)
    (restaurantOperator registrant usesPrescribedDeviceForRegister : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((restaurantOperator ∧ registrant) → usesPrescribedDeviceForRegister)

/-- T-0.1, s. 350.52.1. Identifies linked establishment registrant for bookkeeping duty. -/
def restaurantRelatedRegistrantGateway (law : Applicability)
    (registrant coveredEstablishment coveredOrdinaryActivity : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant ∧ coveredEstablishment ∧ coveredOrdinaryActivity)

/-- T-0.1, s. 350.52.2. Identifies operator subject to supplemental duty absent exception. -/
def additionalRestaurantOperatorDutyGate (law : Applicability)
    (registrant restaurantOperator coveredEstablishment prescribedException : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant ∧ restaurantOperator ∧ coveredEstablishment ∧ ¬ prescribedException)

/-- T-0.1, s. 350.53. Identifies covered printing restrictions on operator or agent. -/
def coveredRestaurantInvoicePrintingRule (law : Applicability)
    (coveredRegistrantOrAgent printsCoveredInvoice compliesWithPrescribedLimits : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((coveredRegistrantOrAgent ∧ printsCoveredInvoice) → compliesWithPrescribedLimits)

/-- T-0.1, s. 350.54. Requires prescribed periodic report. -/
def restaurantPeriodicReport (law : Applicability)
    (coveredRegistrant filesPrescribedReportEachPeriod : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredRegistrant → filesPrescribedReportEachPeriod)

/-- T-0.1, s. 350.55. Identifies legal restrictions on prescribed restaurant equipment. -/
def restaurantDeviceCompliance (law : Applicability)
    (coveredRegistrant deviceInRestaurant compliesWithStatutoryDeviceRequirements : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((coveredRegistrant ∧ deviceInRestaurant) → compliesWithStatutoryDeviceRequirements)

/-- T-0.1, s. 350.56. Listed device work requires legal authorization. -/
def restaurantDeviceWorkAuthority (law : Applicability)
    (regulatedDeviceWork authorized : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (regulatedDeviceWork → authorized)

/-- T-0.1, s. 350.56.1. Requires authorization for covered services by persons other than specified registrants. -/
def restaurantDeviceServiceAuthorization (law : Applicability)
    (regulatedService existingCoveredRegistrant authorization : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((regulatedService ∧ ¬ existingCoveredRegistrant) → authorization)

/-- T-0.1, s. 350.56.2. Requires prescribed authorization request to Minister. -/
def restaurantAuthorizationApplication (law : Applicability)
    (authorizationRequested prescribedFormAndInformation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (authorizationRequested → prescribedFormAndInformation)

/-- T-0.1, s. 350.56.3. Identifies grounds for suspension, revocation or refusal. -/
def restaurantAuthorizationSanctionGateway (law : Applicability)
    (classifiedDisqualifyingGround : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (classifiedDisqualifyingGround)

/-- T-0.1, s. 350.56.4. Identifies applicant conditions for ministerial decision. -/
def restaurantAuthorizationApplicantGateway (law : Applicability)
    (classifiedApplicantOrConnectedPerson disqualifiedAtRelevantTime : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (classifiedApplicantOrConnectedPerson ∧ disqualifiedAtRelevantTime)

/-- T-0.1, s. 350.56.5. Ordinary suspension or revocation effective on notification. -/
def ordinaryDeviceAuthorizationSanctionStart (law : Applicability)
    (noticeDate effectiveDate : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (effectiveDate = noticeDate)

/-- T-0.1, s. 350.56.6. Identifies special effective-date branch. -/
def exceptionalAuthorizationRevocationGate (law : Applicability)
    (listedGroundUnder350563Paragraphs2To6 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (listedGroundUnder350563Paragraphs2To6)

/-- T-0.1, s. 350.57. Identifies exemption under Minister's terms. -/
def restaurantRequirementsExemptionGate (law : Applicability)
    (exemptionByMinister termConditionsMet : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (exemptionByMinister ∧ termConditionsMet)

/-- T-0.1, s. 350.58. Three penalty groups for classified breaches. -/
def restaurantNoncompliancePenalty (law : Applicability)
    (statutoryGroup penalty : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ ((statutoryGroup = 1 ∧ penalty = 100) ∨ (statutoryGroup = 2 ∧ penalty = 300) ∨ (statutoryGroup = 3 ∧ penalty = 200))

/-- T-0.1, s. 350.59. Identifies proceedings subject to the evidentiary rule. -/
def coveredRestaurantProsecutionEvidence (law : Applicability)
    (proceedingUnderTaxAdministration603 references35053 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (proceedingUnderTaxAdministration603 ∧ references35053)

/-- T-0.1, s. 350.60. Identifies eligible employee affidavit in covered proceedings. -/
def restaurantAgencyAffidavitGateway (law : Applicability)
    (proceedingUnder35059 affidavitByAgencyEmployee : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (proceedingUnder35059 ∧ affidavitByAgencyEmployee)

/-- T-0.1, s. 350.60.1. Disapplies older division when Division XXII.1 applies. -/
def restaurantDivisionPriority (law : Applicability)
    (division221Applies oldDivisionApplies : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (division221Applies → ¬ oldDivisionApplies)

/-- T-0.1, s. 350.60.2. Identifies one covered establishment branch. -/
def newRestaurantEstablishmentDefinitionGateway (law : Applicability)
    (placeOrdinarilySetOutForCoveredService : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (placeOrdinarilySetOutForCoveredService)

/-- T-0.1, s. 350.60.3. Requires compliant equipment in covered establishment. -/
def newRestaurantEquipmentDuty (law : Applicability)
    (coveredOperator equipsEstablishmentAsRequired : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredOperator → equipsEstablishmentAsRequired)

/-- T-0.1, s. 350.60.4. Identifies covered registrant meal supply. -/
def registeredRestaurantMealSupply (law : Applicability)
    (restaurantOperator registrant taxableMeal zeroRated : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (restaurantOperator ∧ registrant ∧ taxableMeal ∧ ¬ zeroRated)

/-- T-0.1, s. 350.60.5. Identifies associated registrant activity subject to new rules. -/
def relatedRestaurantRegistrantGateway (law : Applicability)
    (registrant coveredEstablishment coveredActivity : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant ∧ coveredEstablishment ∧ coveredActivity)

/-- T-0.1, s. 350.60.6. Identifies nonregistrant operator making covered taxable meal supply. -/
def unregisteredRestaurantMealSupply (law : Applicability)
    (restaurantOperator registrant taxableMeal zeroRated : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (restaurantOperator ∧ ¬ registrant ∧ taxableMeal ∧ ¬ zeroRated)

/-- T-0.1, s. 350.60.7. Identifies restaurant operator subject to special requirement. -/
def specialRestaurantNoticeGateway (law : Applicability)
    (operator coveredEstablishmentUnderSecondParagraph : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (operator ∧ coveredEstablishmentUnderSecondParagraph)

/-- T-0.1, s. 350.60.8. Identifies operator subject to supplemental duty. -/
def supplementalNewRestaurantDutyGateway (law : Applicability)
    (operator registrant coveredEstablishment prescribedException : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (operator ∧ registrant ∧ coveredEstablishment ∧ ¬ prescribedException)

/-- T-0.1, s. 350.60.9. Requires legal invoice transmission or printing method. -/
def restaurantElectronicInvoiceCompliance (law : Applicability)
    (coveredPersonOrAgent issuesInvoice compliantMethod : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((coveredPersonOrAgent ∧ issuesInvoice) → compliantMethod)

/-- T-0.1, s. 350.60.10. Requires compliance with authorized requests. -/
def restaurantAuthorizedRequestDuty (law : Applicability)
    (coveredPerson authorizedPersonRequests compliedWithStatutoryDuty : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((coveredPerson ∧ authorizedPersonRequests) → compliedWithStatutoryDuty)

/-- T-0.1, s. 350.60.11. Recognizes conditional statutory exemption. -/
def newRestaurantExemptionGate (law : Applicability)
    (ministerGranted conditionsMet : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (ministerGranted ∧ conditionsMet)

/-- T-0.1, s. 350.60.12. Identifies new restaurant breaches subject to penalties. -/
def newRestaurantPenaltyGateway (law : Applicability)
    (failedListedInvoiceOrTransmissionDuty : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (failedListedInvoiceOrTransmissionDuty)

/-- T-0.1, s. 350.60.13. Identifies proceedings governed by new evidentiary provision. -/
def newRestaurantProsecutionGateway (law : Applicability)
    (proceedingUnderTaxAdministration603 refersTo350609 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (proceedingUnderTaxAdministration603 ∧ refersTo350609)

/-- T-0.1, s. 350.60.14. Identifies covered Agency affidavit. -/
def newRestaurantAffidavitGateway (law : Applicability)
    (proceedingUnder3506013 agencyEmployeeAffidavit : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (proceedingUnder3506013 ∧ agencyEmployeeAffidavit)

/-- T-0.1, s. 350.60.15. Fine range for classified offences under this provision. -/
def newRestaurantOrdinaryFineRange (law : Applicability)
    (classifiedOffence : Prop)
    (fine : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (classifiedOffence ∧ 1000 ≤ fine ∧ fine ≤ 10000)

/-- T-0.1, s. 350.60.16. Fine range for more serious classified offences under this provision. -/
def newRestaurantHigherFineRange (law : Applicability)
    (classifiedOffence : Prop)
    (fine : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (classifiedOffence ∧ 2500 ≤ fine ∧ fine ≤ 250000)

/-- T-0.1, s. 350.61. Requires compliant equipment in vehicles used for taxi business. -/
def taxiEquipmentRequirement (law : Applicability)
    (engagedInTaxiBusiness vehicleUsedInBusiness compliantEquipment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((engagedInTaxiBusiness ∧ vehicleUsedInBusiness) → compliantEquipment)

/-- T-0.1, s. 350.62. Identifies taxi transportation invoicing coverage. -/
def taxiTransportInvoiceGateway (law : Applicability)
    (taxiBusiness taxablePassengerTransport prescribedException : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (taxiBusiness ∧ taxablePassengerTransport ∧ ¬ prescribedException)

/-- T-0.1, s. 350.63. Limits invoice and credit-note methods for covered suppliers and agents. -/
def taxiInvoiceLegalMethod (law : Applicability)
    (coveredTaxiSupplierOrAgent printsOrTransmitsInvoiceOrNote meetsStatutoryMethod : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((coveredTaxiSupplierOrAgent ∧ printsOrTransmitsInvoiceOrNote) → meetsStatutoryMethod)

/-- T-0.1, s. 350.64. Conditional exemption from covered taxi requirements. -/
def taxiExemptionGateway (law : Applicability)
    (ministerGrantedExemption satisfiedConditions : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (ministerGrantedExemption ∧ satisfiedConditions)

/-- T-0.1, s. 350.65. Sets $300 penalty in first group. -/
def taxiFirstPenaltyAmount (law : Applicability)
    (coveredFirstGroupFailure : Prop)
    (penalty : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredFirstGroupFailure ∧ penalty = 300)

/-- T-0.1, s. 350.66. Identifies proceedings for taxi invoice evidentiary rule. -/
def taxiProsecutionGateway (law : Applicability)
    (underTaxAdministration603 refersTo35063 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (underTaxAdministration603 ∧ refersTo35063)

/-- T-0.1, s. 350.67. Identifies covered employee affidavit. -/
def taxiAgencyAffidavitGateway (law : Applicability)
    (proceedingUnder35066 agencyEmployeeAffidavit : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (proceedingUnder35066 ∧ agencyEmployeeAffidavit)

/-- T-0.1, s. 350.68. Requires prescribed display in taxi vehicle. -/
def taxiVehicleDisplay (law : Applicability)
    (coveredPerson usedForBusiness prescribedDisplayPresent : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((coveredPerson ∧ usedForBusiness) → prescribedDisplayPresent)

/-- T-0.1, s. 350.69. Requires prescribed information and signatures. -/
def taxiRequiredSignedDocument (law : Applicability)
    (coveredTaxiPerson recordedPrescribedInfo ownSignature otherSignatureRequired otherSignature : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredTaxiPerson ∧ recordedPrescribedInfo ∧ ownSignature ∧ (otherSignatureRequired → otherSignature))

/-- T-0.1, s. 350.70. Requires production on authorized request. -/
def taxiDocumentProduction (law : Applicability)
    (coveredDriverOrPerson authorizedRequest producedDocument : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((coveredDriverOrPerson ∧ authorizedRequest) → producedDocument)

/-- T-0.1, s. 350.71. Identifies verification power and statutory grounds. -/
def taxiVerificationAuthorizationGateway (law : Applicability)
    (ministerAuthorized believesVehicleUsedInCoveredBusiness : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (ministerAuthorized ∧ believesVehicleUsedInCoveredBusiness)

/-- T-0.1, s. 350.72. Identifies scope gateway for examination power. -/
def taxiExaminationAuthorizationGateway (law : Applicability)
    (ministerAuthorized believesVehicleUsedInCoveredBusiness : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (ministerAuthorized ∧ believesVehicleUsedInCoveredBusiness)

/-- T-0.1, s. 350.73. Identifies authorization and reasonable grounds for specified inspection. -/
def taxiOffenceExaminationGateway (law : Applicability)
    (ministerAuthorized reasonableGroundsOffenceUnder35078 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (ministerAuthorized ∧ reasonableGroundsOffenceUnder35078)

/-- T-0.1, s. 350.74. Identifies statutory basis for requests during verification. -/
def taxiVerificationRequestGateway (law : Applicability)
    (ministerAuthorized verificationUnder35071To35073 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (ministerAuthorized ∧ verificationUnder35071To35073)

/-- T-0.1, s. 350.75. Identifies cases engaging vehicle removal power. -/
def taxiImproperStopRemovalGateway (law : Applicability)
    (caseUnder35072Or35073 vehicleStoppedInContravention : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (caseUnder35072Or35073 ∧ vehicleStoppedInContravention)

/-- T-0.1, s. 350.76. Fine range for enumerated taxi offences. -/
def taxiOrdinaryFineRange (law : Applicability)
    (classifiedOffence : Prop)
    (fine : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (classifiedOffence ∧ 1000 ≤ fine ∧ fine ≤ 10000)

/-- T-0.1, s. 350.77. Fine range for classified offences under this section. -/
def taxiHigherFineRange (law : Applicability)
    (classifiedOffence : Prop)
    (fine : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (classifiedOffence ∧ 2500 ≤ fine ∧ fine ≤ 250000)

/-- T-0.1, s. 350.78. Identifies linked offences for statutory inspection provisions. -/
def taxiSpecifiedOffenceLink (law : Applicability)
    (offenceFromListedSet : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (offenceFromListedSet)

/-- T-0.1, s. 351. Sixty-day export deadline and major eligibility criteria for nonresident rebate. -/
def nonresidentExportRebateGateway (law : Applicability)
    (nonresidentCanada consumer corporealMovable primarilyUsedOutsideQuebec excludedProperty : Prop)
    (daysFromDelivery : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (nonresidentCanada ∧ ¬ consumer ∧ corporealMovable ∧ primarilyUsedOutsideQuebec ∧ ¬ excludedProperty ∧ daysFromDelivery ≤ 60)

/-- T-0.1, s. 352. Canadian rebate gateway with thirty-day deadline excluding qualifying storage time. -/
def canadianInterprovincialRebateGateway (law : Applicability)
    (residentCanada qualifyingSaleInQuebec shippedToOtherProvinceOrTerritory prescribedConditions : Prop)
    (nonStorageDaysAfterDelivery : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (residentCanada ∧ qualifyingSaleInQuebec ∧ shippedToOtherProvinceOrTerritory ∧ prescribedConditions ∧ nonStorageDaysAfterDelivery ≤ 30)

end QuebecLaw.QuebecSalesTax.Provisions961To1080
