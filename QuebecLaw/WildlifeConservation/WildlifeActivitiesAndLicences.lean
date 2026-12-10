namespace QuebecLaw.WildlifeConservation.WildlifeActivitiesAndLicences

/-- Section 29. Regulatory authorization power for covered training and trials. -/
def TrainingRegulationPowerApplies
    (coveredTrainingOrTrialActivity : Prop) : Prop :=
  coveredTrainingOrTrialActivity

/-- Section 30. Prohibition subject to prescribed conditions. -/
def AttractionOrFeedingProhibited
    (coveredAttractionOrFeedingOrAttempt conditionsMet : Prop) : Prop :=
  coveredAttractionOrFeedingOrAttempt ∧ ¬ conditionsMet

/-- Section 30.1. Abstract prohibited-conduct classification. -/
def NightHuntingOffencePredicate
    (coveredProhibitedNightHunting : Prop) : Prop :=
  coveredProhibitedNightHunting

/-- Section 30.2. Abstract prohibition on covered night detection. -/
def NightDetectionProhibited
    (coveredNightDetectionConduct : Prop) : Prop :=
  coveredNightDetectionConduct

/-- Section 30.3. Abstract prohibition and authorized conduct or reasonable excuse exceptions. -/
def NightPossessionProhibited
    (coveredNightPossession reasonableExcuse authorizedActivityOrOfficialAuthority : Prop) : Prop :=
  coveredNightPossession ∧ ¬ reasonableExcuse ∧ ¬ authorizedActivityOrOfficialAuthority

/-- Section 30.4. Prohibits shooting or attempting to shoot at official wildlife representations. -/
def ShootingAtOfficialRepresentationProhibited
    (shootingOrAttempt officialRepresentationInstalledForEnforcement : Prop) : Prop :=
  shootingOrAttempt ∧ officialRepresentationInstalledForEnforcement

/-- Section 31. Abstract statutory device-use prohibition. -/
def ProhibitedAutomaticDeviceUse
    (coveredAutomaticDeviceUsed : Prop) : Prop :=
  coveredAutomaticDeviceUsed

/-- Section 32. Prohibits covered means in hunting or trapping. -/
def ProhibitedMeansUsedForHuntingOrTrapping
    (huntingOrTrapping meansProhibitedBySection : Prop) : Prop :=
  huntingOrTrapping ∧ meansProhibitedBySection

/-- Section 33. Prohibits hunting while under covered influence. -/
def ImpairedHuntingProhibited
    (hunting influencedByCoveredAlcoholOrDrug : Prop) : Prop :=
  hunting ∧ influencedByCoveredAlcoholOrDrug

/-- Section 34. Strict cap on killing or capture set by regulation. -/
def WildlifeTakeExceedsLimit
    (killedOrCaptured prescribedLimit : Nat) : Prop :=
  prescribedLimit < killedOrCaptured

/-- Section 35. Exclusion for specified lawful conduct. -/
def SpecifiedConductExcludedFromHuntingOrTrapping
    (coveredConduct conformsToEnumeratedAuthority : Prop) : Prop :=
  coveredConduct ∧ conformsToEnumeratedAuthority

/-- Section 36. Agreement-linked private land consent gate. -/
def PrivateLandActivityProhibited
    (coveredActivityOnOrFromPrivateLand ownerCoveredByAgreement priorOwnerOrRepresentativeAuthorization : Prop) : Prop :=
  coveredActivityOnOrFromPrivateLand ∧ ownerCoveredByAgreement ∧ ¬ priorOwnerOrRepresentativeAuthorization

/-- Section 36.1. Prohibition at statutory forest station. -/
def ForestStationHuntingOrTrappingProhibited
    (huntingOrTrapping coveredForestStation : Prop) : Prop :=
  huntingOrTrapping ∧ coveredForestStation

/-- Section 37. Minister may enter access and management agreement with eligible counterparty. -/
def WildlifeAccessibilityAgreementAvailable
    (wildlifeManagementAndAccessibility eligibleLandOwnerGroupRepresentativeOrBody : Prop) : Prop :=
  wildlifeManagementAndAccessibility ∧ eligibleLandOwnerGroupRepresentativeOrBody

/-- Section 38. Hunting licence gate. -/
def UnlicensedHuntingProhibited
    (hunting holdsHuntingLicence : Prop) : Prop :=
  hunting ∧ ¬ holdsHuntingLicence

/-- Section 39. Trapping licence gate. -/
def UnlicensedTrappingProhibited
    (trapping holdsTrappingLicence : Prop) : Prop :=
  trapping ∧ ¬ holdsTrappingLicence

/-- Section 40. Prior skills certificate for designated licences. -/
def SkillsCertificateRequiredForLicence
    (licenceCoveredByRegulation : Prop) : Prop :=
  licenceCoveredByRegulation

/-- Section 41. Fishing licence gate for covered angling at prescribed places. -/
def UnlicensedAnglingProhibitedAtPrescribedPlace
    (coveredAngling placePrescribed holdsFishingLicence : Prop) : Prop :=
  coveredAngling ∧ placePrescribed ∧ ¬ holdsFishingLicence

/-- Section 42. Licence and regulatory compliance for covered captive wildlife activity. -/
def CaptivityRequirementsSatisfied
    (coveredCaptivityCaptureOrDisposition appropriateLicence normsAndNumberAndConditionsMet : Prop) : Prop :=
  coveredCaptivityCaptureOrDisposition → appropriateLicence ∧ normsAndNumberAndConditionsMet

/-- Section 43. Legal gate for disposition contemplated under section 43. -/
def CaptiveAnimalDispositionGate
    (lawfullyKeptUnder42 applicableRegulatoryRequirementsMet : Prop) : Prop :=
  lawfullyKeptUnder42 ∧ applicableRegulatoryRequirementsMet

/-- Section 44. Minister may license covered section 29 activity where regulation requires. -/
def Section29LicenceMayIssue
    (section29Activity regulationRequiresLicence : Prop) : Prop :=
  section29Activity ∧ regulationRequiresLicence

/-- Section 45. Resident’s seven-day fallback for credential and ID production. -/
def ResidentDelayedCredentialProductionTimely
    (resident unableToProduceWhenAsked producedRequiredCredentialAndOfficialPhotoIDToOfficer : Prop) (daysAfterRequest : Nat) : Prop :=
  resident ∧ unableToProduceWhenAsked ∧ producedRequiredCredentialAndOfficialPhotoIDToOfficer ∧ daysAfterRequest ≤ 7

/-- Section 46. Deferred animal export licence gate with verified commencement premise. -/
def UnlicensedAnimalExportProhibited
    (commencementVerified exportsAnimal appropriateLicence : Prop) : Prop :=
  commencementVerified ∧ exportsAnimal ∧ ¬ appropriateLicence

/-- Section 47. Compliance with conditions of special statutory licence. -/
def SpecialPurposeLicenceComplianceSatisfied
    (applicableSpecialLicence conditionsOnLicenceMet : Prop) : Prop :=
  applicableSpecialLicence → conditionsOnLicenceMet

/-- Section 47.1. Federal permit exception for listed provincial restrictions. -/
def FederalWildlifePermitExceptionApplies
    (listedStateRule qualifyingFederalPermit activityAuthorizedByPermit : Prop) : Prop :=
  listedStateRule ∧ qualifyingFederalPermit ∧ activityAuthorizedByPermit

/-- Section 48. Licence requirement for specified facility. -/
def BaitfishFacilityLicenceRequired
    (operatesCoveredBaitfishFacility : Prop) : Prop :=
  operatesCoveredBaitfishFacility

/-- Section 49. Licence gate for covered live fish transport or stocking. -/
def LiveFishMovementLicenceRequired
    (coveredLiveFishTransportOrStocking commercialConsumption regulatoryException : Prop) : Prop :=
  coveredLiveFishTransportOrStocking ∧ ¬ commercialConsumption ∧ ¬ regulatoryException

/-- Section 50. Licence gate for covered egg collection. -/
def WildFishEggCollectionLicenceRequired
    (coveredEggCollectionFromWildFishForBreedingOrRestocking : Prop) : Prop :=
  coveredEggCollectionFromWildFishForBreedingOrRestocking

/-- Section 51. Bar for noncompliant filings with applicable section 47 exception. -/
def CommercialAquacultureAuthorizationBar
    (coveredApplication failsSection73Paragraph1Or4Regulations applicableSection47Exception : Prop) : Prop :=
  coveredApplication ∧ failsSection73Paragraph1Or4Regulations ∧ ¬ applicableSection47Exception

/-- Section 52. Outfitting licence gate subject to prescribed exceptions. -/
def OutfittingLicenceRequired
    (outfittingOperation regulatoryException : Prop) : Prop :=
  outfittingOperation ∧ ¬ regulatoryException

/-- Section 53. Pelt licence gate with resident personal-harvest exception. -/
def PeltActivityLicenceRequired
    (coveredPeltActivity resident ownHuntingOrTrappingProduct : Prop) : Prop :=
  coveredPeltActivity ∧ ¬ (resident ∧ ownHuntingOrTrappingProduct)

/-- Section 54. Issuance with fee and applicable contribution gates subject to public-interest refusal. -/
def OrdinaryCertificateOrLicenceIssueRequired
    (regulatoryConditionsMet prescribedFeesPaid applicableContributionPaid publicInterestRefusalApplies : Prop) : Prop :=
  regulatoryConditionsMet ∧ prescribedFeesPaid ∧ applicableContributionPaid ∧ ¬ publicInterestRefusalApplies

/-- Section 54.1. Minister may authorize eligible draw. -/
def TrappingDrawAuthorizationAvailable
    (eligiblePersonAssociationOrBody coveredTrappingLicenceOrLeaseDraw : Prop) : Prop :=
  eligiblePersonAssociationOrBody ∧ coveredTrappingLicenceOrLeaseDraw

/-- Section 55. Third-party credential prohibition subject to regulated licence exception. -/
def UseOfAnotherPersonsCredentialProhibited
    (credentialIssuedToAnother applicableLicenceException : Prop) : Prop :=
  credentialIssuedToAnother ∧ ¬ applicableLicenceException

/-- Section 56. General prohibition and ministerial regulation exception. -/
def HuntingOrTrappingProhibitedAbsentAuthorization
    (huntingOrTrapping authorizedByApplicableRegulation : Prop) : Prop :=
  huntingOrTrapping ∧ ¬ authorizedByApplicableRegulation

/-- Section 56.1. Ministerial authorization for animal and fish registration. -/
def WildlifeRegistrationAuthorityAvailable
    (eligiblePersonPartnershipOrAssociation ministerialConditionsSatisfied : Prop) : Prop :=
  eligiblePersonPartnershipOrAssociation ∧ ministerialConditionsSatisfied

/-- Section 57. Abstract transport-conduct prohibition with statutory official-duty exception. -/
def VehicleRelatedConductProhibited
    (coveredVehicleRelatedConduct officialDutyException : Prop) : Prop :=
  coveredVehicleRelatedConduct ∧ ¬ officialDutyException

/-- Section 58. Discretionary disability-related authorization. -/
def DisabilityAccommodationAuthorizationAvailable
    (statutorilyEligiblePerson ministerialConditionsMet : Prop) : Prop :=
  statutorilyEligiblePerson ∧ ministerialConditionsMet

/-- Section 59. Edible flesh abandonment prohibited, with bear exception. -/
def BigGameFleshAbandonmentProhibited
    (abandonedEdibleFlesh huntedAndKilledBigGame bear : Prop) : Prop :=
  abandonedEdibleFlesh ∧ huntedAndKilledBigGame ∧ ¬ bear

/-- Section 60. Abstract prohibition and statutory bear exception. -/
def ProscribedBigGameCaptureConduct
    (coveredCaptureOrKillingOrAttempt coveredBigGameNotBear statutorilyProscribedMeans : Prop) : Prop :=
  coveredCaptureOrKillingOrAttempt ∧ coveredBigGameNotBear ∧ statutorilyProscribedMeans

/-- Section 61. Dog-at-large prohibition for covered places and custodians. -/
def DogAtLargeProhibited
    (ownsOrHarboursDog allowedAtLarge bigGameHabituallyFoundThere : Prop) : Prop :=
  ownsOrHarboursDog ∧ allowedAtLarge ∧ bigGameHabituallyFoundThere

/-- Section 61.1. Regulatory power over legally authorized response to fatally injured animal. -/
def InjuredAnimalResponseRegulationPowerApplies
    (coveredFatallyInjuredAnimal : Prop) : Prop :=
  coveredFatallyInjuredAnimal

/-- Section 61.2. Conditional authorization for covered search assistance. -/
def InjuredAnimalSearchAssistanceAuthorized
    (coveredAnimalUnder61Point1 regulatoryConditionsMet : Prop) : Prop :=
  coveredAnimalUnder61Point1 ∧ regulatoryConditionsMet

/-- Section 61.3. Regulatory derogation gate for §§30.2 and 30.3. -/
def InjuredAnimalResponseDerogationAuthorized
    (coveredPersonUnder61Point1Or2 prescribedCaseAndConditionsMet : Prop) : Prop :=
  coveredPersonUnder61Point1Or2 ∧ prescribedCaseAndConditionsMet

/-- Section 62. Annual fishing plan and prior consultation. -/
def AnnualFishingPlanDutySatisfied
    (annualPlanEstablished priorAgricultureMinisterConsultation : Prop) : Prop :=
  annualPlanEstablished ∧ priorAgricultureMinisterConsultation

/-- Section 63. Ordinal priority from reproductive stock through commercial fishing. -/
def FishingPlanPriorityOrder
    (reproductiveStock foodFishing sportFishing commercialFishing : Nat) : Prop :=
  reproductiveStock < foodFishing ∧ foodFishing < sportFishing ∧ sportFishing < commercialFishing

/-- Section 64. Required factors in fishing management plan. -/
def FishingPlanFactorsSpecified
    (waters species harvest conditions : Prop) : Prop :=
  waters ∧ species ∧ harvest ∧ conditions

/-- Section 65. Department website publication duty. -/
def FishingPlanPublicationSatisfied
    (publishedOnDepartmentWebsite : Prop) : Prop :=
  publishedOnDepartmentWebsite

/-- Section 66. Commercial fisheries program must account for plan and limits. -/
def CommercialFisheryProgramPlanningSatisfied
    (managementPlanAndLimitsTakenIntoAccount : Prop) : Prop :=
  managementPlanAndLimitsTakenIntoAccount

/-- Section 67. Alternative public-interest and protective legal grounds. -/
def WildlifeResponseLegalGroundApplies
    (publicInterestCasePrescribed coveredAttackOrPropertyDamage protectiveConditionsMet : Prop) : Prop :=
  publicInterestCasePrescribed ∨ (coveredAttackOrPropertyDamage ∧ protectiveConditionsMet)

/-- Section 68. Distinct legal treatment for unharmed versus wounded or dead animals. -/
def WildlifeDispositionDutySatisfied
    (coveredAnimalEvent aliveUnharmed releasedOrDisposedLawfully woundedOrDead promptlyDeclared deliveryRequired delivered : Prop) : Prop :=
  coveredAnimalEvent → (aliveUnharmed → releasedOrDisposedLawfully) ∧ (woundedOrDead → promptlyDeclared ∧ (deliveryRequired → delivered))

/-- Section 69. Regulated wildlife trade prohibition with conditional exception. -/
def RegulatedWildlifeTradeProhibited
    (coveredSaleOrPurchase designatedAnimalInvertebrateOrByProduct authorizedByRegulationOrPermit : Prop) : Prop :=
  coveredSaleOrPurchase ∧ designatedAnimalInvertebrateOrByProduct ∧ ¬ authorizedByRegulationOrPermit

/-- Section 70. Regulated fish trade prohibition with conditional exception. -/
def RegulatedFishTradeProhibited
    (coveredSaleOrPurchase fishDesignated authorizedByRegulationOrPermit : Prop) : Prop :=
  coveredSaleOrPurchase ∧ fishDesignated ∧ ¬ authorizedByRegulationOrPermit

/-- Section 70.1. Ministerial trade permit for regulated on-premises consumption. -/
def OnPremisesConsumptionTradePermitAvailable
    (coveredFishOrAnimalFlesh onPremisesConsumption regulatoryCaseAndConditionsSatisfied : Prop) : Prop :=
  coveredFishOrAnimalFlesh ∧ onPremisesConsumption ∧ regulatoryCaseAndConditionsSatisfied

/-- Section 71. Possession prohibition tied to enumerated provenance violations. -/
def UnlawfullySourcedWildlifePossessionProhibited
    (possessesCoveredWildlifeItem provenanceContravenesListedProvision : Prop) : Prop :=
  possessesCoveredWildlifeItem ∧ provenanceContravenesListedProvision

end QuebecLaw.WildlifeConservation.WildlifeActivitiesAndLicences
