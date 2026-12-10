import Std.Internal.Rat

namespace QuebecLaw.QuebecSalesTax.Provisions471To570

open Std.Internal

/-- The caller verifies the edition and any governing transitional rules for the facts. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

/-- T-0.1, s. 191.8. Zero-rating for qualifying testing or inspection service. -/
def testingServiceZeroRating (law : Applicability)
    (nonresident unregistered testsOrInspectsCorporealMovable solelyForService destroyedOrDiscarded : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (nonresident ∧ unregistered ∧ testsOrInspectsCorporealMovable ∧ solelyForService ∧ destroyedOrDiscarded)

/-- T-0.1, s. 191.9. Zero-rating for postal services supplied between specified businesses. -/
def postalServiceZeroRating (law : Applicability)
    (supplierPostalRegistrant recipientNonresident recipientUnregistered recipientPostalBusiness : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (supplierPostalRegistrant ∧ recipientNonresident ∧ recipientUnregistered ∧ recipientPostalBusiness)

/-- T-0.1, s. 191.9.1. Zero-rating for qualified telecommunications excluding wholly Québec transmission. -/
def telecommunicationZeroRating (law : Applicability)
    (supplierTelecomRegistrant recipientNonresident recipientUnregistered recipientTelecomBusiness emittedInQuebec receivedInQuebec : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (supplierTelecomRegistrant ∧ recipientNonresident ∧ recipientUnregistered ∧ recipientTelecomBusiness ∧ ¬ (emittedInQuebec ∧ receivedInQuebec))

/-- T-0.1, s. 191.10. Ordinary nonresident advisory and professional zero-rating with exclusions. -/
def nonresidentProfessionalServiceZeroRating (law : Applicability)
    (advisoryConsultingOrProfessional nonresident excludedSupply : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (advisoryConsultingOrProfessional ∧ nonresident ∧ ¬ excludedSupply)

/-- T-0.1, s. 191.10.1. Qualifying remote support zero-rating subject to professional and agency exclusions. -/
def remoteSupportZeroRating (law : Applicability)
    (supportForIndividuals byTelecommunications recipientNonresident recipientUnregistered recipientConsumer excludedFunction : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (supportForIndividuals ∧ byTelecommunications ∧ recipientNonresident ∧ recipientUnregistered ∧ ¬ recipientConsumer ∧ ¬ excludedFunction)

/-- T-0.1, s. 191.11. Classifies floating and unattached mobile homes as corporeal movables for the division. -/
def floatingAndUnattachedMobileHomes (law : Applicability)
    (floatingHome mobileHome unattachedToLand : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (floatingHome ∨ (mobileHome ∧ unattachedToLand))

/-- T-0.1, s. 192. Zero-rating for the part outside the taxable portion. -/
def tourPackageNontaxablePortion (law : Applicability)
    (tourPackagePart taxablePortion : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (tourPackagePart ∧ ¬ taxablePortion)

/-- T-0.1, s. 193. Identifies basic movement elements for continuous freight. -/
def continuousFreightMovementGateway (law : Applicability)
    (corporealMovableTransport byCarriers toSpecifiedDestination : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporealMovableTransport ∧ byCarriers ∧ toSpecifiedDestination)

/-- T-0.1, s. 194. Classifies covered passenger services potentially zero-rated. -/
def passengerTransportZeroRatingGateway (law : Applicability)
    (passengerTransportationService individualOrGroup coveredJourney : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (passengerTransportationService ∧ individualOrGroup ∧ coveredJourney)

/-- T-0.1, s. 195. Identifies the journey class relevant to section 194 paragraph 1 exception. -/
def passengerTransportExceptionGateway (law : Applicability)
    (partOfContinuousJourney outsideSavedJourneyClass : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (partOfContinuousJourney ∧ outsideSavedJourneyClass)

/-- T-0.1, s. 196. Identifies multi-carrier movements subject to deeming. -/
def multipleCarrierContinuousFreight (law : Applicability)
    (continuousFreightMovement multipleCarriers suppliesDuringMovement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (continuousFreightMovement ∧ multipleCarriers ∧ suppliesDuringMovement)

/-- T-0.1, s. 197. Captures carrier supply and qualifying route as zero-rating gateway. -/
def carrierFreightZeroRatingGateway (law : Applicability)
    (supplyByCarrier freightTransportation coveredFreightRoute : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (supplyByCarrier ∧ freightTransportation ∧ coveredFreightRoute)

/-- T-0.1, s. 197.1. Air ambulance zero-rating for transport to or from outside Québec. -/
def airAmbulanceZeroRatingGateway (law : Applicability)
    (supplierAirAmbulanceBusiness departureOutsideQuebec destinationOutsideQuebec : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (supplierAirAmbulanceBusiness ∧ (departureOutsideQuebec ∨ destinationOutsideQuebec))

/-- T-0.1, s. 197.2. Classifies vehicle sale to registered recipient for restricted purposes. -/
def registeredVehicleSaleGateway (law : Applicability)
    (motorVehicle sold registeredRecipient receivesSolelyForSpecifiedPurpose : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (motorVehicle ∧ sold ∧ registeredRecipient ∧ receivesSolelyForSpecifiedPurpose)

/-- T-0.1, s. 197.3. Ordinary zero-rating gateway for financial services to nonresidents. -/
def nonresidentFinancialServiceGateway (law : Applicability)
    (financialInstitution financialService nonresidentOfCanada section1974Applies excludedService : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (financialInstitution ∧ financialService ∧ nonresidentOfCanada ∧ ¬ section1974Applies ∧ ¬ excludedService)

/-- T-0.1, s. 197.4. Identifies insurance-linked financial service within special rule. -/
def insuranceFinancialServiceGateway (law : Applicability)
    (financialInstitution relatesToOwnInsurancePolicy excludedCoverage : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (financialInstitution ∧ relatesToOwnInsurancePolicy ∧ ¬ excludedCoverage)

/-- T-0.1, s. 197.5. Zero-rating for refiner or person commissioning refining. -/
def preciousMetalRefiningZeroRating (law : Applicability)
    (financialServiceSupplyingPreciousMetals supplierRefined supplierOnWhoseBehalfRefined : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (financialServiceSupplyingPreciousMetals ∧ (supplierRefined ∨ supplierOnWhoseBehalfRefined))

/-- T-0.1, s. 197.6. Identifies cross-border supply where deemed residence affects sections 197.3 and 197.4. -/
def deemedCanadianResidenceGateway (law : Applicability)
    (nonresidentOfCanada supplyWithinSpecifiedConnections : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (nonresidentOfCanada ∧ supplyWithinSpecifiedConnections)

/-- T-0.1, s. 198. Identifies domestic convention admission supplied by sponsor to nonresident. -/
def conventionAdmissionGateway (law : Applicability)
    (sponsorMadeSupply admission notForeignConvention recipientNotResident : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (sponsorMadeSupply ∧ admission ∧ notForeignConvention ∧ recipientNotResident)

/-- T-0.1, s. 198.0.1. Basic read-only medium classification. -/
def readOnlyMediumDefinitionGateway (law : Applicability)
    (corporealMedium designedForReadOnlyStorage : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporealMedium ∧ designedForReadOnlyStorage)

/-- T-0.1, s. 198.1. Ordinary printed book and update zero-rating branch. -/
def printedBookISBNBranch (law : Applicability)
    (printedBookOrUpdate identifiedByAssignedISBN excludedPublication : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (printedBookOrUpdate ∧ identifiedByAssignedISBN ∧ ¬ excludedPublication)

/-- T-0.1, s. 198.2. Zero-rating for statutorily defined tobacco or raw tobacco. -/
def tobaccoZeroRating (law : Applicability)
    (tobaccoUnderTobaccoTaxAct rawTobaccoUnderAct : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (tobaccoUnderTobaccoTaxAct ∨ rawTobaccoUnderAct)

/-- T-0.1, s. 198.3. Classifies bottle and component categories for zero-rating. -/
def feedingBottleCategory (law : Applicability)
    (feedingBottle componentOfBottle : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (feedingBottle ∨ componentOfBottle)

/-- T-0.1, s. 198.4. Zero-rating for either defined feeding item. -/
def feedingItemZeroRating (law : Applicability)
    (bottleFeedingItem breastFeedingItem : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (bottleFeedingItem ∨ breastFeedingItem)

/-- T-0.1, s. 198.5. Zero-rating for the first listed children's products category. -/
def childDiaperOrTrainingPants (law : Applicability)
    (diaper trainingPants designedSpeciallyForChildren : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((diaper ∨ trainingPants) ∧ designedSpeciallyForChildren)

/-- T-0.1, s. 198.6. Zero-rating for listed or similar products with exclusive marketing purpose. -/
def feminineHygieneProductZeroRating (law : Applicability)
    (listedOrSimilarProduct marketedExclusivelyForFeminineHygiene : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (listedOrSimilarProduct ∧ marketedExclusivelyForFeminineHygiene)

/-- T-0.1, s. 199. Applies eligible tax times classified commercial-use fraction in ordinary case. -/
def ordinaryInputRefundAllocation (law : Applicability)
    (registrantDuringPeriod : Prop)
    (tax commercialFraction refund : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrantDuringPeriod ∧ 0 ≤ commercialFraction ∧ commercialFraction ≤ 1 ∧ refund = tax * commercialFraction)

/-- T-0.1, s. 199.0.0.1. Models exclusion for specified tax unless statutory exception applies. -/
def selectedListedInstitutionRefundBar (law : Applicability)
    (selectedListedInstitution coveredTax expressException : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (selectedListedInstitution ∧ coveredTax ∧ ¬ expressException)

/-- T-0.1, s. 199.0.1. Identifies retail vehicle purchase subject to specific refund rules. -/
def retailMotorVehicleInputRefundGateway (law : Applicability)
    (retailMotorVehicleSupply registrantDuringPeriod : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (retailMotorVehicleSupply ∧ registrantDuringPeriod)

/-- T-0.1, s. 199.1. Identifies mixed purpose requiring separate allocation. -/
def splitCapitalImprovementUse (law : Applicability)
    (acquiredOrImported forCapitalImprovement forOtherPurpose : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (acquiredOrImported ∧ forCapitalImprovement ∧ forOtherPurpose)

/-- T-0.1, s. 201. Requires supporting evidence before filing return claiming refund. -/
def inputRefundDocumentationPrecondition (law : Applicability)
    (claimsRefund obtainedSupportingEvidenceBeforeFiling : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (claimsRefund → obtainedSupportingEvidenceBeforeFiling)

/-- T-0.1, s. 202. Identifies basis for waiver of documentation requirement. -/
def ministerialDocumentExemptionGateway (law : Applicability)
    (ministerSatisfiedRecordsSufficient : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (ministerSatisfiedRecordsSufficient)

/-- T-0.1, s. 202.1. Identifies manufacturer and tax under exclusion. -/
def clothingManufacturerRefundExclusionGate (law : Applicability)
    (clothingManufacturer registrant coveredTax : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (clothingManufacturer ∧ registrant ∧ coveredTax)

/-- T-0.1, s. 203. Identifies listed tax excluded from an input refund. -/
def restrictedCategoryNoRefund (law : Applicability)
    (registrant claimsForListedTax : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant ∧ claimsForListedTax)

/-- T-0.1, s. 204. Identifies the taxable onward supply branch of section 203 exception. -/
def exceptionForTaxableOnwardSupply (law : Applicability)
    (taxableSupplyToParticularPerson : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (taxableSupplyToParticularPerson)

/-- T-0.1, s. 206. Identifies statutory exclusion for a classified transaction. -/
def statutoryRefundExclusionGateway (law : Applicability)
    (registrant taxOnSpecifiedSupply : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant ∧ taxOnSpecifiedSupply)

/-- T-0.1, s. 207. Identifies the registration transition for held inputs. -/
def registrationAfterSmallSupplier (law : Applicability)
    (becameRegistrant immediatelyPriorSmallSupplier : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (becameRegistrant ∧ immediatelyPriorSmallSupplier)

/-- T-0.1, s. 208. Identifies the first reporting period for transitional refunds. -/
def firstRegistrantPeriodRefund (law : Applicability)
    (becameRegistrant firstReportingPeriod : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (becameRegistrant ∧ firstReportingPeriod)

/-- T-0.1, s. 209. Models tax deemed collected immediately before deregistration on qualifying noncapital property. -/
def deregistrationDeemedTax (law : Applicability)
    (nonCapitalPropertyHeldForCommercialUse : Prop)
    (marketValue taxRate deemedTax : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (nonCapitalPropertyHeldForCommercialUse ∧ deemedTax = marketValue * taxRate)

/-- T-0.1, s. 210. Identifies commercial deregistration input-refund branch. -/
def commercialDeregistrationRefundGateway (law : Applicability)
    (engagesCommercialActivities ceasedRegistrant : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (engagesCommercialActivities ∧ ceasedRegistrant)

/-- T-0.1, s. 210.1. Gives special section 210.2–210.4 rules priority over ordinary rules. -/
def specialRegistrationRulePriority (law : Applicability)
    (sections2102To2104Apply ordinarySections207To210Apply : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (sections2102To2104Apply → ¬ ordinarySections207To210Apply)

/-- T-0.1, s. 210.2. Identifies small taxi supplier combining activity types. -/
def smallSupplierTaxiTransitionGateway (law : Applicability)
    (smallSupplier operatesTaxiBusiness otherQuebecCommercialActivities : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (smallSupplier ∧ operatesTaxiBusiness ∧ otherQuebecCommercialActivities)

/-- T-0.1, s. 210.3. Identifies activity mix and change for the relevant taxi transition. -/
def taxiTransitionIntoCoveredActivities (law : Applicability)
    (operatesTaxiBusiness otherQuebecCommercialActivities qualifyingChange : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (operatesTaxiBusiness ∧ otherQuebecCommercialActivities ∧ qualifyingChange)

/-- T-0.1, s. 210.4. Identifies activity mix and change for this separate taxi transition. -/
def taxiTransitionOutOfCoveredActivities (law : Applicability)
    (operatesTaxiBusiness otherQuebecCommercialActivities qualifyingChange : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (operatesTaxiBusiness ∧ otherQuebecCommercialActivities ∧ qualifyingChange)

/-- T-0.1, s. 210.6. Extends sections 210.2–210.5 to this small supplier class. -/
def extendsToSection4072SmallSuppliers (law : Applicability)
    (smallSupplier requiredUnder4072 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (smallSupplier ∧ requiredUnder4072)

/-- T-0.1, s. 210.7. Extends sections 210.2–210.5 to this small supplier class. -/
def extendsToSection4073SmallSuppliers (law : Applicability)
    (smallSupplier requiredUnder4073 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (smallSupplier ∧ requiredUnder4073)

/-- T-0.1, s. 210.8. Extends sections 210.2–210.5 to this small supplier class. -/
def extendsToSection4074SmallSuppliers (law : Applicability)
    (smallSupplier requiredUnder4074 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (smallSupplier ∧ requiredUnder4074)

/-- T-0.1, s. 210.9. Extends sections 210.2–210.5 to persons required to register under section 407.5. -/
def extendsToSection4075Persons (law : Applicability)
    (requiredUnder4075 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (requiredUnder4075)

/-- T-0.1, s. 211. Identifies allowance-paid employee branch of deemed supply. -/
def employeeAllowanceGateway (law : Applicability)
    (paidAllowance toOwnEmployee relatedToEligibleSupply : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (paidAllowance ∧ toOwnEmployee ∧ relatedToEligibleSupply)

/-- T-0.1, s. 212. Classifies acquisition or import reimbursement by covered participant. -/
def reimbursedAcquisitionParticipant (law : Applicability)
    (employee partnershipMember qualifyingVolunteer reimbursedCoveredAcquisition : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((employee ∨ partnershipMember ∨ qualifyingVolunteer) ∧ reimbursedCoveredAcquisition)

/-- T-0.1, s. 212.1. Models scope of section 212 exclusion. -/
def partnershipReimbursementExclusion (law : Applicability)
    (partnershipMember reimbursementForAcquiredOrImported specifiedSection212Exception : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (partnershipMember ∧ reimbursementForAcquiredOrImported ∧ specifiedSection212Exception)

/-- T-0.1, s. 212.2. Identifies beneficiary acquisition under non-insurance warranty. -/
def warrantyReimbursementGateway (law : Applicability)
    (notInsurancePolicy qualityFitnessOrPerformanceWarranty acquiredUnderWarranty : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (notInsurancePolicy ∧ qualityFitnessOrPerformanceWarranty ∧ acquiredUnderWarranty)

/-- T-0.1, s. 213. Identifies ordinary payment-time deeming and two exclusions. -/
def deemedTaxPaidOnConsideration (law : Applicability)
    (registrant considerationPaid section751Applies section80Applies : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant ∧ considerationPaid ∧ ¬ section751Applies ∧ ¬ section80Applies)

/-- T-0.1, s. 220. Identifies conversion giving rise to deemed substantial renovation. -/
def residentialComplexConversion (law : Applicability)
    (beganHoldingOrUsingAsResidentialComplex : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (beganHoldingOrUsingAsResidentialComplex)

/-- T-0.1, s. 221. Identifies covered personal-use appropriation. -/
def personalUseAppropriationGateway (law : Applicability)
    (individual appropriatedImmovable ownOrCoveredPersonsPersonalUse : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individual ∧ appropriatedImmovable ∧ ownOrCoveredPersonsPersonalUse)

/-- T-0.1, s. 222.1. Identifies land arrangement for self-supply rule. -/
def landLeaseSelfSupplyGateway (law : Applicability)
    (interestInLand leaseLicenceOrSimilar gavePossession : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (interestInLand ∧ leaseLicenceOrSimilar ∧ gavePossession)

/-- T-0.1, s. 222.2. Identifies possession of site under trailer park arrangement. -/
def trailerParkSitePossessionGateway (law : Applicability)
    (siteInOwnResidentialTrailerPark leaseLicenceOrSimilar gavePossession : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (siteInOwnResidentialTrailerPark ∧ leaseLicenceOrSimilar ∧ gavePossession)

/-- T-0.1, s. 222.3. Identifies first supplies in an enlarged park area. -/
def expandedTrailerParkSiteSupply (law : Applicability)
    (increasedParkArea siteWithinIncrease leaseLicenceOrSimilar : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (increasedParkArea ∧ siteWithinIncrease ∧ leaseLicenceOrSimilar)

/-- T-0.1, s. 222.4. Models deemed construction completion at earlier transfer of ownership or possession for previously unoccupied home. -/
def unusedHomeDeemedConstructionCompletion (law : Applicability)
    (suppliesMobileOrFloatingHome previouslyOccupiedAsResidenceOrLodging : Prop)
    (ownershipTransfer possessionTransfer completionDate : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (suppliesMobileOrFloatingHome ∧ ¬ previouslyOccupiedAsResidenceOrLodging ∧ completionDate = min ownershipTransfer possessionTransfer)

/-- T-0.1, s. 222.5. Identifies renovation giving rise to prior occupancy reset. -/
def substantiallyRenovatedMobileOrFloatingHome (law : Applicability)
    (mobileOrFloatingHome substantialRenovation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (mobileOrFloatingHome ∧ substantialRenovation)

/-- T-0.1, s. 222.6. Reads land lease references as including licences and similar arrangements. -/
def landLeaseInterpretation (law : Applicability)
    (lease licence similarArrangement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (lease ∨ licence ∨ similarArrangement)

/-- T-0.1, s. 223. Identifies relevant single-unit construction completion and occupancy event. -/
def singleUnitComplexSelfSupplyGateway (law : Applicability)
    (singleUnitComplex substantiallyCompleted qualifyingOccupancyOrPossession : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (singleUnitComplex ∧ substantiallyCompleted ∧ qualifyingOccupancyOrPossession)

/-- T-0.1, s. 224. Identifies co-ownership completion and possession branch. -/
def coOwnedComplexSelfSupplyGateway (law : Applicability)
    (coOwnedResidentialComplex substantiallyCompleted qualifyingOccupancyOrPossession : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coOwnedResidentialComplex ∧ substantiallyCompleted ∧ qualifyingOccupancyOrPossession)

/-- T-0.1, s. 224.1. Identifies builder class eligible for election. -/
def registeredBuilderElectionGateway (law : Applicability)
    (builder residentialComplex registered : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (builder ∧ residentialComplex ∧ registered)

/-- T-0.1, s. 224.2. Twelve-month actual-sale branch reversing ordinary deemed-supply effect subject to interest. -/
def timelyActualSaleFollowingElection (law : Applicability)
    (electedUnder2241 actualNonDeemedSale : Prop)
    (monthsAfterDeemedSupply : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (electedUnder2241 ∧ actualNonDeemedSale ∧ monthsAfterDeemedSupply ≤ 12)

/-- T-0.1, s. 224.3. Requires prescribed election form and information. -/
def electionFormCondition (law : Applicability)
    (madeSection2241Election prescribedFormAndInformation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (madeSection2241Election → prescribedFormAndInformation)

/-- T-0.1, s. 224.4. Uses prescribed Tax Administration Act interest rate. -/
def electionInterestRate (law : Applicability)
    (rateUnderTaxAdministration28 paidRate : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (paidRate = rateUnderTaxAdministration28)

/-- T-0.1, s. 224.5. Identifies trigger for modified collateral rules. -/
def specialElectionAdaptationGateway (law : Applicability)
    (builderElectedUnder2241 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (builderElectedUnder2241)

/-- T-0.1, s. 225. Identifies multi-unit builder completion and occupancy gateway. -/
def multipleUnitComplexSelfSupplyGateway (law : Applicability)
    (multiUnitComplex substantiallyCompleted qualifyingOccupancyOrPossession : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (multiUnitComplex ∧ substantiallyCompleted ∧ qualifyingOccupancyOrPossession)

/-- T-0.1, s. 226. Identifies covered addition completion and occupancy. -/
def multipleUnitAdditionSelfSupplyGateway (law : Applicability)
    (additionToMultiUnitComplex substantiallyCompleted qualifyingOccupancyOrPossession : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (additionToMultiUnitComplex ∧ substantiallyCompleted ∧ qualifyingOccupancyOrPossession)

/-- T-0.1, s. 227. Models all four statutory conditions excluding application of sections 223–226. -/
def individualBuilderResidentialException (law : Applicability)
    (individualBuilder primarilyQualifyingResidenceAfterCompletion primarilyOtherPurposeBeforeResidence claimedInputRefund : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individualBuilder ∧ primarilyQualifyingResidenceAfterCompletion ∧ ¬ primarilyOtherPurposeBeforeResidence ∧ ¬ claimedInputRefund)

end QuebecLaw.QuebecSalesTax.Provisions471To570
