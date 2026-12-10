namespace QuebecLaw.HistoricalTaxiTransport.Provisions001To066

/-- The instrument-level archive identifies replacement effective 30 June 2002. -/
def historicalScope (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) : Prop :=
  verifiedApplicableVersion ∧ dateYYYYMMDD < 20020630

/-- T-11.1, s. 1. -/
def taxiActAutomobileDefinitionScope
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (highwaySafetyCodeMotorVehicle additionalHistoricalTypeConditionsMet : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (highwaySafetyCodeMotorVehicle ∧ additionalHistoricalTypeConditionsMet)

/-- T-11.1, s. 2. -/
def remuneratedTaxiActScope
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (remuneratedPassengerTransportationByAutomobile : Prop) (excludedCase : Bool) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (remuneratedPassengerTransportationByAutomobile ∧ excludedCase = false)

/-- T-11.1, s. 3. -/
def taxiPermitRequired (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (offeringOrSupplyingRemuneratedPassengerTransportByAutomobile : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (offeringOrSupplyingRemuneratedPassengerTransportByAutomobile)

/-- T-11.1, s. 4. -/
def taxiDriverMustHoldBothCredentials (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (holdsDriversLicence holdsTaxiDriversPermit : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (holdsDriversLicence ∧ holdsTaxiDriversPermit)

/-- T-11.1, s. 5. -/
def taxiVehicleMatchesPermit (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (vehicleCoveredByPermit meetsPrescribedRequirements : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (vehicleCoveredByPermit ∧ meetsPrescribedRequirements)

/-- T-11.1, s. 6. -/
def privateTaxiTransportClassification
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (offeredExclusivelyToOneCustomerOrGroup forEntireTrip : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (offeredExclusivelyToOneCustomerOrGroup ∧ forEntireTrip)

/-- T-11.1, s. 7. -/
def privateCustomerExclusiveUseRequired (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (privateTaxiTransport : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (privateTaxiTransport)

/-- T-11.1, s. 8. -/
def privateServiceMustConformToLocalRules (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (applicableRegulatoryOrBylawRequirementsMet : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (applicableRegulatoryOrBylawRequirementsMet)

/-- T-11.1, s. 9. -/
def sharedServiceOrganizerGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (organizedByQualifiedBody : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (organizedByQualifiedBody)

/-- T-11.1, s. 10. -/
def acceptedSharedServiceMustFollowSharedRequirements (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (offeredAndAcceptedAsShared : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (offeredAndAcceptedAsShared)

/-- T-11.1, s. 11. -/
def sharedServiceConformityGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (meetsContractOrAuthorizingRegulationRequirements : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (meetsContractOrAuthorizingRegulationRequirements)

/-- T-11.1, s. 12. -/
def permitTerritoryClassification
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (governmentDelimitedUrbanArea commissionDelimitedRegion : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (governmentDelimitedUrbanArea ∨ commissionDelimitedRegion)

/-- T-11.1, s. 13. -/
def permitAuthorizesSupplyOrEntrusting
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (holderSuppliesTaxiTransport entrustsTaxiToTaxiDriver : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (holderSuppliesTaxiTransport ∨ entrustsTaxiToTaxiDriver)

/-- T-11.1, s. 14. -/
def permitTerritoryDefault (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (transportInPermitTerritory : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (transportInPermitTerritory)

/-- T-11.1, s. 16. -/
def urbanPermitIssuanceGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (casePrescribedByGovernmentRegulation : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (casePrescribedByGovernmentRegulation)

/-- T-11.1, s. 17. -/
def taxiPermitPaymentAndConditions (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (annualDutiesPaid prescribedConditionsMet : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (annualDutiesPaid ∧ prescribedConditionsMet)

/-- T-11.1, s. 18. -/
def specializedExtensionThreshold (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (commissionAuthorizedSpecialization : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (commissionAuthorizedSpecialization)

/-- T-11.1, s. 18.1. -/
def specializedPermitMontrealTerritoryScope (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (eligibleMontrealPermitTerritory : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (eligibleMontrealPermitTerritory)

/-- T-11.1, s. 19. -/
def specializedPermitRestrictionGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (operationsRestrictedToSpecializedTransportation : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (operationsRestrictedToSpecializedTransportation)

/-- T-11.1, s. 20. -/
def specializedTransportConformity (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (meetsSpecializedTransportRequirements : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (meetsSpecializedTransportRequirements)

/-- T-11.1, s. 20.1. -/
def specializedPermitCeasedConditionsTrigger
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (specializedAuthorizationUnderSectionEighteen ceasedMeetingConditions : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (specializedAuthorizationUnderSectionEighteen ∧ ceasedMeetingConditions)

/-- T-11.1, s. 21. -/
def mayApplyToLiftSpecialization (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (holderOfSpecializedPermit : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (holderOfSpecializedPermit)

/-- T-11.1, s. 22. -/
def comparableServiceUnderOrdinaryPermitGate
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (ordinaryTaxiPermitHolder nonspecializedRequirementsMet : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (ordinaryTaxiPermitHolder ∧ nonspecializedRequirementsMet)

/-- T-11.1, s. 23. -/
def defaultTaxiPermitExpiry (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (monthDay : Nat) (contraryRule : Bool) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (monthDay = 331 ∧ contraryRule = false)

/-- T-11.1, s. 24. -/
def paymentMustBeRefusedGrounds
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (conditionsNotMet groundsForSuspensionOrCancellation unpaidAtExpiry : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (conditionsNotMet ∨ groundsForSuspensionOrCancellation ∨ unpaidAtExpiry)

/-- T-11.1, s. 25. -/
def renewalApplicationAfterRefusalTimely (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (daysAfterRefusal : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (daysAfterRefusal ≤ 15)

/-- T-11.1, s. 26. -/
def secondQualifyingConvictionSuspensionMonths (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (months : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (months = 6)

/-- T-11.1, s. 27. -/
def firstSpecializedRegistrationWithdrawalMonths (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (months : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (months = 3)

/-- T-11.1, s. 28. -/
def unapprovedServiceChangeSanctionGround
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (discontinuesLimitsOrExtendsAuthorizedService : Prop) (commissionAuthorized : Bool) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (discontinuesLimitsOrExtendsAuthorizedService ∧ commissionAuthorized = false)

/-- T-11.1, s. 29. -/
def permitCancellationRequiredForOperatingDuringSuspension
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (taxiOperatedDuringStatutorySuspension : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (taxiOperatedDuringStatutorySuspension)

/-- T-11.1, s. 30. -/
def registrationWithdrawalRequestScope
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (unpardonedSectionThreeConviction : Prop) (vehicleUsedForOffence vehicleReplacesOffenceVehicle : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (unpardonedSectionThreeConviction ∧ (vehicleUsedForOffence ∨ vehicleReplacesOffenceVehicle))

/-- T-11.1, s. 31. -/
def registrationRestorationRequiresCommissionAuthorization (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (commissionAuthorized : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (commissionAuthorized)

/-- T-11.1, s. 32. -/
def commissionAdverseActionNoticeGate
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (writtenNoticeUnderAdministrativeJusticeAct : Prop) (observationDays : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (writtenNoticeUnderAdministrativeJusticeAct ∧ 10 ≤ observationDays)

/-- T-11.1, s. 32.1. -/
def transferApplicationBarForPendingSanction
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (commissionSuspensionOrCancellationProceedingPending : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (commissionSuspensionOrCancellationProceedingPending)

/-- T-11.1, s. 32.2. -/
def specializedTransferApplicationWait (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (yearsSinceSpecialization : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (2 ≤ yearsSinceSpecialization)

/-- T-11.1, s. 33. -/
def intendedTaxiUndertakingAcquisitionNoticeDue
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (intendsDirectOrIndirectInterestAcquisition : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (intendsDirectOrIndirectInterestAcquisition)

/-- T-11.1, s. 33.1. -/
def driverConcurrentInterestRestrictionScope
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (driverAcquiresOrRetainsInterestInPermitHolderUndertaking concurrentArrangementCovered : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (driverAcquiresOrRetainsInterestInPermitHolderUndertaking ∧ concurrentArrangementCovered)

/-- T-11.1, s. 33.2. -/
def municipalPowerTerritorialGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (municipalityOutsideRegulatingRegionalAuthority : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (municipalityOutsideRegulatingRegionalAuthority)

/-- T-11.1, s. 34. -/
def vehicleAssignmentCanCarryPermitOnlyWithTransferAuthorization
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (assignorOrAssigneeObtainedTransferAuthorization : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (assignorOrAssigneeObtainedTransferAuthorization)

/-- T-11.1, s. 35. -/
def interimTaxiOperationScope
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (holderDiedOrLegalPersonWoundUpOrBankrupt qualifyingEstateOrInsolvencyRepresentative : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (holderDiedOrLegalPersonWoundUpOrBankrupt ∧ qualifyingEstateOrInsolvencyRepresentative)

/-- T-11.1, s. 36. -/
def interimOperationDurationGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (months : Nat) (specialCommissionAuthorization : Bool) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (months ≤ 6 ∨ specialCommissionAuthorization = true)

/-- T-11.1, s. 37. -/
def transferApplicantQualificationGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (assigneeMeetsRegulatoryTaxiPermitRequirements : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (assigneeMeetsRegulatoryTaxiPermitRequirements)

/-- T-11.1, s. 38. -/
def permitProhibitedTransaction
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (revendicationRight contractRetainsPermitWithAssignorPendingCondition : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (revendicationRight ∨ contractRetainsPermitWithAssignorPendingCondition)

/-- T-11.1, s. 39. -/
def replacementTaxiPriorRegistrationRequired (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (permitHolderChangesTaxi : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (permitHolderChangesTaxi)

/-- T-11.1, s. 39.0.1. -/
def specifiedTransferRelatedSanctionNoticeGate
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (writtenNoticeAsRequired : Prop) (daysToPresentObservations : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (writtenNoticeAsRequired ∧ 10 ≤ daysToPresentObservations)

/-- T-11.1, s. 39.1. -/
def driversPermitDefaultTerritory
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (correspondsToRegionalAuthorityTerritory : Prop) (regulatoryException : Bool) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (correspondsToRegionalAuthorityTerritory ∧ regulatoryException = false)

/-- T-11.1, s. 39.2. -/
def driversPermitOperationTerritorialGate
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (taxiOperatedUnderPermitIssuedForApplicableTerritory : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (taxiOperatedUnderPermitIssuedForApplicableTerritory)

/-- T-11.1, s. 40. -/
def driversPermitRenewalPaymentAndQualificationGate
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (annualDutiesPaid prescribedConditionsMet : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (annualDutiesPaid ∧ prescribedConditionsMet)

/-- T-11.1, s. 41. -/
def permitPhotoRequirement (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (photoOfHolder takenBySaaqOrRegionalAuthority : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (photoOfHolder ∧ takenBySaaqOrRegionalAuthority)

/-- T-11.1, s. 41.1. -/
def driversPermitIssuerGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (competentRegionalAuthority saaqWhenApplicable : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (competentRegionalAuthority ∨ saaqWhenApplicable)

/-- T-11.1, s. 41.2. -/
def regionalPermitIssuanceNoticeDue (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (regionalAuthorityIssuedDriversPermit : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (regionalAuthorityIssuedDriversPermit)

/-- T-11.1, s. 41.3. -/
def driversPermitPrescribedConditionsGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (governmentOrRegionalConditionsMet : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (governmentOrRegionalConditionsMet)

/-- T-11.1, s. 41.4. -/
def driversExaminationContentGate
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (coversRegulations coversPrincipalSitesAndRoads urbanAreaIncluded : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (coversRegulations ∧ (urbanAreaIncluded → coversPrincipalSitesAndRoads))

/-- T-11.1, s. 41.4.0.1. -/
def renewalWithTrainingRequirement
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (attendedPrescribedTraining otherConditionsMet dutiesAndCostsPaid : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (attendedPrescribedTraining ∧ otherConditionsMet ∧ dutiesAndCostsPaid)

/-- T-11.1, s. 41.4.1. -/
def indictableOffenceRequiresDriverPermitRevocation
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (indictableConvictionRelatedToPermitUse : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (indictableConvictionRelatedToPermitUse)

/-- T-11.1, s. 41.4.2. -/
def driverPermitRevocationOnLossOfQualifications
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (ceasedMeetingSectionFortyOnePointThreeRequirements : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (ceasedMeetingSectionFortyOnePointThreeRequirements)

/-- T-11.1, s. 41.4.3. -/
def driverPermitReapplicationWait (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (monthsSinceSaaqRevocation : Nat) (pardoned : Bool) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (3 ≤ monthsSinceSaaqRevocation ∨ pardoned = true)

/-- T-11.1, s. 41.5. -/
def saaqPermitActionFollowsDriverLicenceAction
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (taxiDriversPermitIssuedBySaaq driverLicenceSuspendedOrRevoked : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (taxiDriversPermitIssuedBySaaq ∧ driverLicenceSuspendedOrRevoked)

/-- T-11.1, s. 41.6. -/
def restrictedLicenceBlocksConsequentialRevocation
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (driversLicenceRevoked restrictedLicenceIssued : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (driversLicenceRevoked ∧ restrictedLicenceIssued)

/-- T-11.1, s. 41.7. -/
def driversPermitMustBeReturned (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (driversPermitSuspendedOrRevoked : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (driversPermitSuspendedOrRevoked)

/-- T-11.1, s. 41.8. -/
def peaceOfficerConfiscationRequestGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (refusedOrFailedToReturnPermit : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (refusedOrFailedToReturnPermit)

/-- T-11.1, s. 42. -/
def privateTaxiTariffRegulationScope (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (privateTransportationByTaxi : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (privateTransportationByTaxi)

/-- T-11.1, s. 42.1. -/
def limousinePermitHolderMayInterveneInTaxiTariff
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (taxiTariffsFixed limousineOrDeluxeLimousinePermit : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (taxiTariffsFixed ∧ limousineOrDeluxeLimousinePermit)

/-- T-11.1, s. 42.2. -/
def draftTariffRegulationPublicationException (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (draftUnderSectionFortyTwo : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (draftUnderSectionFortyTwo)

end QuebecLaw.HistoricalTaxiTransport.Provisions001To066
