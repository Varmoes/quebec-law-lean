namespace QuebecLaw.HighwaySafety.HeavyVehicleDefects


/-- Section 519.7. Immediate notices to operator, owner and prescribed additional recipient on qualifying licence or class change. -/
def licenceChangeNotifications
    (qualifyingChange operatorInformed ownerInformed extraNoticeRequired extraNoticeCompliant withoutDelay : Prop) : Prop :=
  qualifyingChange → withoutDelay ∧ operatorInformed ∧ ownerInformed ∧ (extraNoticeRequired → extraNoticeCompliant)

/-- Section 519.8. Non-carry-on cargo safeguards; M.O. 2024-19 suspends only passenger safeguards for qualifying urban transit. -/
def busCargoDriverCompliance
    (regulatedCargo urbanTransitSuspension driverUnrestricted exitsClear passengersProtected : Prop) : Prop :=
  regulatedCargo → driverUnrestricted ∧ (¬ urbanTransitSuspension → exitsClear ∧ passengersProtected)

/-- Section 519.8.1. Independent statutory bars on driving. -/
def driverOperationProhibited
    (unsafeImpairment regulatedSafetyHazard outOfService hoursViolation loggingViolation : Prop) : Prop :=
  unsafeImpairment ∨ regulatedSafetyHazard ∨ outOfService ∨ hoursViolation ∨ loggingViolation

/-- Section 519.9. Breaches of hours, permit and work-cycle restrictions. -/
def driverHoursViolation
    (restOrDrivingStandardBreach permitOrAuthorizationBreach cycleOrServiceStandardBreach : Prop) : Prop :=
  restOrDrivingStandardBreach ∨ permitOrAuthorizationBreach ∨ cycleOrServiceStandardBreach

/-- Section 519.10. Daily record and device compliance including uniqueness, integrity and possession when driving. -/
def loggingCompliance
    (loggingRequired completeCompliantLog repeatRecord authorisedRepeat multipleDevicesForSamePeriod integrityBreach requiredDocumentsHeld : Prop) : Prop :=
  (loggingRequired → completeCompliantLog ∧ requiredDocumentsHeld) ∧ (repeatRecord → authorisedRepeat) ∧ ¬ multipleDevicesForSamePeriod ∧ ¬ integrityBreach

/-- Section 519.11. Contract surrender on request and return after examination. -/
def contractExaminationCompliance
    (officerRequests examined surrendered returned : Prop) : Prop :=
  (officerRequests → surrendered) ∧ (examined → returned)

/-- Section 519.12. Peace officer's conditional power to issue an out-of-service declaration. -/
def outOfServiceDeclarationAvailable
    (peaceOfficer prescribedStandards prescribedDurationAndConditions : Prop) : Prop :=
  peaceOfficer ∧ prescribedStandards ∧ prescribedDurationAndConditions

/-- Section 519.15. Owner maintenance, regulatory inspections and coach reporting, with preventive-program inspection exception. -/
def heavyVehicleOwnerMaintenance
    (goodMechanicalOrder maintenanceAndInspectionsCompliant motorCoach preventiveProgram coachInspectionCompleted compliantReportOnboard : Prop) : Prop :=
  goodMechanicalOrder ∧ maintenanceAndInspectionsCompliant ∧ (motorCoach → compliantReportOnboard ∧ (¬ preventiveProgram → coachInspectionCompleted))

/-- Section 519.15.1. Operator ensures a compliant driver or designated-person circle check. -/
def operatorCircleCheckCompliance
    (responsibleForVehicle driverOrDesigneeChecked checkCompliesWithStandards : Prop) : Prop :=
  responsibleForVehicle → driverOrDesigneeChecked ∧ checkCompliesWithStandards

/-- Section 519.15.2. Operator cannot allow operation after missing applicable inspection deadlines. -/
def operatorCheckBar
    (timelyCircleCheck motorCoach timelyCoachInspection : Prop) : Prop :=
  ¬ timelyCircleCheck ∨ (motorCoach ∧ ¬ timelyCoachInspection)

/-- Section 519.15.3. Published-order limiter compliance and prohibited-equipment gate. -/
def operatorLimiterBar
    (withinPublishedOrder activatedAt105 workingAndReadable restrictedTechnology : Prop) : Prop :=
  withinPublishedOrder ∧ (¬ activatedAt105 ∨ ¬ workingAndReadable ∨ restrictedTechnology)

/-- Section 519.16. Operator must ensure onboard lists and reports, report completion, forwarding of a copy and immediate notice to separate owner of known defects. -/
def operatorVehicleRecordsCompliance
    (defectListsPlacedAndRetained reportsKeptOnboard reportsProperlyCompleted separateOwner defectKnown immediateNotice copySent : Prop) : Prop :=
  defectListsPlacedAndRetained ∧ reportsKeptOnboard ∧ reportsProperlyCompleted ∧ (separateOwner → copySent ∧ (defectKnown → immediateNotice))

/-- Section 519.17. Prohibition against allowing operation with a major defect or an overdue minor defect. -/
def defectOperationBar
    (majorDefect minorDefect : Prop) (elapsedHours : Nat) : Prop :=
  majorDefect ∨ (minorDefect ∧ 48 < elapsedHours)

/-- Section 519.18. Owner is responsible for obtaining the operator's circle-check report copy. -/
def ownerCircleCheckCopyCompliance
    (vehicleOperatedByOperator copyObtained : Prop) : Prop :=
  vehicleOperatedByOperator → copyObtained

/-- Section 519.19. Operator bar tied to §519.8 cargo compliance; M.O. 2024-19 suspends the entire section for qualifying urban transit. -/
def operatorBusCargoBar
    (urbanTransitSuspension driverCargoCompliant : Prop) : Prop :=
  ¬ urbanTransitSuspension ∧ ¬ driverCargoCompliant

/-- Section 519.20. Recordkeeping duty for those supplying driver services. -/
def driverSupplierRecordCompliance
    (ownerOperatorOrOtherSuppliesDriver prescribedRecordsMaintained : Prop) : Prop :=
  ownerOperatorOrOtherSuppliesDriver → prescribedRecordsMaintained

/-- Section 519.21. Owner response to qualifying manufacturer defect notice. -/
def manufacturerDefectResponseCompliance
    (ownerAdvisedOfQualifyingNotice withoutDelay actionPerDirections repairsOrModificationsToEliminateDefect : Prop) : Prop :=
  ownerAdvisedOfQualifyingNotice → withoutDelay ∧ (actionPerDirections ∨ repairsOrModificationsToEliminateDefect)

/-- Section 519.21.1. Third-party request, requirement or permission prohibition in prescribed circumstances. -/
def thirdPartyDrivingDirectionProhibited
    (requestsRequiresOrAllows regulatedUnsafeImpairment regulatedSafetyHazard regulatedOutOfService regulatedHoursOrLoggingViolation : Prop) : Prop :=
  requestsRequiresOrAllows ∧ (regulatedUnsafeImpairment ∨ regulatedSafetyHazard ∨ regulatedOutOfService ∨ regulatedHoursOrLoggingViolation)

/-- Section 519.21.2. Monitor the listed statutory sections and take immediate documented corrective action for detected breaches. -/
def operatorMonitoringCompliance
    (monitorsEveryDriver identifiesNoncompliance immediateRemedialAction documentsAction : Prop) : Prop :=
  monitorsEveryDriver ∧ (identifiesNoncompliance → immediateRemedialAction ∧ documentsAction)

/-- Section 519.21.3. Operator equipment, documentation, maintenance, identification and malfunction duties. -/
def operatorLoggingCompliance
    (installationAndDriverDutyApplicable compliantEquipment documentsOnboard requiresProperLogs manufacturerMaintenance userAndDeviceRegistersMaintained malfunction timelyRepairOrReplacement : Prop) : Prop :=
  (installationAndDriverDutyApplicable → compliantEquipment ∧ documentsOnboard ∧ requiresProperLogs) ∧ manufacturerMaintenance ∧ userAndDeviceRegistersMaintained ∧ (malfunction → timelyRepairOrReplacement)

/-- Section 519.21.4. Operator and other persons prohibited from performing or procuring listed integrity interference. -/
def loggingIntegrityConductProhibited
    (performsRequestsOrAllows recordIntegrityBreach deviceInterferencePreventsAccurateLogging : Prop) : Prop :=
  performsRequestsOrAllows ∧ (recordIntegrityBreach ∨ deviceInterferencePreventsAccurateLogging)

end QuebecLaw.HighwaySafety.HeavyVehicleDefects
