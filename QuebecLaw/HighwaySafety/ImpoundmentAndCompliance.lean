namespace QuebecLaw.HighwaySafety.ImpoundmentAndCompliance

/-- Section 531. Minor defect, 48-hour repair notice and restoration. -/
def minorDefectRestorationComplies (minorDefectCertificate putBackIntoOperation repairPeriodExpired conformityProvedToAuthorizedDecisionMaker : Prop) : Prop :=
  minorDefectCertificate ∧ putBackIntoOperation ∧ repairPeriodExpired → conformityProvedToAuthorizedDecisionMaker

/-- Section 532. Owner’s duty to prove repair and conformity. -/
def minorDefectProofComplies (noticeIssued repairsAndConformityProvedToAuthorizedDecisionMaker provedWithinNoticePeriod : Prop) : Prop :=
  noticeIssued → repairsAndConformityProvedToAuthorizedDecisionMaker ∧ provedWithinNoticePeriod

/-- Section 533. Immediate notice of major defect. -/
def majorDefectReportingComplies (authorizedInspectorDiscoveredMajorDefect promptlyNotifiedSociete : Prop) : Prop :=
  authorizedInspectorDiscoveredMajorDefect → promptlyNotifiedSociete

/-- Section 534. Restoration to operation after major defect. -/
def majorDefectRestorationComplies (majorDefectCertificate putBackIntoOperation conformityProvedToAuthorizedDecisionMaker : Prop) : Prop :=
  majorDefectCertificate ∧ putBackIntoOperation → conformityProvedToAuthorizedDecisionMaker

/-- Section 535. Demand certificate or remove registration plate. -/
def registrationPowerAvailable (actorIsSociete actorIsPeaceOfficer majorDefectCertificate missedInspectionUnder524 : Prop) : Prop :=
  ((actorIsSociete ∨ actorIsPeaceOfficer) ∧ majorDefectCertificate) ∨ (actorIsSociete ∧ missedInspectionUnder524)

/-- Section 536. Impoundment after unlawful restoration. -/
def mechanicalImpoundmentApplies (actorIsSocieteOrPeaceOfficer restoredContraryTo531Or534 conformityProvedToAuthorizedDecisionMaker : Prop) : Prop :=
  actorIsSocieteOrPeaceOfficer ∧ restoredContraryTo531Or534 ∧ ¬ conformityProvedToAuthorizedDecisionMaker

/-- Section 537. Inspection stickers and notification. -/
def inspectionStickerDutiesComply (authorizedDecisionMakerSatisfied stickerAffixed inspectorAffixedSticker promptlyNotifiedSociete : Prop) : Prop :=
  (authorizedDecisionMakerSatisfied → stickerAffixed) ∧ (inspectorAffixedSticker → promptlyNotifiedSociete)

/-- Section 538. Authorization for certificate or sticker. -/
def mechanicalCertificateOrStickerAuthorized (authorizedBySocieteUnder520 : Prop) : Prop :=
  authorizedBySocieteUnder520

/-- Section 538.0.1. Two-year discretionary revocation. -/
def competencyCertificateRevocationAvailable (mechanicIssuedMechanicalCertificate notAuthorizedUnder520 : Prop) : Prop :=
  mechanicIssuedMechanicalCertificate ∧ notAuthorizedUnder520

/-- Section 538.1. Prohibition on confusing inspection stickers. -/
def imitationStickerProhibited (affixedToRoadVehicle mayBeConfusedWithInspectionSticker : Prop) : Prop :=
  affixedToRoadVehicle ∧ mayBeConfusedWithInspectionSticker

/-- Section 539. False or inaccurate mechanical certification. -/
def mechanicalCertificateIssuanceProhibited (issuedCertificate containsFalseOrInaccurateConditionInformation : Prop) : Prop :=
  issuedCertificate ∧ containsFalseOrInaccurateConditionInformation

/-- Section 539.1. Notice and timely inspection duty. -/
def photometricInspectionDutyComplies (validInspectionNotice submittedWithinPrescribedTime : Prop) : Prop :=
  validInspectionNotice → submittedWithinPrescribedTime

/-- Section 539.2. Certification and notice of results. -/
def photometricResultsComply (photometricInspectionCompleted certificateIssued ownerOrDriverNotified : Prop) : Prop :=
  photometricInspectionCompleted → certificateIssued ∧ ownerOrDriverNotified

/-- Section 539.3. Certificate copy to Société. -/
def photometricCertificateCopyComplies (authorizedInspectorIssuedCertificate copySentWithoutDelayToSociete : Prop) : Prop :=
  authorizedInspectorIssuedCertificate → copySentWithoutDelayToSociete

/-- Section 539.4. Measured-window certificate contents. -/
def photometricCertificateContentsComply (statesWhetherDriverCompartmentSideWindowsBelowStandard : Prop) : Prop :=
  statesWhetherDriverCompartmentSideWindowsBelowStandard

/-- Section 539.5. 48-hour correction notice and restoration. -/
def photometricRestorationComplies (certificateBelowStandard putBackIntoOperation correctionPeriodExpired newAuthorizedInspectionCertifiesConformity : Prop) : Prop :=
  certificateBelowStandard ∧ putBackIntoOperation ∧ correctionPeriodExpired → newAuthorizedInspectionCertifiesConformity

/-- Section 539.6. Photometric noncompliance impoundment. -/
def photometricImpoundmentApplies (actorIsSocieteOrPeaceOfficer restoredContraryTo539point5 authorizedInspectionCertifiesConformity : Prop) : Prop :=
  actorIsSocieteOrPeaceOfficer ∧ restoredContraryTo539point5 ∧ ¬ authorizedInspectionCertifiesConformity

/-- Section 539.7. Authorization to issue photometric certificate. -/
def photometricCertificateIssuanceAuthorized (societeAuthorizationUnder520point2 : Prop) : Prop :=
  societeAuthorizationUnder520point2

/-- Section 539.8. False or inaccurate photometric certification. -/
def photometricCertificateIssuanceProhibited (issuedCertificate containsFalseOrInaccurateWindowInformation : Prop) : Prop :=
  issuedCertificate ∧ containsFalseOrInaccurateWindowInformation

/-- Section 540. Authority to require taximeter inspection. -/
def taximeterInspectionMayBeRequired (peaceOfficer reasonableGroundsTaximeterDoesNotMatchTariff : Prop) : Prop :=
  peaceOfficer ∧ reasonableGroundsTaximeterDoesNotMatchTariff

/-- Section 541. Owner or driver response to inspection request. -/
def taximeterInspectionRequestComplies (requestUnder540 complianceByOwnerOrDriver vehicleDrivenToDesignatedRoute : Prop) : Prop :=
  requestUnder540 → complianceByOwnerOrDriver ∧ vehicleDrivenToDesignatedRoute

/-- Section 542. Taximeter deficiency notice and corrective duties. -/
def taximeterNoticeDutiesComply (inspectionFindsReadingNotMatchingScale noticeIssued noticeReceived operationCeased adjustedRepairedOrReplaced : Prop) : Prop :=
  (inspectionFindsReadingNotMatchingScale → noticeIssued) ∧ (noticeReceived → operationCeased ∧ adjustedRepairedOrReplaced)

/-- Section 543. Restoration only upon taximeter proof. -/
def taximeterRestorationComplies (subjectToSection542 putBackIntoOperation conformityProvedToPeaceOfficer : Prop) : Prop :=
  subjectToSection542 ∧ putBackIntoOperation → conformityProvedToPeaceOfficer

/-- Section 543.1. Guarded manufacturer defect correction duty. -/
def manufacturerDefectDutyTriggered (verifiedCommencement ownerNotifiedOrAware ofQualifyingManufacturerNotice : Prop) : Prop :=
  verifiedCommencement ∧ ownerNotifiedOrAware ∧ ofQualifyingManufacturerNotice

/-- Section 543.1.1. Fuel supply system inspection sticker. -/
def gasPoweredVehicleOperationComplies (ownerOperatesOrAllowsOperation naturalGasOrPropaneVehicle hasRequiredFuelSupplyInspectionSticker : Prop) : Prop :=
  ownerOperatesOrAllowsOperation ∧ naturalGasOrPropaneVehicle → hasRequiredFuelSupplyInspectionSticker

/-- Section 543.2. Substitute certification application. -/
def maintenanceProgramApplicationAllowed (owner vehicleSubjectToPeriodicInspection programMeetsRegulatoryMinimum : Prop) : Prop :=
  owner ∧ vehicleSubjectToPeriodicInspection ∧ programMeetsRegulatoryMinimum

/-- Section 543.3. Documentation and fees for certification. -/
def maintenanceCertificationApplicationComplies (requiredInformationAndDocumentsProvided prescribedFeesPaidToSociete : Prop) : Prop :=
  requiredInformationAndDocumentsProvided ∧ prescribedFeesPaidToSociete


/-- Section 531. A minor-defect certificate triggers a repair notice for the owner or driver. -/
def minorDefectNoticeComplies
    (minorDefectCertificate issuedToOwnerOrDriver : Prop) (repairPeriodHours : Nat) : Prop :=
  minorDefectCertificate → issuedToOwnerOrDriver ∧ repairPeriodHours = 48

/-- Section 539.5. A noncompliant photometric certificate triggers a correction notice. -/
def photometricNoticeComplies
    (certificateBelowStandard issuedToOwnerOrDriver : Prop) (correctionPeriodHours : Nat) : Prop :=
  certificateBelowStandard → issuedToOwnerOrDriver ∧ correctionPeriodHours = 48

/-- Section 543. A peace officer may impound after unlawful return to operation, until proof. -/
def taximeterImpoundmentAvailable
    (peaceOfficer restoredContraryToSection543 conformityProvedToPeaceOfficer : Prop) : Prop :=
  peaceOfficer ∧ restoredContraryToSection543 ∧ ¬ conformityProvedToPeaceOfficer

end QuebecLaw.HighwaySafety.ImpoundmentAndCompliance
