namespace QuebecLaw.OffHighwayVehicles.Provisions001To051


/-- Section 1. Public safety, harmonious recreational use and reducing disturbances are statutory aims. -/
def actPurposeElements
    (publicSafety compatibleRecreation minimizesDisturbance : Prop) : Prop :=
  publicSafety ∧ compatibleRecreation ∧ minimizesDisturbance

/-- Section 2. Owner includes specified title holder or lessee for at least one year. -/
def statutoryVehicleOwnerGate
    (ownerTitleOrQualifiedRight : Prop) (leaseMonths : Nat) : Prop :=
  ownerTitleOrQualifiedRight ∨ 12 ≤ leaseMonths

/-- Section 3. Provisions generally apply regardless of use, area or public/private land. -/
def territoryUseDoesNotAloneExcludeAct
    (vehicleOtherwiseWithinAct expressDistinctionApplies : Prop) : Prop :=
  vehicleOtherwiseWithinAct ∧ ¬ expressDistinctionApplies

/-- Section 4. Models outdoor activity exemption conditions together based on French wording. English list ends with “or”. -/
def outdoorRecreationalActivityExemptionGate
    (qualifyingOutdoorActivity closedTrackWithPrivateOwnerConsent noRoadUseOrCrossing eligibleResponsibleOrganization : Prop) : Prop :=
  qualifyingOutdoorActivity ∧ closedTrackWithPrivateOwnerConsent ∧ noRoadUseOrCrossing ∧ eligibleResponsibleOrganization

/-- Section 5. State is bound by Act. -/
def actBindsState
    (stateActor : Prop) : Prop :=
  stateActor

/-- Section 6. Qualifying agreement prevails, with exemption limited to compliant persons and inconsistent provisions. -/
def indigenousAgreementPrecedenceGate
    (coveredGovernmentAgreement personCovered personComplies inconsistencyWithActOrRegulation : Prop) : Prop :=
  coveredGovernmentAgreement ∧ personCovered ∧ personComplies ∧ inconsistencyWithActOrRegulation

/-- Section 7. Minister tables agreement within thirty days of signature or resumption if Assembly not sitting. -/
def agreementTablingTimely
    (signedAgreement : Prop) (daysAfterSignatureOrResumption : Nat) : Prop :=
  signedAgreement ∧ daysAfterSignatureOrResumption ≤ 30

/-- Section 8. Posting within 30 days of commencement. -/
def agreementWebsitePostingGate
    (eligibleAgreement postedOnMinistryWebsite : Prop) (daysSinceComingIntoForce : Nat) : Prop :=
  eligibleAgreement ∧ postedOnMinistryWebsite ∧ daysSinceComingIntoForce ≤ 30

/-- Section 9. Equipment, dimension and other sleigh/trailer standards excluded for covered traditional sleigh. -/
def traditionalSleighEquipmentExemption
    (traditionalIndigenousSleigh towedByOffHighwayVehicle : Prop) : Prop :=
  traditionalIndigenousSleigh ∧ towedByOffHighwayVehicle

/-- Section 10. Covered vehicles cannot be operated unless registered under Highway Safety Code. -/
def vehicleRegistrationDuty
    (operatesCoveredVehicle registeredUnderHighwaySafetyCode : Prop) : Prop :=
  operatesCoveredVehicle → registeredUnderHighwaySafetyCode

/-- Section 11. Owner pays regulatory financing contribution. -/
def ownerContributionDuty
    (ownerOfOffHighwayOrMaintenanceVehicle : Prop) : Prop :=
  ownerOfOffHighwayOrMaintenanceVehicle

/-- Section 12. Payment concurrent with registration and C-24.2 section 31.1 amounts. -/
def ownerContributionPaidWithRegistration
    (contributionDue paidWithRegistrationAndSection31_1Amounts : Prop) : Prop :=
  contributionDue → paidWithRegistrationAndSection31_1Amounts

/-- Section 13. Société remits contributions to Consolidated Revenue Fund and credits transport fund. -/
def collectedContributionDisposition
    (societeCollected paidToGeneralFundUnderTerms creditedToTransportNetworkFund : Prop) : Prop :=
  societeCollected → paidToGeneralFundUnderTerms ∧ creditedToTransportNetworkFund

/-- Section 14. Prescribed portion of registration duty credited to transportation fund from date determined. -/
def registrationDutyCreditGate
    (governmentDateReached governmentProportionDetermined coveredVehicleRegistrationDuty : Prop) : Prop :=
  governmentDateReached ∧ governmentProportionDetermined ∧ coveredVehicleRegistrationDuty

/-- Section 15. Three purposes served by section 15 financial assistance programs. -/
def clubInfrastructureOrWildlifeAssistance
    (assistanceToClubs developsOrMaintainsInfrastructure protectsWildlifeOrHabitats : Prop) : Prop :=
  assistanceToClubs ∨ developsOrMaintainsInfrastructure ∨ protectsWildlifeOrHabitats

/-- Section 16. From age 16, valid appropriate licence subject to regulatory exceptions, and training certificate for 16–17-year-old off-highway vehicle operators. -/
def coveredAreaOperatingEligibility
    (age : Nat) (appropriateLicence regulatoryLicenceException otherDivisionConditions offHighwayVehicle trainingCertificate : Prop) : Prop :=
  16 ≤ age ∧ (appropriateLicence ∨ regulatoryLicenceException) ∧ otherDivisionConditions ∧ ((offHighwayVehicle ∧ age < 18) → trainingCertificate)

/-- Section 17. Minister can prescribe training/certificate requirements and recognized examinations. -/
def trainingCertificateRegulationGate
    (ministerRegulation concernsCertificateTrainingRecognitionOrThresholds : Prop) : Prop :=
  ministerRegulation ∧ concernsCertificateTrainingRecognitionOrThresholds

/-- Section 18. Ordinary accepted licence classes subject to government regulation. -/
def ordinaryAcceptableDriversLicence
    (issuedUnderHighwaySafetyCode foreignLicenceRecognizedEquivalent regulatoryDeparture : Prop) : Prop :=
  ¬ regulatoryDeparture ∧ (issuedUnderHighwaySafetyCode ∨ foreignLicenceRecognizedEquivalent)

/-- Section 19. Regulatory power covers licence classes and vehicle specifications. -/
def governmentLicenceRegulationScope
    (governmentRegulation concernsLicenceClassOrVehicleSpecifications : Prop) : Prop :=
  governmentRegulation ∧ concernsLicenceClassOrVehicleSpecifications

/-- Section 21. Outside section 16 areas, qualified minor exempt from supervision rule; otherwise parental/custodial consent and qualified accompaniment except covered family property. -/
def minorOtherAreaEligibility
    (parentOrCustodianAuthorizes accompaniedByQualifiedAdult exclusivelyQualifiedFamilyProperty holdsRequiredLicenceAndCertificate : Prop) : Prop :=
  holdsRequiredLicenceAndCertificate ∨ (parentOrCustodianAuthorizes ∧ (accompaniedByQualifiedAdult ∨ exclusivelyQualifiedFamilyProperty))

/-- Section 22. Substantive minimum conditions rental provider must reasonably verify. -/
def operatorRentalMinimumConditions
    (age : Nat) (requiredLicence minimumSafetyTraining : Prop) : Prop :=
  18 ≤ age ∧ requiredLicence ∧ minimumSafetyTraining

/-- Section 23. Covered providers retain specified rental records and make them accessible on authorized request. -/
def lessorRecordAndAccessDuty
    (coveredLessorOrEnterprise recordContainsNamesContactsAndAges validAccessRequest madeAccessible : Prop) : Prop :=
  coveredLessorOrEnterprise → recordContainsNamesContactsAndAges ∧ (validAccessRequest → madeAccessible)

/-- Section 24. Excursion guide requires recognized training in recreational tourism/enterprise context. -/
def guideTrainingGate
    (offersOrCarriesOnCoveredGuideActivity completedTourismMinisterRecognizedTraining : Prop) : Prop :=
  offersOrCarriesOnCoveredGuideActivity → completedTourismMinisterRecognizedTraining

/-- Section 25. Owner needs civil liability coverage for OHV and maintenance vehicle on trails. -/
def insuranceRequiredForOperation
    (offHighwayVehicle maintenanceVehicle onTrail : Prop) : Prop :=
  offHighwayVehicle ∨ (maintenanceVehicle ∧ onTrail)

/-- Section 26. Unqualified vehicle in this chapter means both vehicle classes. -/
def unqualifiedVehicleChapterScope
    (offHighwayVehicle maintenanceVehicle : Prop) : Prop :=
  offHighwayVehicle ∨ maintenanceVehicle

/-- Section 27. Models registration and licence documents including youth certificate requirement. -/
def registrationLicenceAndYouthTrainingDocumentGate
    (registrationCertificate licence youth16Or17 trainingCertificate : Prop) : Prop :=
  registrationCertificate ∧ licence ∧ (youth16Or17 → trainingCertificate)

/-- Section 28. Operators maintain control and due care without impeding or endangering other users. -/
def vehicleControlAndDueCare
    (remainsInControl exercisesDueCare doesNotImpedeOrEndanger : Prop) : Prop :=
  remainsInControl ∧ exercisesDueCare ∧ doesNotImpedeOrEndanger

/-- Section 29. Prohibits damage, obstruction and traffic interference. -/
def trailInterferenceProhibited
    (damagesTrail obstructsTrail interferesWithTrailTraffic : Prop) : Prop :=
  damagesTrail ∨ obstructsTrail ∨ interferesWithTrailTraffic

/-- Section 30. Operating in dangerous manner or at unsafe speed prohibited. -/
def unsafeVehicleOperationProhibited
    (couldEndangerLifeOrSafety couldDamageProperty : Prop) : Prop :=
  couldEndangerLifeOrSafety ∨ couldDamageProperty

/-- Section 31. Vehicles must avoid clearly unsuitable trails or roads. -/
def clearlyUnsuitableTrailUseProhibited
    (operatesVehicle trailOrRoadClearlyUnsuitable : Prop) : Prop :=
  operatesVehicle ∧ trailOrRoadClearlyUnsuitable

/-- Section 32. Prohibits vehicle operation while physical or mental state impairs safe operation. -/
def unfitVehicleOperationProhibited
    (operatesVehicle stateAffectsAbilityToOperateSafely : Prop) : Prop :=
  operatesVehicle ∧ stateAffectsAbilityToOperateSafely

/-- Section 33. Extends Highway Safety Code impaired driving provisions with adaptations. -/
def highwayCodeImpairmentRulesExtended
    (vehicleOperation onTrailOrOtherAreaOutsideCode : Prop) : Prop :=
  vehicleOperation ∧ onTrailOrOtherAreaOutsideCode

/-- Section 34. Covered alcohol/drug consumption in or on vehicle, sleigh or trailer prohibited absent regulation exception. -/
def vehicleIntoxicantConsumptionProhibited
    (coveredOccupantOrPerson alcoholOrOtherDrugConsumption regulatoryException : Prop) : Prop :=
  coveredOccupantOrPerson ∧ alcoholOrOtherDrugConsumption ∧ ¬ regulatoryException

/-- Section 35. Operators abstain from using vehicle known or reasonably knowable to be out of good working order. -/
def operationWithKnownDefectProhibited
    (operatesVehicle knowsOrOughtToKnowNotWorkingProperly : Prop) : Prop :=
  operatesVehicle ∧ knowsOrOughtToKnowNotWorkingProperly

/-- Section 36. Prohibition on exceeding applicable maximum speed in permitted operating area. -/
def speedingProhibited
    (operationPermittedArea statutoryException : Prop) (speed applicableLimit : Nat) : Prop :=
  operationPermittedArea ∧ ¬ statutoryException ∧ applicableLimit < speed

/-- Section 37. Speed reduction duty in poor-visibility areas and intersections. -/
def speedMustBeReducedForVisibility
    (operatesVehicle poorVisibility : Prop) : Prop :=
  operatesVehicle ∧ poorVisibility

/-- Section 38. Officer instructions prevail over contradictory signs; otherwise posted regulatory signs apply. -/
def applicableSignalCompliance
    (officerGivesSafetyDirection officerDirectionConflictsWithSigns obeysOfficer
      obeysPostedSigns : Prop) : Prop :=
  (officerGivesSafetyDirection → obeysOfficer) ∧
    (¬ (officerGivesSafetyDirection ∧ officerDirectionConflictsWithSigns) → obeysPostedSigns)

/-- Section 39. Default maxima for snowmobiles and other vehicles, subject to other limits. -/
def ordinaryVehicleSpeedMaximum
    (snowmobile : Bool) (speedKmh : Nat) : Prop :=
  speedKmh ≤ if snowmobile then 70 else 50

/-- Section 40. Maintain sufficient passing/approach distance and safe following distance under circumstances. -/
def safeSeparationDuty
    (sufficientDistanceFromUsers reasonableFollowingDistance : Prop) : Prop :=
  sufficientDistanceFromUsers ∧ reasonableFollowingDistance

/-- Section 41. Road operation subject to applicable road law except specifications/equipment provisions under stated rule. -/
def highwayCodeRoadOperationScope
    (authorizedRoadOperation specificationOrEquipmentProvision : Prop) : Prop :=
  authorizedRoadOperation ∧ ¬ specificationOrEquipmentProvision

/-- Section 42. Road vehicle event on public land needs written Minister/public authority authorization. -/
def publicLandEventAuthorizationGate
    (vehicleRaceRallyOrCompetition whollyOrPartlyPublicLand writtenConsentFromAuthority : Prop) : Prop :=
  (vehicleRaceRallyOrCompetition ∧ whollyOrPartlyPublicLand) → writtenConsentFromAuthority

/-- Section 43. Operators ensure clear handling, passengers do not interfere. -/
def handlingInterferenceDuty
    (loadDoesNotInterfere passengerDoesNotInterfere : Prop) : Prop :=
  loadDoesNotInterfere ∧ passengerDoesNotInterfere

/-- Section 44. Avoid overloading, secure load and prevent interference. -/
def loadSafetyDuty
    (loadWithinSafeCapacity loadSecuredAgainstFalling loadDoesNotInterfere : Prop) : Prop :=
  loadWithinSafeCapacity ∧ loadSecuredAgainstFalling ∧ loadDoesNotInterfere

/-- Section 45. Preventable disturbances to others prohibited. -/
def preventableDisturbanceProhibited
    (disturbsOtherUsersOrNeighbours disturbancePreventable : Prop) : Prop :=
  disturbsOtherUsersOrNeighbours ∧ disturbancePreventable

/-- Section 46. Authority to regulate operators/passengers and prohibit practices in specified areas. -/
def behaviorRegulationScope
    (governmentRegulation operatorOrPassengerObligationsOrProhibitedPractice : Prop) : Prop :=
  governmentRegulation ∧ operatorOrPassengerObligationsOrProhibitedPractice

/-- Section 47. General duty to avoid qualifying environmental disturbance to extent possible subject to legitimate reason. -/
def avoidableEnvironmentalDisturbanceProhibited
    (coveredOperatorOrPassenger environmentalDisturbance avoidable legitimateReason : Prop) : Prop :=
  coveredOperatorOrPassenger ∧ environmentalDisturbance ∧ avoidable ∧ ¬ legitimateReason

/-- Section 48. Public authority can prohibit off-trail operations in delimited zone for operative period. -/
def offTrailProhibitionApplies
    (authorityDelimitedZone withinZone activePeriod offTrailUse : Prop) : Prop :=
  authorityDelimitedZone ∧ withinZone ∧ activePeriod ∧ offTrailUse

/-- Section 49. Only designed seats and count limited by installed belts or manufacturer rating where none. -/
def passengerCapacityGate
    (placesDesignedForPassengers : Prop) (passengers manufacturerLimit : Nat) (seatbeltCapacity : Option Nat) : Prop :=
  placesDesignedForPassengers ∧ passengers ≤ seatbeltCapacity.getD manufacturerLimit

/-- Section 50. Occupant must properly wear belt if moving and seat equipped. -/
def seatbeltRequiredUseGate
    (vehicleMoving seatEquipped beltProperlyWorn : Prop) : Prop :=
  (vehicleMoving ∧ seatEquipped) → beltProperlyWorn

/-- Section 51. Prohibits listed unsafe riding, including standing in or on moving towed equipment. -/
def unsafeRidingProhibited
    (hangsOnOrTowedOrPushed ridesOutsideDesignedPassengerPlace standsInMovingTowedEquipment : Prop) : Prop :=
  hangsOnOrTowedOrPushed ∨ ridesOutsideDesignedPassengerPlace ∨ standsInMovingTowedEquipment

/-- Section 20 is marked not in force in both archives. An appeal through this
    provision requires independently verified commencement. -/
def deferredLicenceContestGate (commencementVerified adverseRegulatoryLicenceDecision : Prop)
    (daysAfterNotification : Nat) : Prop :=
  commencementVerified ∧ adverseRegulatoryLicenceDecision ∧ daysAfterNotification ≤ 30

end QuebecLaw.OffHighwayVehicles.Provisions001To051
