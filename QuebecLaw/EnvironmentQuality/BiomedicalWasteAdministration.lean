namespace QuebecLaw.EnvironmentQuality.BiomedicalWasteAdministration

/-- Section 1. Regulated waste classification as an input. -/
def BiomedicalWasteScopeApplies
    (fallsWithinRegulatedWasteClass : Prop) : Prop :=
  fallsWithinRegulatedWasteClass

/-- Section 2. Express classification exclusions. -/
def BiomedicalWasteScopeExclusionApplies
    (fallsWithinExpressExclusion : Prop) : Prop :=
  fallsWithinExpressExclusion

/-- Section 3. Listed duties do not apply to authorization-exempt carrier. -/
def ExemptCarrierOmittedDuties
    (carrierExemptFromQ2Authorization listedExcludedProvision : Prop) : Prop :=
  carrierExemptFromQ2Authorization ∧ listedExcludedProvision

/-- Section 3.1. Specified provisions alone apply to qualifying generator. -/
def LimitedGeneratorDutiesApply
    (qualifyingHouseholdGenerator provisionInApplicableList : Prop) : Prop :=
  qualifyingHouseholdGenerator ∧ provisionInApplicableList

/-- Section 3.2. Specified obligations for nonprofit collection or storage operator. -/
def LimitedNonprofitCollectionDutiesApply
    (qualifyingNonprofitOperator provisionInApplicableList : Prop) : Prop :=
  qualifyingNonprofitOperator ∧ provisionInApplicableList

/-- Section 3.3. Limited application to qualifying treatment operator. -/
def LimitedTreatmentOperatorDutiesApply
    (qualifyingTreatmentOperator provisionInApplicableList : Prop) : Prop :=
  qualifyingTreatmentOperator ∧ provisionInApplicableList

/-- Section 4. Applies in statutory agricultural or reserved area. -/
def BiomedicalRegulationAppliesInAgriculturalZone
    (coveredActivity agriculturalZoneOrReservedArea : Prop) : Prop :=
  coveredActivity ∧ agriculturalZoneOrReservedArea

/-- Section 5. Requires compliance for specified waste classes. -/
def PrescribedTreatmentRequirementSatisfied
    (coveredWasteClass legallyPrescribedTreatmentVerified : Prop) : Prop :=
  coveredWasteClass → legallyPrescribedTreatmentVerified

/-- Section 6. Treatment compliance for other covered classes. -/
def OtherPrescribedTreatmentRequirementsSatisfied
    (anotherCoveredWasteClass treatmentComplianceVerified : Prop) : Prop :=
  anotherCoveredWasteClass → treatmentComplianceVerified

/-- Section 8. Equipment must be maintained in working order. -/
def BiomedicalEquipmentMaintenanceDutySatisfied
    (coveredEquipment equipmentInGoodWorkingOrder : Prop) : Prop :=
  coveredEquipment → equipmentInGoodWorkingOrder

/-- Section 9. Prescribed residue containment duty. -/
def TreatmentResidueContainmentDutySatisfied
    (coveredTreatmentResidue regulatoryContainmentVerified : Prop) : Prop :=
  coveredTreatmentResidue → regulatoryContainmentVerified

/-- Section 10. Abstract prohibited handling classification. -/
def ProhibitedBiomedicalWasteHandlingApplies
    (coveredWasteClass contravenesSection10Prohibition : Prop) : Prop :=
  coveredWasteClass ∧ contravenesSection10Prohibition

/-- Section 11. Prohibition on discharge into sewer. -/
def ProhibitedBiomedicalWasteDischargeApplies
    (coveredWasteClass dischargedIntoSewer : Prop) : Prop :=
  coveredWasteClass ∧ dischargedIntoSewer

/-- Section 12. Record proves shipment to lawful recipient and contains required particulars. -/
def BiomedicalShipmentRecordDutySatisfied
    (coveredOperatorShipsWaste shipmentToLawfulRecipientDocumented requiredInformationInRecord : Prop) : Prop :=
  coveredOperatorShipsWaste → shipmentToLawfulRecipientDocumented ∧ requiredInformationInRecord

/-- Section 13. Daily register and separate entries for shipments from outside Québec. -/
def BiomedicalFacilityDailyRegisterSatisfied
    (coveredFacilityOperator dailyRegisterComplete wasteFromOutsideQuebec separateEntriesAndRecipientAddress : Prop) : Prop :=
  coveredFacilityOperator → dailyRegisterComplete ∧ (wasteFromOutsideQuebec → separateEntriesAndRecipientAddress)

/-- Section 14. Carrier daily record duty. -/
def BiomedicalTransportDailyRegisterSatisfied
    (coveredCarrier dailyRegisterIncludesRequiredShipmentDetails : Prop) : Prop :=
  coveredCarrier → dailyRegisterIncludesRequiredShipmentDetails

/-- Section 15. Annual April 1 reporting under appropriate schedule. -/
def BiomedicalAnnualReportSatisfied
    (coveredOperator AprilFirstReportPrepared applicableScheduleFormUsed : Prop) : Prop :=
  coveredOperator → AprilFirstReportPrepared ∧ applicableScheduleFormUsed

/-- Section 16. Retention and production on Minister request. -/
def BiomedicalRecordsRetentionAndProductionSatisfied
    (subjectToRecordRequirements keptAtLeastFiveYearsAfterLastEntry ministerRequested producedToMinister : Prop) : Prop :=
  subjectToRecordRequirements → keptAtLeastFiveYearsAfterLastEntry ∧ (ministerRequested → producedToMinister)

/-- Section 17. Access limited to authorized registered persons. -/
def BiomedicalSiteAccessDutySatisfied
    (coveredSite accessLimitedToAuthorizedPersonsListedInRegister siteSecurityRequirementVerified : Prop) : Prop :=
  coveredSite → accessLimitedToAuthorizedPersonsListedInRegister ∧ siteSecurityRequirementVerified

/-- Section 19. Generator subdivision actor scope. -/
def GeneratorSubdivisionApplies
    (operatorOfGenerationSite : Prop) : Prop :=
  operatorOfGenerationSite

/-- Section 20. Onsite storage exclusion from Q-2 §66. -/
def OnsiteStorageExceptionApplies
    (coveredWasteStoredAtGenerationSite : Prop) : Prop :=
  coveredWasteStoredAtGenerationSite

/-- Section 21. Segregation duty assessed as legal compliance. -/
def BiomedicalSeparationDutySatisfied
    (coveredWaste regulatorySeparationDutyMet : Prop) : Prop :=
  coveredWaste → regulatorySeparationDutyMet

/-- Section 22. Shipment packaging obligation at generation site. -/
def BiomedicalShipmentPackagingDutySatisfied
    (coveredShipment prescribedPackagingComplianceVerified : Prop) : Prop :=
  coveredShipment → prescribedPackagingComplianceVerified

/-- Section 23. Shipper labels each covered container in prescribed form. -/
def BiomedicalShipmentLabellingDutySatisfied
    (coveredContainer labelConformsToScheduleIII shipperCompletedAndAffixedLabel : Prop) : Prop :=
  coveredContainer → labelConformsToScheduleIII ∧ shipperCompletedAndAffixedLabel

/-- Section 24. Duty to ship to recipient permitted for legal waste class. -/
def BiomedicalShipmentRecipientDutySatisfied
    (shipmentCoveredBySection sentToRecipientLegallyAuthorizedForClass : Prop) : Prop :=
  shipmentCoveredBySection → sentToRecipientLegallyAuthorizedForClass

/-- Section 25. Consignment only to carrier qualifying under referenced regulatory scheme. -/
def BiomedicalCarrierConsignmentDutySatisfied
    (coveredConsignment carrierLegallyQualifiedUnderReferencedRegulation : Prop) : Prop :=
  coveredConsignment → carrierLegallyQualifiedUnderReferencedRegulation

/-- Section 27. Subdivision scope for covered offsite facilities. -/
def OffsiteFacilitySubdivisionApplies
    (personOrMunicipality establishesModifiesOrOperatesCoveredOffsiteFacility : Prop) : Prop :=
  personOrMunicipality ∧ establishesModifiesOrOperatesCoveredOffsiteFacility

/-- Section 27.1. Limited duties for qualifying public institution. -/
def QualifyingPublicInstitutionLimitedDutiesApply
    (publicInstitutionQualifies provisionWithinApplicableList : Prop) : Prop :=
  publicInstitutionQualifies ∧ provisionWithinApplicableList

/-- Section 28. Facility design compliance obligation. -/
def BiomedicalFacilityDesignDutySatisfied
    (coveredFacility statutoryDesignComplianceVerified : Prop) : Prop :=
  coveredFacility → statutoryDesignComplianceVerified

/-- Section 29. Required equipment at operation site. -/
def BiomedicalFacilityEquipmentDutySatisfied
    (coveredFacility requiredEquipmentAvailableOnOperatingSite : Prop) : Prop :=
  coveredFacility → requiredEquipmentAvailableOnOperatingSite

/-- Section 31. Receiving facility has prescribed unloading obligation. -/
def BiomedicalReceivingDutySatisfied
    (coveredReception legallyRequiredUnloadingComplianceVerified : Prop) : Prop :=
  coveredReception → legallyRequiredUnloadingComplianceVerified

/-- Section 32. Duty to refuse deliveries failing mandatory requirements. -/
def BiomedicalDeliveryMustBeRefused
    (coveredStorageOrTreatmentFacility conditionsOf10And22And23Satisfied : Prop) : Prop :=
  coveredStorageOrTreatmentFacility ∧ ¬ conditionsOf10And22And23Satisfied

/-- Section 33. Covered storage must meet applicable legal conditions. -/
def BiomedicalStorageDutySatisfied
    (coveredStorage prescribedStorageComplianceVerified : Prop) : Prop :=
  coveredStorage → prescribedStorageComplianceVerified

/-- Section 34. Sections 24 and 25 apply with necessary modifications. -/
def BiomedicalOffsiteShipmentRulesApply
    (coveredRemovalFromStorageAndShipmentToTreatment : Prop) : Prop :=
  coveredRemovalFromStorageAndShipmentToTreatment

/-- Section 35. No acceptance during permanent cessation or qualifying suspension. -/
def BiomedicalDeliveryAcceptanceProhibited
    (permanentShutdown temporarySuspension : Prop) (suspensionDays : Nat) : Prop :=
  permanentShutdown ∨ (temporarySuspension ∧ 4 ≤ suspensionDays)

/-- Section 36. Written shutdown and completion notices and advance timetable. -/
def BiomedicalShutdownNotificationSatisfied
    (permanentCessation ministerGivenWrittenDateAndTimetable writtenCompletionNoticeSent : Prop) (daysBeforeShutdown : Nat) : Prop :=
  permanentCessation → ministerGivenWrittenDateAndTimetable ∧ 30 ≤ daysBeforeShutdown ∧ writtenCompletionNoticeSent

/-- Section 37. Exclusive use duty for covered transport vehicles or containers. -/
def BiomedicalCarrierDedicatedUseDutySatisfied
    (equipmentUsedForRegulatedTransport exclusiveUseRequirementMet : Prop) : Prop :=
  equipmentUsedForRegulatedTransport → exclusiveUseRequirementMet

end QuebecLaw.EnvironmentQuality.BiomedicalWasteAdministration
