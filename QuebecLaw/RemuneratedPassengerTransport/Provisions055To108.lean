namespace QuebecLaw.RemuneratedPassengerTransport.Provisions055To108

/-- T-11.2, s. 54. -/
def qualifiedVehicleAccessoryDutySatisfied (prescribedAccessoryAffixed : Prop) : Prop :=
  prescribedAccessoryAffixed

/-- T-11.2, s. 55. -/
def dailyPassengerVehicleInspectionSatisfied
    (basicInspectionBeforeFirstUse requiredProofAvailable : Prop) : Prop :=
  basicInspectionBeforeFirstUse ∧ requiredProofAvailable

/-- T-11.2, s. 56. -/
def driverMechanicalInspectionCertificateRequired
    (exceedsRegulatoryMileageOrAge usesAutoForCoveredTransportation : Prop) : Prop :=
  exceedsRegulatoryMileageOrAge ∧ usesAutoForCoveredTransportation

/-- T-11.2, s. 57. -/
def driverGeolocationComplianceSatisfied
    (deviceRemainsFunctional missingStatutoryDataEnteredTimely : Prop) : Prop :=
  deviceRemainsFunctional ∧ missingStatutoryDataEnteredTimely

/-- T-11.2, s. 58. -/
def minorVehicleDefectRepairIntervalSatisfied
    (classifiedMinorDefect : Prop) (hoursUntilRepair : Nat) : Prop :=
  classifiedMinorDefect ∧ hoursUntilRepair ≤ 48

/-- T-11.2, s. 59. -/
def driverVehicleDefectNotificationSatisfied
    (coveredDefectNoticed ownerNotifiedWithoutDelay : Prop) : Prop :=
  coveredDefectNoticed → ownerNotifiedWithoutDelay

/-- T-11.2, s. 60. -/
def driverRepairedMajorDefectProofSatisfied
    (offeringCoveredTransport majorDefectRepaired certifiedMechanicReportAvailable : Prop) : Prop :=
  (offeringCoveredTransport ∧ majorDefectRepaired) → certifiedMechanicReportAvailable

/-- T-11.2, s. 61. -/
def separatelyRequestedSharedTripAuthorized
    (sameDestinationOrRoute advanceWrittenCostSharingApproval qualifyingPredeterminedScheduledRoute : Prop) : Prop :=
  sameDestinationOrRoute ∧
    (advanceWrittenCostSharingApproval ∨ qualifyingPredeterminedScheduledRoute)

/-- T-11.2, s. 61.1. -/
def designatedTripOriginAuthorizationSatisfied
    (tripStartsInRegulatoryPlace placeManagerAuthorized authorizationCopyAvailable : Prop) : Prop :=
  tripStartsInRegulatoryPlace → placeManagerAuthorized ∧ authorizationCopyAvailable

/-- T-11.2, s. 62. -/
def driverDocumentPossessionException
    (requiredDocumentAvailableToInspectorOrInvestigator regulatoryTermsSatisfied : Prop) : Prop :=
  requiredDocumentAvailableToInspectorOrInvestigator ∧ regulatoryTermsSatisfied

/-- T-11.2, s. 63. -/
def authorizedDriverDocumentDutiesSatisfied
    (driverPermitDisplayedInFullView vehicleDocumentAvailable : Prop) : Prop :=
  driverPermitDisplayedInFullView ∧ vehicleDocumentAvailable

/-- T-11.2, s. 64. -/
def authorizedDriverBiennialJudicialRecordSubmissionSatisfied
    (biennialSubmissionDue qualifyingRecordDocumentSentToSociete applicableReasonsIncluded : Prop) : Prop :=
  biennialSubmissionDue → qualifyingRecordDocumentSentToSociete ∧ applicableReasonsIncluded

/-- T-11.2, s. 65. -/
def registeredDriverTransportSystemVehicleSatisfied
    (driverRegistered vehicleRegisteredWithSameOperator : Prop) : Prop :=
  driverRegistered ∧ vehicleRegisteredWithSameOperator

/-- T-11.2, s. 66. -/
def registeredTripOriginAllowed
    (territorySpecified startsWithinTerritory returningAfterOutboundTrip : Prop) : Prop :=
  ¬ territorySpecified ∨ startsWithinTerritory ∨ returningAfterOutboundTrip

/-- T-11.2, s. 67. -/
def registeredDriverSystemIdentityDisplayRequired
    (operatorMustProvideIdentificationDocument usedVehicleForCoveredService : Prop) : Prop :=
  operatorMustProvideIdentificationDocument ∧ usedVehicleForCoveredService

/-- T-11.2, s. 68. -/
def registeredVehicleSystemIdentificationAccessorySatisfied
    (requiredAccessoryAffixed regulatoryConditionsMet : Prop) : Prop :=
  requiredAccessoryAffixed ∧ regulatoryConditionsMet

/-- T-11.2, s. 69. -/
def registeredDriverDefectNoticeToOperatorRequired
    (noticeUnderSection59 autoRegisteredWithSystemOperator : Prop) : Prop :=
  noticeUnderSection59 ∧ autoRegisteredWithSystemOperator

/-- T-11.2, s. 70. -/
def registeredDriverBiennialRecordSubmissionSatisfied
    (biennialSubmissionDue qualifyingPoliceCertificate qualifyingSocieteCertificate submittedToOperator : Prop) : Prop :=
  biennialSubmissionDue → submittedToOperator ∧
    (qualifyingPoliceCertificate ∨ qualifyingSocieteCertificate)

/-- T-11.2, s. 71. -/
def qualifiedAutoOwnerSuppliesRequiredDocumentsAndAccessories
    (providedRegimeAppropriateMaterialsToQualifiedDriver : Prop) : Prop :=
  providedRegimeAppropriateMaterialsToQualifiedDriver

/-- T-11.2, s. 72. -/
def ownerGeolocationDataTransmissionDutySatisfied
    (section21TransmissionSatisfied allApplicableMinisterDesignatedRecipientsCovered : Prop) : Prop :=
  section21TransmissionSatisfied ∧ allApplicableMinisterDesignatedRecipientsCovered

/-- T-11.2, s. 73. -/
def ownerMustPreventProhibitedVehicleOperation
    (defectPreventsUse vehicleNoLongerMeetsRegulatoryConditions : Prop) : Prop :=
  defectPreventsUse ∨ vehicleNoLongerMeetsRegulatoryConditions

/-- T-11.2, s. 74. -/
def majorManufacturerRecallVehicleOperationProhibited
    (qualifyingMajorDefectNotice defectCorrected : Prop) : Prop :=
  qualifyingMajorDefectNotice ∧ ¬ defectCorrected

/-- T-11.2, s. 75. -/
def majorDefectRepairCertificateDutiesSatisfied
    (certifiedMechanicRepairedAccordingToPractice reportObtained forwardedToQualifiedDriver : Prop) : Prop :=
  certifiedMechanicRepairedAccordingToPractice ∧ reportObtained ∧ forwardedToQualifiedDriver

/-- T-11.2, s. 76. -/
def qualifiedVehicleTransferAuthorizationCleared
    (societeAuthorizationRoute cancelledAuthorization struckOffOperatorRegistration : Prop) : Prop :=
  (societeAuthorizationRoute ∧
    cancelledAuthorization) ∨ (¬ societeAuthorizationRoute ∧ struckOffOperatorRegistration)

/-- T-11.2, s. 77. -/
def transportOperatorComplianceMeasuresSatisfied
    (coveredActivitiesPersonsVehiclesMonitored preventiveAndCorrectiveMeasures adequateHumanAndMaterialResources : Prop) : Prop :=
  coveredActivitiesPersonsVehiclesMonitored ∧
    preventiveAndCorrectiveMeasures ∧ adequateHumanAndMaterialResources

/-- T-11.2, s. 78. -/
def transportSystemOperatorEstablishmentSatisfied (establishmentInQuebec : Prop) : Prop :=
  establishmentInQuebec

/-- T-11.2, s. 79. -/
def operatorDefectNotificationToOwnerSatisfied
    (receivedSection69DefectNotice ownerNotifiedPromptly : Prop) : Prop :=
  receivedSection69DefectNotice → ownerNotifiedPromptly

/-- T-11.2, s. 80. -/
def operatorActivitiesReportDutySatisfied
    (reportedToCommission meetsRegulatoryContentMannerAndFrequency : Prop) : Prop :=
  reportedToCommission ∧ meetsRegulatoryContentMannerAndFrequency

/-- T-11.2, s. 81. -/
def operatorCommissionChangeReportingRequired
    (changesQuebecContact changesCoveredName modifiesOrReplacesAccessory changesCoveredPersonsList : Prop) : Prop :=
  changesQuebecContact ∨ changesCoveredName ∨ modifiesOrReplacesAccessory ∨ changesCoveredPersonsList

/-- T-11.2, s. 82. -/
def operatorGeolocationDataRelayDutySatisfied
    (receivedSection21Data forwardedPromptlyToSection72Recipients : Prop) : Prop :=
  receivedSection21Data → forwardedPromptlyToSection72Recipients

/-- T-11.2, s. 83. -/
def operatorMinisterActivityInformationDuty
    (ministerRequestsInformationOnOperatorActivities : Prop) : Prop :=
  ministerRequestsInformationOnOperatorActivities

/-- T-11.2, s. 84. -/
def operatorInformationForDecisionMustBeMadeAvailable
    (societeOrCommissionRequiresForStatutoryDecision : Prop) : Prop :=
  societeOrCommissionRequiresForStatutoryDecision

/-- T-11.2, s. 85. -/
def dispatcherMustRegisterBeforeService (dispatcher servesOnlyRegisteredDrivers : Prop) : Prop :=
  dispatcher ∧ ¬ servesOnlyRegisteredDrivers

/-- T-11.2, s. 86. -/
def commissionMustRegisterDispatcher
    (receivedDeclaration compliesWithPrescribedFormAndContent : Prop) : Prop :=
  receivedDeclaration ∧ compliesWithPrescribedFormAndContent

/-- T-11.2, s. 87. -/
def dispatcherRegisterChangeDeclarationDuty
    (registeredDispatcher changeToInformationIncludedInRegister : Prop) : Prop :=
  registeredDispatcher ∧ changeToInformationIncludedInRegister

/-- T-11.2, s. 88. -/
def dispatcherPreServiceDriverDocumentationSatisfied
    (reproducedDriverPermit reproducedVehicleAuthorizationDoc : Prop) : Prop :=
  reproducedDriverPermit ∧ reproducedVehicleAuthorizationDoc

/-- T-11.2, s. 89. -/
def dispatcherGeolocationDataRelayDutySatisfied
    (receivedSection21Data forwardedPromptlyToSection72Recipients : Prop) : Prop :=
  receivedSection21Data → forwardedPromptlyToSection72Recipients

/-- T-11.2, s. 90. -/
def dispatcherOwnInitiativeRemovalProceduralGate
    (contravention writtenPriorNotice : Prop) (daysForObservations : Nat) : Prop :=
  contravention ∧ writtenPriorNotice ∧ 15 ≤ daysForObservations

/-- T-11.2, s. 91. -/
def extraPassengerFeeProhibited (extraFeeRequired prescribedByRegulation : Prop) : Prop :=
  extraFeeRequired ∧ ¬ prescribedByRegulation

/-- T-11.2, s. 92. -/
def commissionPassengerFareRatesApply (tripNotRequestedUsingSection93Means : Prop) : Prop :=
  tripNotRequestedUsingSection93Means

/-- T-11.2, s. 93. -/
def alternativeTechnologyFareGate
    (automatedTripRequest maximumFareInWriting agreedBeforeDriverNotification : Prop) : Prop :=
  automatedTripRequest ∧ maximumFareInWriting ∧ agreedBeforeDriverNotification

/-- T-11.2, s. 94. -/
def alternativePassengerFareFloorSatisfied (fare thirdPartyPaymentForTrip : Nat) : Prop :=
  thirdPartyPaymentForTrip ≤ fare

/-- T-11.2, s. 95. -/
def commissionPassengerFareRulemakingNoticeSatisfied
    (publicHearing heldPriorNewspaperNotice gazettePublication websitePublication : Prop) : Prop :=
  publicHearing ∧ heldPriorNewspaperNotice ∧ gazettePublication ∧ websitePublication

/-- T-11.2, s. 96. -/
def commissionPassengerFareMethodAuthorized
    (methodEnumerated methodPrescribedByRegulation : Prop) : Prop :=
  methodEnumerated ∨ methodPrescribedByRegulation

/-- T-11.2, s. 97. -/
def writtenPassengerTransportFareAgreementAvailable
    (writtenContract reproductionAtAuthorizedLocation meetsCommissionRegulations : Prop) : Prop :=
  writtenContract ∧ reproductionAtAuthorizedLocation ∧ meetsCommissionRegulations

/-- T-11.2, s. 98. -/
def inVehicleTechnologyFareRulesDisplayRequired
    (section93FareRules relevantProviderPublishedOnlineOrApp : Prop) : Prop :=
  section93FareRules ∧ ¬ relevantProviderPublishedOnlineOrApp

/-- T-11.2, s. 99. -/
def dispatcherAlternativeFareTechnologyDutySatisfied
    (publicDistributionTechnology deviatesFromCommissionRates technologyCompliesWithSection93 : Prop) : Prop :=
  (publicDistributionTechnology ∧ deviatesFromCommissionRates) → technologyCompliesWithSection93

/-- T-11.2, s. 100. -/
def publicPassengerTripTechnologyAvailable
    (allDriversQualified exemptChapterSixteen fareCompliesWithChapterSixteen : Prop) : Prop :=
  allDriversQualified ∨ (exemptChapterSixteen ∧ fareCompliesWithChapterSixteen)

/-- T-11.2, s. 101. -/
def societeMaintenanceFeeRegulationAuthority (feeMaintainsSocieteAuthorization : Prop) : Prop :=
  feeMaintainsSocieteAuthorization

/-- T-11.2, s. 102. -/
def governmentTransportSystemAnnualDutyRegulationAuthority
    (dutiesMaintainCommissionSystemAuthorization : Prop) : Prop :=
  dutiesMaintainCommissionSystemAuthorization

/-- T-11.2, s. 103. -/
def transportAuthorizationMaintenanceFeeRecipientSatisfied
    (issuedBySociete paidToSociete paidToCommission : Prop) : Prop :=
  (issuedBySociete ∧ paidToSociete) ∨ (¬ issuedBySociete ∧ paidToCommission)

/-- T-11.2, s. 104. -/
def passengerTransportInspectorAuthorized
    (peaceOfficer ministerAuthorized commissionAuthorized : Prop) : Prop :=
  peaceOfficer ∨ ministerAuthorized ∨ commissionAuthorized

/-- T-11.2, s. 105. -/
def passengerTransportInspectionDocumentDisclosureDuty
    (authorizedInspectorRequests relevantDocument personHasCustodyPossessionOrControl : Prop) : Prop :=
  authorizedInspectorRequests ∧ relevantDocument ∧ personHasCustodyPossessionOrControl

/-- T-11.2, s. 106. -/
def passengerTransportInspectorInformationDemandGate
    (appointedInspector requestByRegisteredMailOrPersonalService relevantInformationOrDocument reasonableResponseTime : Prop) : Prop :=
  appointedInspector ∧
    requestByRegisteredMailOrPersonalService ∧ relevantInformationOrDocument ∧ reasonableResponseTime

end QuebecLaw.RemuneratedPassengerTransport.Provisions055To108
