namespace QuebecLaw.PetroleumLandRegulation.Provisions001To056

/-- The caller verifies the applicable provision version and legal application to the event. -/
def archivedEditionApplies (verifiedApplicableVersion : Prop) : Prop := verifiedApplicableVersion

/-- Section 1. On-land petroleum exploration, production and storage scope. -/
def regulationScopeApplies (applicableEdition petroleumExplorationProductionOrStorage
    carriedOutOnLand : Prop) : Prop :=
  applicableEdition ∧ (petroleumExplorationProductionOrStorage ∧ carriedOutOnLand)

/-- Section 2. Activity-site definition differs between wellbores and surveys. -/
def activitySiteClassified (applicableEdition wellboreZoneAndAssociatedLand surveyPerimeterZone :
    Prop) : Prop :=
  applicableEdition ∧ (wellboreZoneAndAssociatedLand ∨ surveyPerimeterZone)

/-- Section 3. Statutory default subject to qualifying contrary evidence. -/
def defaultAquiferDepthApplies (applicableEdition authorizedEvidenceShowsDifferentDeepestBase :
    Prop) : Prop :=
  applicableEdition ∧ (¬ authorizedEvidenceShowsDifferentDeepestBase)

/-- Section 4. Electronic document and data format requirements. -/
def submissionElectronicFormatsComply (applicableEdition requiredDocumentPDF
    applicableWellLogDataInAuthorizedFormat applicableGISDataInShapefile : Prop) : Prop :=
  applicableEdition ∧ (requiredDocumentPDF ∧ applicableWellLogDataInAuthorizedFormat ∧
    applicableGISDataInShapefile)

/-- Section 5. Required documents use SI units. -/
def documentUnitsComply (applicableEdition usesInternationalSystemOfUnits : Prop) : Prop :=
  applicableEdition ∧ (usesInternationalSystemOfUnits)

/-- Section 6. Sufficiency, qualification and training of work teams. -/
def licenceHolderStaffingComplies (applicableEdition sufficientQualifiedPersonnel
    personnelTrainedForSafeAndEnvironmentallyProtectiveWork : Prop) : Prop :=
  applicableEdition ∧ (sufficientQualifiedPersonnel ∧
    personnelTrainedForSafeAndEnvironmentallyProtectiveWork)

/-- Section 7. Equipment condition, safe use, alteration and list requirements. -/
def siteEquipmentDutyComplies (applicableEdition goodCondition
    usedAsSpecifiedAndManufacturerCompliant noDangerousAlterations listCurrentAndAvailableAsRequired
    : Prop) : Prop :=
  applicableEdition ∧ (goodCondition ∧ usedAsSpecifiedAndManufacturerCompliant ∧
    noDangerousAlterations ∧ listCurrentAndAvailableAsRequired)

/-- Section 8. Cleaning before mobilization. -/
def preMobilizationCleanlinessComplies (applicableEdition
    coveredEquipmentVehiclesAndMachineryCleanedBeforeMobilization : Prop) : Prop :=
  applicableEdition ∧ (coveredEquipmentVehiclesAndMachineryCleanedBeforeMobilization)

/-- Section 9. Duties to maintain pressure control, detection and continuous well control. -/
def controlAndDetectionDutyComplies (applicableEdition adequatePressureControl
    adequateFlowOrEmanationDetection adequateContinuousWellControl : Prop) : Prop :=
  applicableEdition ∧ (adequatePressureControl ∧ adequateFlowOrEmanationDetection ∧
    adequateContinuousWellControl)

/-- Section 10. Loss of control triggers mandatory site response. -/
def lossOfControlResponseRequired (applicableEdition coveredWellboreLossOfControl : Prop) : Prop :=
  applicableEdition ∧ (coveredWellboreLossOfControl)

/-- Section 11. Safety information at shift handover, evacuation awareness and emergency plan familiarity. -/
def communicationSystemComplies (applicableEdition shiftHandoverCarriesSafetyInformation
    sitePersonsKnowInstructionsAndEvacuation responsiblePersonsKnowSystem : Prop) : Prop :=
  applicableEdition ∧ (shiftHandoverCarriesSafetyInformation ∧
    sitePersonsKnowInstructionsAndEvacuation ∧ responsiblePersonsKnowSystem)

/-- Section 12. Emergency supplies accessibility and sufficiency. -/
def emergencySuppliesDutyComplies (applicableEdition suppliesAccessible
    stockAdequateForReasonablyForeseeableEmergencies : Prop) : Prop :=
  applicableEdition ∧ (suppliesAccessible ∧ stockAdequateForReasonablyForeseeableEmergencies)

/-- Section 13. Safety and environmental management and minimization of residual materials. -/
def residualMaterialsDutyComplies (applicableEdition safeAndEnvironmentallyProtectiveManagement
    minimizedResidualProduction : Prop) : Prop :=
  applicableEdition ∧ (safeAndEnvironmentallyProtectiveManagement ∧ minimizedResidualProduction)

/-- Section 14. Duty to eliminate or minimize atmospheric gas release. -/
def gasReleaseMinimizationRequired (applicableEdition licensedActivity : Prop) : Prop :=
  applicableEdition ∧ (licensedActivity)

/-- Section 15. Compliance findings and onsite analysis certificate for covered water use. -/
def waterUseCertificateComplies (applicableEdition specifiedWaterUse corrosionPreventionVerified
    analysisCertificateKeptOnSite : Prop) : Prop :=
  applicableEdition ∧ (specifiedWaterUse → corrosionPreventionVerified ∧
    analysisCertificateKeptOnSite)

/-- Section 16. Smoking prohibition except in holder-designated locations. -/
def smokingProhibited (applicableEdition onActivitySite siteDesignatedForSmoking : Prop) : Prop :=
  applicableEdition ∧ (onActivitySite ∧ ¬ siteDesignatedForSmoking)

/-- Section 17. Site access requires holder or legal authorization. -/
def siteAccessProhibited (applicableEdition activitySiteOrTemporarilyClosedWellSite holderAuthorized
    authorizedByLaw : Prop) : Prop :=
  applicableEdition ∧ (activitySiteOrTemporarilyClosedWellSite ∧ ¬ holderAuthorized ∧ ¬
    authorizedByLaw)

/-- Section 18. Site and road condition, layout safety and emergency access. -/
def siteMaintenanceDutyComplies (applicableEdition siteAndRoadsInGoodCondition
    equipmentAndInstallationLayoutSafe emergencyTeamsCanAccessContinuously : Prop) : Prop :=
  applicableEdition ∧ (siteAndRoadsInGoodCondition ∧ equipmentAndInstallationLayoutSafe ∧
    emergencyTeamsCanAccessContinuously)

/-- Section 19. Site and wellbore protection during temporary interruption. -/
def temporaryInterruptionProtectionRequired (applicableEdition activitiesTemporarilyInterrupted :
    Prop) : Prop :=
  applicableEdition ∧ (activitiesTemporarilyInterrupted)

/-- Section 20. Statutory risk triggers corrective activities under Chapter X. -/
def correctiveWorkRequired (applicableEdition wellPosesStatutorySafetyOrEnvironmentalRisk : Prop) :
    Prop :=
  applicableEdition ∧ (wellPosesStatutorySafetyOrEnvironmentalRisk)

/-- Section 21. Applicable CSA compliance for ordinary and storage wellheads. -/
def wellheadStandardDutyComplies (applicableEdition wellheadUsed compliantWithApplicableStandard :
    Prop) : Prop :=
  applicableEdition ∧ (wellheadUsed → compliantWithApplicableStandard)

/-- Section 22. Urbanization perimeter and buffer prohibition for specified licence/activity classes. -/
def urbanAreaActivityProhibited (applicableEdition coveredLicenceAndActivity
    withinPerimeterOrProhibitedMargin : Prop) : Prop :=
  applicableEdition ∧ (coveredLicenceAndActivity ∧ withinPerimeterOrProhibitedMargin)

/-- Section 23. Waterbody buffer and Minister’s reduction route. -/
def waterBodyProximityRestrictionApplies (applicableEdition activityListedInSection22
    withinStatutoryDistance noMinisterialReductionApplicable : Prop) : Prop :=
  applicableEdition ∧ (activityListedInSection22 ∧ withinStatutoryDistance ∧
    noMinisterialReductionApplicable)

/-- Section 24. Immediate ministerial notice for a covered incident. -/
def incidentNoticeRequired (applicableEdition coveredIncidentOccurred : Prop) : Prop :=
  applicableEdition ∧ (coveredIncidentOccurred)

/-- Section 25. Minister-requested report, facts, consequences, causes and mitigation. -/
def incidentReportComplies (applicableEdition noticeReceived ministerRequiresReport
    factsAndConsequences possibleCauses mitigationAndPreventionMeasures : Prop) : Prop :=
  applicableEdition ∧ ((noticeReceived ∧ ministerRequiresReport) → factsAndConsequences ∧
    possibleCauses ∧ mitigationAndPreventionMeasures)

/-- Section 26. Single indicated reference point for documentation. -/
def depthMeasurementDocumentationComplies (applicableEdition oneReferencePoint
    referencePointAlwaysIdentified : Prop) : Prop :=
  applicableEdition ∧ (oneReferencePoint ∧ referencePointAlwaysIdentified)

/-- Section 27. Required demonstration of generally recognized practices. -/
def workApplicationDemonstrationComplies (applicableEdition applicationForAuthorizationOrApproval
    demonstratesRecognizedSafetyEnvironmentalAndRecoveryPractices : Prop) : Prop :=
  applicableEdition ∧ (applicationForAuthorizationOrApproval →
    demonstratesRecognizedSafetyEnvironmentalAndRecoveryPractices)

/-- Section 28. Onsite copies throughout work period. -/
def authorizationCopiesMustRemainOnSite (applicableEdition workPeriodUnderAuthorizationOrApproval :
    Prop) : Prop :=
  applicableEdition ∧ (workPeriodUnderAuthorizationOrApproval)

/-- Section 29. Safety/community program with statutory exceptions and discretionary exemption. -/
def communityProgramRequired (applicableEdition authorizationOrApprovalApplication
    excludedApplicationType ministerGrantedExemption : Prop) : Prop :=
  applicableEdition ∧ (authorizationOrApprovalApplication ∧ ¬ excludedApplicationType ∧ ¬
    ministerGrantedExemption)

/-- Section 30. Duty to measure rate and volume for covered fluids. -/
def fluidMeasurementComplianceRequired (applicableEdition listedFluidAndActivity : Prop) : Prop :=
  applicableEdition ∧ (listedFluidAndActivity)

/-- Section 31. Three cumulative measurement compliance findings. -/
def measurementProceduresComply (applicableEdition flowSystemConforms calculationProcedureConforms
    allocationProcedureConforms : Prop) : Prop :=
  applicableEdition ∧ (flowSystemConforms ∧ calculationProcedureConforms ∧
    allocationProcedureConforms)

/-- Section 32. Advance notice and later certificate copy. -/
def meterCalibrationReportingComplies (applicableEdition appropriateAdvanceNotice
    certificateCopySentWithinRequiredPeriod : Prop) : Prop :=
  applicableEdition ∧ (appropriateAdvanceNotice ∧ certificateCopySentWithinRequiredPeriod)

/-- Section 33. Notice contents and thirty-day advance timing. -/
def mixedFluidMeasurementNoticeComplies (applicableEdition writtenOrOtherwiseValidNoticeToMinister
    describesMeasurementAndAllocation timingComplies : Prop) : Prop :=
  applicableEdition ∧ (writtenOrOtherwiseValidNoticeToMinister ∧ describesMeasurementAndAllocation ∧
    timingComplies)

/-- Section 34. Allocation duty for multiple pools or formations unless exempted. -/
def poolAllocationDutyApplies (applicableEdition wellCrossesMultiplePoolsOrFormations
    ministerGrantedImpossibilityExemption : Prop) : Prop :=
  applicableEdition ∧ (wellCrossesMultiplePoolsOrFormations ∧ ¬
    ministerGrantedImpossibilityExemption)

/-- Section 35. Written application for geophysical authorization. -/
def geophysicalApplicationInProperForm (applicableEdition licenceHolder writtenApplicationToMinister
    : Prop) : Prop :=
  applicableEdition ∧ (licenceHolder ∧ writtenApplicationToMinister)

/-- Section 36. Applicant, licence, work schedule and estimate. -/
def geophysicalApplicationContentsComply (applicableEdition holderDetailsAndLicenceNumber
    workScheduleAndCostEstimate : Prop) : Prop :=
  applicableEdition ∧ (holderDetailsAndLicenceNumber ∧ workScheduleAndCostEstimate)

/-- Section 37. Demonstration of two distance rules and required attachments. -/
def geophysicalApplicationAttachmentsComply (applicableEdition
    section44DistanceComplianceDemonstrated section22DistanceComplianceDemonstrated
    requiredMapAndOtherAttachments : Prop) : Prop :=
  applicableEdition ∧ (section44DistanceComplianceDemonstrated ∧
    section22DistanceComplianceDemonstrated ∧ requiredMapAndOtherAttachments)

/-- Section 38. Required professionals, contractors and other program contents. -/
def technicalSurveyProgramComplies (applicableEdition responsibleProfessionalIdentified
    preparersAndReviewersIdentified contractorsIdentified remainingRequiredInformation : Prop) :
    Prop :=
  applicableEdition ∧ (responsibleProfessionalIdentified ∧ preparersAndReviewersIdentified ∧
    contractorsIdentified ∧ remainingRequiredInformation)

/-- Section 39. Deemed start and twelve-month deadline subject to extension. -/
def geophysicalStartTimely (applicableEdition startedOnFirstScheduledStep
    withinTwelveMonthsOrMinisterExtension : Prop) : Prop :=
  applicableEdition ∧ (startedOnFirstScheduledStep ∧ withinTwelveMonthsOrMinisterExtension)

/-- Section 40. Seven-day notice and conditional delay communications. -/
def geophysicalStartNoticeComplies (applicableEdition ministerNotifiedOfProjectedStart
    timelyAdvanceNotice delayNoticeCompliesIfRequired : Prop) : Prop :=
  applicableEdition ∧ (ministerNotifiedOfProjectedStart ∧ timelyAdvanceNotice ∧
    delayNoticeCompliesIfRequired)

/-- Section 41. Advance completion notice and prompt resumption notice. -/
def geophysicalCompletionNoticeComplies (applicableEdition ministerNotifiedOfCompletion
    atLeast24HoursBefore resumptionNoticeCompliesIfRequired : Prop) : Prop :=
  applicableEdition ∧ (ministerNotifiedOfCompletion ∧ atLeast24HoursBefore ∧
    resumptionNoticeCompliesIfRequired)

/-- Section 42. Modification agreement and notice-only exceptions. -/
def surveyProgramChangeComplies (applicableEdition changeMade exceptionToAgreement
    appliesImmediateNoticeIfException supplementalAgreementComplies : Prop) : Prop :=
  applicableEdition ∧ ((changeMade ∧ exceptionToAgreement → appliesImmediateNoticeIfException) ∧
    (changeMade ∧ ¬ exceptionToAgreement → supplementalAgreementComplies))

/-- Section 43. Required signs and identifying contents on covered equipment. -/
def surveySignageComplies (applicableEdition coveredMotorizedEquipmentSignInstalled holderAndLicence
    authorizationNumber surveyType : Prop) : Prop :=
  applicableEdition ∧ (coveredMotorizedEquipmentSignInstalled ∧ holderAndLicence ∧
    authorizationNumber ∧ surveyType)

/-- Section 44. Siting restrictions apply to a classified source. -/
def surveySitingComplianceRequired (applicableEdition authorizedSurveyUsesRegulatedEnergySource :
    Prop) : Prop :=
  applicableEdition ∧ (authorizedSurveyUsesRegulatedEnergySource)

/-- Section 45. Groundwater protection duty for a covered survey. -/
def groundwaterProtectionDutyApplies (applicableEdition authorizedSurveyRequiresDrilling : Prop) :
    Prop :=
  applicableEdition ∧ (authorizedSurveyRequiresDrilling)

/-- Section 46. Register duty for recognized survey class. -/
def surveySourceRegisterRequired (applicableEdition authorizedSurveyUsesRegulatedEnergySource :
    Prop) : Prop :=
  applicableEdition ∧ (authorizedSurveyUsesRegulatedEnergySource)

/-- Section 47. Monitoring duty for covered activity. -/
def controlledSiteMonitoringDutyApplies (applicableEdition verifiedCoveredMonitoringTrigger : Prop)
    : Prop :=
  applicableEdition ∧ (verifiedCoveredMonitoringTrigger)

/-- Section 48. Mandatory safety procedure for regulated activity. -/
def regulatedSurveySafetyProcedureRequired (applicableEdition coveredSurveyOperation : Prop) : Prop
    :=
  applicableEdition ∧ (coveredSurveyOperation)

/-- Section 49. Mandatory response to covered incident. -/
def surveyIncidentResponseObligationApplies (applicableEdition verifiedCoveredMisfire : Prop) : Prop
    :=
  applicableEdition ∧ (verifiedCoveredMisfire)

/-- Section 50. Mandatory interruption and site-safety response for covered event. -/
def surveyFlowOrGasEventResponseRequired (applicableEdition verifiedSection50Event : Prop) : Prop :=
  applicableEdition ∧ (verifiedSection50Event)

/-- Section 51. Immediate protective duties following qualifying event. -/
def surveyAfterOperationProtectionRequired (applicableEdition verifiedCoveredEvent : Prop) : Prop :=
  applicableEdition ∧ (verifiedCoveredEvent)

/-- Section 52. Collection and restoration as soon as circumstances permit. -/
def siteRestorationComplies (applicableEdition removedResidualMaterialsFacilitiesAndEquipment
    restoredAsSoonAsWorkEndsOrWeatherAllows : Prop) : Prop :=
  applicableEdition ∧ (removedResidualMaterialsFacilitiesAndEquipment ∧
    restoredAsSoonAsWorkEndsOrWeatherAllows)

/-- Section 53. Daily onsite report and covered contents. -/
def dailySurveyReportComplies (applicableEdition preparedDaily keptAtActivitySite
    includesApplicableRequiredElements : Prop) : Prop :=
  applicableEdition ∧ (preparedDaily ∧ keptAtActivitySite ∧ includesApplicableRequiredElements)

/-- Section 54. Tuesday submission or first following working day for holiday. -/
def weeklySurveyReportsComply (applicableEdition priorWeekReportsSentToMinister : Prop) (tuesdayHoliday : Bool)
    (sentTuesday sentFirstFollowingWorkingDay : Prop) : Prop :=
  applicableEdition ∧ (priorWeekReportsSentToMinister ∧ (if tuesdayHoliday then
    sentFirstFollowingWorkingDay else sentTuesday))

/-- Section 55. Signed statutory end report, timely and with required contents. -/
def surveyEndReportComplies (applicableEdition sentToMinister withinSection100Period
    signedByEligibleProfessional containsRequiredInformation : Prop) : Prop :=
  applicableEdition ∧ (sentToMinister ∧ withinSection100Period ∧ signedByEligibleProfessional ∧
    containsRequiredInformation)

/-- Section 56. Twenty-four-hour report for specified incidents. -/
def specifiedSurveyIncidentNotified (applicableEdition coveredMisfireOrSection50Event
    noticeToMinisterWithin24Hours statesCorrectiveMeasuresAndApplicableSchedule : Prop) : Prop :=
  applicableEdition ∧ (coveredMisfireOrSection50Event → noticeToMinisterWithin24Hours ∧
    statesCorrectiveMeasuresAndApplicableSchedule)


/-- Section 32. Both periods refer to the date of calibration. -/
def meterCalibrationDeadlinesMet (daysBeforeNotice daysAfterCertificate : Nat) : Prop :=
  15 ≤ daysBeforeNotice ∧ daysAfterCertificate ≤ 30

/-- Section 40. Only the original projected-start notice uses this minimum. -/
def originalSurveyStartNoticeTimely (daysBeforeStart : Nat) : Prop :=
  7 ≤ daysBeforeStart

/-- Sections 41 and 56. Completion notice is prospective, incident notice is retrospective. -/
def surveyCompletionNoticeTimely (hoursBeforeCompletion : Nat) : Prop :=
  24 ≤ hoursBeforeCompletion

def specifiedSurveyIncidentNoticeTimely (hoursAfterIncident : Nat) : Prop :=
  hoursAfterIncident ≤ 24

end QuebecLaw.PetroleumLandRegulation.Provisions001To056
