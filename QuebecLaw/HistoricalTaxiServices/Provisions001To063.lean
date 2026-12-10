namespace QuebecLaw.HistoricalTaxiServices.Provisions001To063

/-- S-6.01 was repealed on 2020-10-10. Verify that the archived wording of
    the specific section applies to the event before invoking its model. -/
def historicalApplicability (eventDate : Nat) (archivedWordingVerified : Prop) : Prop :=
  eventDate < 20201010 ∧ archivedWordingVerified

/-- Section 1. Historical taxi transportation scheme encompasses ordinary and limousine classes. -/
def historicalTaxiServiceScope
    (eventDate : Nat) (archivedWordingVerified : Prop) (ordinaryTaxi limousine grandLuxeLimousine : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (ordinaryTaxi ∨ limousine ∨ grandLuxeLimousine)

/-- Section 2. Automobile definition excludes buses and minibuses. -/
def historicalAutomobileDefinition
    (eventDate : Nat) (archivedWordingVerified : Prop) (motorVehicleWithinHighwaySafetyCode busOrMinibus : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (motorVehicleWithinHighwaySafetyCode ∧ ¬ busOrMinibus)

/-- Section 4. Offering or providing taxi service requires owner's permit authority. -/
def taxiServiceRequiresOwnerPermit
    (eventDate : Nat) (archivedWordingVerified : Prop) (offersOrProvidesTaxiServices authorizedByOwnerPermit : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (offersOrProvidesTaxiServices → authorizedByOwnerPermit)

/-- Section 4.1. Deemed organized commercial activity, permit and attached automobile appropriated for enterprise. -/
def ownerPermitEconomicActivityDeemed
    (eventDate : Nat) (archivedWordingVerified : Prop) (holdsTaxiOwnerPermit : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (holdsTaxiOwnerPermit)

/-- Section 5. Owner personal-operation route requires taxi owner's and driver's permits. -/
def ownerPersonallyOperatesUnderPermit
    (eventDate : Nat) (archivedWordingVerified : Prop) (taxiOwnerPermit validDriverPermit : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (taxiOwnerPermit ∧ validDriverPermit)

/-- Section 5.1. Government determines servicing areas and Minister posts decision. -/
def servicingAreaDecisionGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (governmentDeterminesNumberAndTerritories ministerPublishesDepartmentWebsite : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (governmentDeterminesNumberAndTerritories ∧ ministerPublishesDepartmentWebsite)

/-- Section 5.2. Permit deemed issued for new defined area that covers all prior area. -/
def deemedNewServicingArea
    (eventDate : Nat) (archivedWordingVerified : Prop) (governmentDecisionEffective newAreaCoversEntireOldPermitArea : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (governmentDecisionEffective ∧ newAreaCoversEntireOldPermitArea)

/-- Section 6. Ordinary out-of-area route when territory lacks permit or trip has one endpoint in permit area. -/
def ordinaryExtraAreaServiceGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (territoryHasNoOtherPermit pickupOrDestinationInOwnPermitArea : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (territoryHasNoOtherPermit ∨ pickupOrDestinationInOwnPermitArea)

/-- Section 6.1. Two or more passengers may share same-destination or same-route trip with technology-enabled prior cost agreement. -/
def separatePassengersSharedTripGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (holdsOwnerPermit separatelyRequested sameDestinationOrRoute technologicalAdvanceCostSharing : Prop) (passengers : Nat) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (holdsOwnerPermit ∧ separatelyRequested ∧ sameDestinationOrRoute ∧ technologicalAdvanceCostSharing ∧ 2 ≤ passengers)

/-- Section 7. Owner may offer shared service under authorized contract. -/
def contractualSharedTransitGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (hasTaxiOwnerPermit contractWithMunicipalSupramunicipalOrAuthorizedPerson : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (hasTaxiOwnerPermit ∧ contractWithMunicipalSupramunicipalOrAuthorizedPerson)

/-- Section 8. Owner may use only regulatorily compliant vehicles for approved category. -/
def permittedTaxiAutomobileGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (automobileMeetsRegulations categoryApprovedByCommission : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (automobileMeetsRegulations ∧ categoryApprovedByCommission)

/-- Section 9. Paid owner access to qualifying driver offence/conviction information. -/
def ownerDriverOffenceInformationAccess
    (eventDate : Nat) (archivedWordingVerified : Prop) (holdsOwnerPermit feesPaid coveredDriverOffenceOrConvictionInformation : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (holdsOwnerPermit ∧ feesPaid ∧ coveredDriverOffenceOrConvictionInformation)

/-- Section 10. For issuance after June 10, 2009, accessibility required unless Commission finds supply sufficient. -/
def postCutoffAccessibleTaxiIssuanceGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (accessibleTaxi commissionFindsExistingSupplySufficient : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (accessibleTaxi ∨ commissionFindsExistingSupplySufficient)

/-- Section 10.1. Government may set area-level permit limits by relevant service categories and conditions. -/
def areaPermitCeilingAuthority
    (eventDate : Nat) (archivedWordingVerified : Prop) (governmentDeterminesArea categoryAndConditionsApplicable : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (governmentDeterminesArea ∧ categoryAndConditionsApplicable)

/-- Section 11. Owner permit issued for up to five years, with end-of-term nonrenewal under section 11. -/
def ownerPermitInitialTermGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (years : Nat) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (years ≤ 5)

/-- Section 12. Commission may authorize specialized Québec-wide service for permit with qualifying prior coverage. -/
def specializedServiceOutOfAreaAuthority
    (eventDate : Nat) (archivedWordingVerified : Prop) (ownsPermit originalAreaFitsQualifyingTerritory commissionAuthorizes : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (20020630 ≤ eventDate ∧ ownsPermit ∧ originalAreaFitsQualifyingTerritory ∧ commissionAuthorizes)

/-- Section 13. Government can identify authority and powers by order. -/
def governmentTaxiControlDelegationOrder
    (eventDate : Nat) (archivedWordingVerified : Prop) (governmentOrder identifiesRecognizedMunicipalOrSupramunicipalAuthority specifiesRegulatoryAndControlPowers : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (governmentOrder ∧ identifiesRecognizedMunicipalOrSupramunicipalAuthority ∧ specifiesRegulatoryAndControlPowers)

/-- Section 14. Specialized service permit holder follows regulation conditions. -/
def specializedTaxiServiceCompliance
    (eventDate : Nat) (archivedWordingVerified : Prop) (providesSpecializedService compliesWithRegulatoryConditions : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (providesSpecializedService → compliesWithRegulatoryConditions)

/-- Section 15. Owner offering comparable service remains bound to honor nonspecialized private requests under provision. -/
def comparableServiceOrdinaryRequestDuty
    (eventDate : Nat) (archivedWordingVerified : Prop) (offersComparableSpecializedService nonspecializedPrivateRequest : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (offersComparableSpecializedService ∧ nonspecializedPrivateRequest)

/-- Section 16. Annual March 31 expiry and fee-based renewal subject to barriers. -/
def annualOwnerPermitRenewalGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (annualDutiesPaidToCommissionOrMandatary permitRevocable permitExpiredAndNotRenewable : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (annualDutiesPaidToCommissionOrMandatary ∧ ¬ permitRevocable ∧ ¬ permitExpiredAndNotRenewable)

/-- Section 17. Commission can excuse lateness when proved beyond control within sixty days and costs paid. -/
def lateAnnualDutiesReliefGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (regulatoryCostsPaid provesFailureBeyondControl : Prop) (daysAfterExpiry : Nat) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (regulatoryCostsPaid ∧ provesFailureBeyondControl ∧ daysAfterExpiry ≤ 60)

/-- Section 18. Four mandatory historical grounds, with conviction supplied as legally covered. -/
def mandatoryOwnerRevocationGround
    (eventDate : Nat) (archivedWordingVerified : Prop) (coveredRecentPermitUseConviction unpaidAnnualDuties prohibitedPublicInterestPractice allowedUseWhileSuspended : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (coveredRecentPermitUseConviction ∨ unpaidAnnualDuties ∨ prohibitedPublicInterestPractice ∨ allowedUseWhileSuspended)

/-- Section 19. Archive-final version prohibits assignment, transfer and acquisition of interest. -/
def ordinaryOwnerPermitDispositionProhibited
    (eventDate : Nat) (archivedWordingVerified : Prop) (assignment transfer acquisitionOfInterest : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (assignment ∨ transfer ∨ acquisitionOfInterest)

/-- Section 20. Historical legacy transfer for permit issued before November 15, 2000 with stated conditions. -/
def legacyPermitTransferAuthorizationGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (commissionAuthorizes qualifyingAcquirer meetsRegulatoryConditions consistentWithPublicInterest noSuspensionOrRevocationProceeding hypothecConsentIfRequired : Prop) (originalIssueDate : Nat) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (originalIssueDate < 20001115 ∧ commissionAuthorizes ∧ qualifyingAcquirer ∧ meetsRegulatoryConditions ∧ consistentWithPublicInterest ∧ noSuspensionOrRevocationProceeding ∧ hypothecConsentIfRequired)

/-- Section 21. Notice to Commission required for proposed direct or indirect acquisition in enterprise. -/
def intendedEnterpriseInterestNoticeDuty
    (eventDate : Nat) (archivedWordingVerified : Prop) (proposedDirectOrIndirectInterest permitHolderEnterprise : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (proposedDirectOrIndirectInterest ∧ permitHolderEnterprise)

/-- Section 22. Identifies transfer-and-operation arrangement addressed by public interest rule. -/
def coveredOwnershipAndOperationArrangement
    (eventDate : Nat) (archivedWordingVerified : Prop) (driverTransfersAutomobileToPermitHolder attachedToPermit contractMakesSameDriverOperator : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (driverTransfersAutomobileToPermitHolder ∧ attachedToPermit ∧ contractMakesSameDriverOperator)

/-- Section 23. Special Commission authorization required even temporarily pending transfer decision. -/
def pendingOwnerTransferUseGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (transferDecisionPending specialCommissionAuthorization : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (transferDecisionPending → specialCommissionAuthorization)

/-- Section 24. Driver permit enables occupation in qualifying automobile. -/
def driverOccupationPermitGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (hasTaxiDriverPermit automobileAttachedToOwnersPermit : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (hasTaxiDriverPermit ∧ automobileAttachedToOwnersPermit)

/-- Section 25. Société or delegated municipal/supramunicipal authority issues driver's permit. -/
def driverPermitIssuerGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (societeIssues authorizedDelegateIssues : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (societeIssues ∨ authorizedDelegateIssues)

/-- Section 26. Exam, payment, compliance and conviction eligibility for obtaining/maintaining/renewing driver permit. -/
def driverPermitQualificationGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (passesApplicableKnowledgeExam coveredDisqualifyingConviction paidAnnualDuties satisfiesRegulations : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (passesApplicableKnowledgeExam ∧ ¬ coveredDisqualifyingConviction ∧ paidAnnualDuties ∧ satisfiesRegulations)

/-- Section 27. Territorial course requirement applies where prescribed. -/
def territorialDriverQualificationGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (regulationAppliesToTerritory courseRequirementApplies courseRequirementMet : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    ((regulationAppliesToTerritory ∧ courseRequirementApplies) → courseRequirementMet)

/-- Section 28. Photo by authorized issuer, permit number and regulatory content. -/
def driverPermitContentGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (photoTakenByAuthorizedIssuer bearsNumber otherRegulatoryInformation : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (photoTakenByAuthorizedIssuer ∧ bearsNumber ∧ otherRegulatoryInformation)

/-- Section 29. Qualifying conviction revokes driver permit by operation of law. -/
def driverPermitRevokedByLaw
    (eventDate : Nat) (archivedWordingVerified : Prop) (convictionQualifiesUnder26 : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (convictionQualifiesUnder26)

/-- Section 30. Société suspends or revokes its taxi permit on ordinary licence action unless qualifying restricted permit. -/
def societeMustActOnLicenceChange
    (eventDate : Nat) (archivedWordingVerified : Prop) (societeIssuedTaxiPermit ordinaryLicenceSuspendedOrRevoked restrictedPermitUnder118 : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (societeIssuedTaxiPermit ∧ ordinaryLicenceSuspendedOrRevoked ∧ ¬ restrictedPermitUnder118)

/-- Section 31. Driver must return suspended/revoked permit to Société or relevant issuing authority. -/
def returnDriverPermitDuty
    (eventDate : Nat) (archivedWordingVerified : Prop) (permitSuspendedOrRevoked returnedToIssuer : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (permitSuspendedOrRevoked → returnedToIssuer)

/-- Section 31.1. Québec police provide information needed for incorporated impediment inquiries. -/
def policeInformationDutyGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (regulatoryCasesAndConditions metStatutoryImpedimentInquiryScope : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (regulatoryCasesAndConditions ∧ metStatutoryImpedimentInquiryScope)

/-- Section 31.2. Investigation confined to listed offence categories. -/
def policeInvestigationSubjectGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (legallyListedOffenceCategory : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (legallyListedOffenceCategory)

/-- Section 32. Commission issues permit for covered area if applicant pays fees and qualifies. -/
def intermediaryPermitIssuanceGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (operatesInCoveredTerritory regulatoryFeesPaid otherRegulatoryConditionsMet : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (operatesInCoveredTerritory ∧ regulatoryFeesPaid ∧ otherRegulatoryConditionsMet)

/-- Section 33. Intermediary permit term capped at five years and nontransferable, with renewal permitted at expiry. -/
def intermediaryPermitTermGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (years : Nat) (assignedOrTransferred : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (years ≤ 5 ∧ ¬ assignedOrTransferred)

/-- Section 34. Permit required for listed services in covered area. -/
def intermediaryServicePermitRequired
    (eventDate : Nat) (archivedWordingVerified : Prop) (providesListedServicesInCoveredArea holdsIntermediaryPermit : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (providesListedServicesInCoveredArea → holdsIntermediaryPermit)

/-- Section 34.2. One branch of discipline covers recent convictions and unappealed unpaid fines. -/
def intermediaryPermitDisciplineGround
    (eventDate : Nat) (archivedWordingVerified : Prop) (recentRelevantConviction unpaidCoveredFineNotOnAppeal : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (recentRelevantConviction ∨ unpaidCoveredFineNotOnAppeal)

/-- Section 48. Driver keeps copy of employment or lease contract in vehicle under custody/control. -/
def contractCopyMustBeKeptInVehicle
    (eventDate : Nat) (archivedWordingVerified : Prop) (driverPermitHolder vehicleInCustodyOrControl copyOfEmploymentOrLeaseInVehicle : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    ((driverPermitHolder ∧ vehicleInCustodyOrControl) → copyOfEmploymentOrLeaseInVehicle)

/-- Section 49. Restricted owner/intermediary holder must notify covered permit holders. -/
def restrictedPermitNotificationDuty
    (eventDate : Nat) (archivedWordingVerified : Prop) (ownerOrIntermediaryPermitHolder operationalRestrictions : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (ownerOrIntermediaryPermitHolder ∧ operationalRestrictions)

/-- Section 50. Listed services only supplied to holder of relevant owner or driver permit. -/
def brokerageRecipientPermitGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (listedServiceProvided recipientHasOwnerPermit recipientHasDriverPermit : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (listedServiceProvided → recipientHasOwnerPermit ∨ recipientHasDriverPermit)

/-- Section 51. Covered driver must complete, update and retain prescribed inspection report. -/
def driverInspectionReportDuty
    (eventDate : Nat) (archivedWordingVerified : Prop) (coveredTaxiDriver updatedReportInVehicle : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (coveredTaxiDriver → updatedReportInVehicle)

/-- Section 52. Defect discovered after departure promptly reported in prescribed manner. -/
def afterDepartureDefectNotification
    (eventDate : Nat) (archivedWordingVerified : Prop) (discoversDefectAfterDeparture promptlyReportsAsPrescribed : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (discoversDefectAfterDeparture → promptlyReportsAsPrescribed)

/-- Section 53. Operating covered taxi or limousine is barred after inspection identifies a section 58 major defect. -/
def majorDefectOperationProhibited
    (eventDate : Nat) (archivedWordingVerified : Prop) (coveredVehicle majorDefectDiscoveredDuringInspection : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (coveredVehicle ∧ majorDefectDiscoveredDuringInspection)

/-- Section 54. Driver promptly reports covered licensing change to taxi owner. -/
def driverLicenceChangeReportDuty
    (eventDate : Nat) (archivedWordingVerified : Prop) (coveredTaxiOrDrivingLicenceChangedSuspendedOrRevoked promptlyInformsOwnerAsPrescribed : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (coveredTaxiOrDrivingLicenceChangedSuspendedOrRevoked → promptlyInformsOwnerAsPrescribed)


end QuebecLaw.HistoricalTaxiServices.Provisions001To063
