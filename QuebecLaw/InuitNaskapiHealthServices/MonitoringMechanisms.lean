namespace QuebecLaw.InuitNaskapiHealthServices.MonitoringMechanisms

/-- Independently establish whether this archived regulation governs the facility and event. -/
structure Applicability where
  applicableVersionVerified : Prop
  facilityAndEventInScope : Prop

def Applicability.verified (law : Applicability) : Prop :=
  law.applicableVersionVerified ∧ law.facilityAndEventInScope

/-- Section 1. Covered installation and use, including concealed mechanisms. -/
def regulatedInstallationOrUse (law : Applicability)
    (institutionMaintainedLongTermCareFacility shelteredUserOrQualifiedRepresentative : Prop) : Prop :=
  law.verified ∧ institutionMaintainedLongTermCareFacility ∧ shelteredUserOrQualifiedRepresentative

/-- Section 2. Monitoring technology captures either images or sound. -/
def monitoringMechanism (law : Applicability)
    (capturesImages capturesSound usedToMonitor : Prop) : Prop :=
  law.verified ∧ (capturesImages ∨ capturesSound) ∧ usedToMonitor

/-- Section 3. Representatives need the user's consent unless it cannot be obtained. -/
def authorizedInstaller (law : Applicability)
    (userInstalls representativeInstalls userConsents consentImpossible : Prop) : Prop :=
  law.verified ∧ (userInstalls ∨ (representativeInstalls ∧ (userConsents ∨ consentImpossible)))

/-- Section 4. Statutory purposes for installing a monitoring mechanism. -/
def permittedInstallationPurpose (law : Applicability)
    (protectsUser protectsUserProperty verifiesCareAndServiceQuality : Prop) : Prop :=
  law.verified ∧ (protectsUser ∨ protectsUserProperty ∨ verifiesCareAndServiceQuality)

/-- Section 5. Representative's continuous use requires justification by installation purposes. -/
def continuousRepresentativeUseBar (law : Applicability)
    (representativeUsesContinuously purposesJustifyContinuousUse : Prop) : Prop :=
  law.verified ∧ representativeUsesContinuously ∧ ¬ purposesJustifyContinuousUse

/-- Section 6. Recording must be necessary for a permitted statutory purpose. -/
def recordingNecessityGate (law : Applicability) (recordingNecessaryForSection4 : Prop) : Prop :=
  law.verified ∧ recordingNecessaryForSection4

/-- Section 7. Both the installation consent rule and the capture prohibition apply in shared rooms. -/
def sharedRoomMonitoringGate (law : Applicability)
    (sharedRoom priorConsentFromOtherUsersOrRepresentatives
      purposeJustifiesProceedingWithoutConsent capturesOtherUsersImagesOrSounds : Prop) : Prop :=
  law.verified ∧ sharedRoom ∧
    (priorConsentFromOtherUsersOrRepresentatives ∨ purposeJustifiesProceedingWithoutConsent) ∧
    ¬ capturesOtherUsersImagesOrSounds

/-- Section 8. Resolve what constitutes outside-room capture under the applicable text. -/
def permittedCaptureScope (law : Applicability)
    (capturesOutsideRoomWithinStatutoryMeaning capturesBathroomImages
      purposesJustifyBathroomImages : Prop) : Prop :=
  law.verified ∧ ¬ capturesOutsideRoomWithinStatutoryMeaning ∧
    (capturesBathroomImages → purposesJustifyBathroomImages)

/-- Section 9. The institution must consent to required alterations to its property. -/
def institutionalAlterationConsent (law : Applicability)
    (requiresInstitutionPropertyAlteration institutionConsents : Prop) : Prop :=
  law.verified ∧ (requiresInstitutionPropertyAlteration → institutionConsents)

/-- Section 10. Costs for the institution require its consent. -/
def institutionalCostConsent (law : Applicability) (entailsInstitutionCost institutionConsents : Prop) : Prop :=
  law.verified ∧ (entailsInstitutionCost → institutionConsents)

/-- Section 11. Scope of continued necessity, time between reviews, and review subjects. -/
def continuedMonitoringCompliance (law : Applicability) (monthsSinceAssessment : Nat)
    (remainsNecessary assessedReasons assessedObjectives assessedUseCompliance : Prop) : Prop :=
  law.verified ∧ remainsNecessary ∧ monthsSinceAssessment ≤ 6 ∧
    assessedReasons ∧ assessedObjectives ∧ assessedUseCompliance

/-- Section 11. Removal is required when use is no longer necessary. -/
def removalRequired (law : Applicability) (useStillNecessary : Prop) : Prop :=
  law.verified ∧ ¬ useStillNecessary

/-- Section 12. The user or representative must secure captured images and recordings. -/
def monitorDataSafeguards (law : Applicability)
    (userOrRepresentative ensuresConfidentiality ensuresSecurity : Prop) : Prop :=
  law.verified ∧ userOrRepresentative ∧ ensuresConfidentiality ∧ ensuresSecurity

/-- Section 13. Secondary use of the captured material is limited to statutory purpose necessity. -/
def recordedMaterialUseGate (law : Applicability) (useNecessaryForSection4 : Prop) : Prop :=
  law.verified ∧ useNecessaryForSection4

/-- Section 14. The exceptions apply to communication of recordings. -/
def communicationPrivacyGate (law : Applicability)
    (restricted protectsIdentity communicatesRecording institutionalOrComplaintsRecipient
      legallyAuthorizedEnforcementBody necessaryToProsecuteQuebecApplicableOffence
      communicationRequiredByThreateningEmergency : Prop) : Prop :=
  law.verified ∧ ((restricted ∧ protectsIdentity) ∨
    (communicatesRecording ∧ (institutionalOrComplaintsRecipient ∨
      (legallyAuthorizedEnforcementBody ∧ necessaryToProsecuteQuebecApplicableOffence) ∨
      communicationRequiredByThreateningEmergency)))

/-- Section 15. Retain only while necessary, with assessment of reasons and objectives. -/
def continuedRetentionGate (law : Applicability) (monthsSinceAssessment : Nat)
    (necessaryForInstallationPurpose assessedReasons assessedObjectives : Prop) : Prop :=
  law.verified ∧ necessaryForInstallationPurpose ∧ monthsSinceAssessment ≤ 6 ∧
    assessedReasons ∧ assessedObjectives

/-- Section 16. Destruction is done by the user or representative, or at their request. -/
def authorizedRecordingDestruction (law : Applicability)
    (destroyedByUserOrRepresentative destroyedAtTheirRequest : Prop) : Prop :=
  law.verified ∧ (destroyedByUserOrRepresentative ∨ destroyedAtTheirRequest)

/-- Section 17. Destruction must be secure, permanent, and protective of confidentiality. -/
def securePermanentDestruction (law : Applicability)
    (secure permanent protectsConfidentiality : Prop) : Prop :=
  law.verified ∧ secure ∧ permanent ∧ protectsConfidentiality

/-- Section 18. Select the method for the medium and confidentiality requirements. -/
def destructionMethodAssessment (law : Applicability)
    (addressesRecordingMedium addressesConfidentiality : Prop) : Prop :=
  law.verified ∧ addressesRecordingMedium ∧ addressesConfidentiality

/-- Section 19. Third-party destruction requires both disclosures to the recipient. -/
def thirdPartyDestructionNotice (law : Applicability)
    (thirdPartyDestroys informedOfConfidentiality informedOfRegulatoryOrigin : Prop) : Prop :=
  law.verified ∧ (thirdPartyDestroys → informedOfConfidentiality ∧ informedOfRegulatoryOrigin)

/-- Section 20. Chapter governs reproductions, copies, and transcriptions, including partial ones. -/
def derivativeRecordingInChapterScope (law : Applicability)
    (copy transcription reproduction derivedFromCoveredRecording : Prop) : Prop :=
  law.verified ∧ (copy ∨ transcription ∨ reproduction) ∧ derivedFromCoveredRecording

/-- Section 21. On admission, inform and support the user or representative. -/
def admissionMonitoringInformationDuty (law : Applicability)
    (admission informedUserOrRepresentative ofApplicableRules supportProvided : Prop) : Prop :=
  law.verified ∧ admission ∧ informedUserOrRepresentative ∧ ofApplicableRules ∧ supportProvided

/-- Section 22. Entrance-visible notice does not identify installed mechanisms' locations. -/
def monitoringFacilityNotice (law : Applicability)
    (indicatesPossibility visibleToEntrants identifiesAnInstallationLocation : Prop) : Prop :=
  law.verified ∧ indicatesPossibility ∧ visibleToEntrants ∧ ¬ identifiesAnInstallationLocation

/-- Section 23. Designation of support person for regulatory compliance. -/
def monitoringSupportDesignation (law : Applicability) (designatedPersonSupportsCompliance : Prop) : Prop :=
  law.verified ∧ designatedPersonSupportsCompliance

end QuebecLaw.InuitNaskapiHealthServices.MonitoringMechanisms
