namespace QuebecLaw.PetroleumLandRegulation.Provisions057To112

/-- S-34.1, r. 2, s. 57. -/
def geophysicalEventReportDemandAvailable (verifiedEditionApplicability : Prop) (receivedSection56Notice : Prop) : Prop :=
  verifiedEditionApplicability ∧ (receivedSection56Notice)

/-- S-34.1, r. 2, s. 58. -/
def geochemicalSurveyApplicationCompliant (verifiedEditionApplicability : Prop) (licenceHolder writtenToMinister : Prop) : Prop :=
  verifiedEditionApplicability ∧ (licenceHolder ∧ writtenToMinister)

/-- S-34.1, r. 2, s. 59. -/
def geochemicalApplicationContents
    (verifiedEditionApplicability : Prop) (holderIdentityAndLicence workSchedule estimatedCosts : Prop) : Prop :=
  verifiedEditionApplicability ∧ (holderIdentityAndLicence ∧ workSchedule ∧ estimatedCosts)

/-- S-34.1, r. 2, s. 60. -/
def geochemicalApplicationAttachments
    (verifiedEditionApplicability : Prop) (separationComplianceDemonstrated mapIncluded otherRequiredDocumentsIncluded : Prop) : Prop :=
  verifiedEditionApplicability ∧ (separationComplianceDemonstrated ∧ mapIncluded ∧ otherRequiredDocumentsIncluded)

/-- S-34.1, r. 2, s. 61. -/
def geochemicalTechnicalProgramIdentification
    (verifiedEditionApplicability : Prop) (responsibleProfessionalIdentified preparersAndReviewersIdentified : Prop) : Prop :=
  verifiedEditionApplicability ∧ (responsibleProfessionalIdentified ∧ preparersAndReviewersIdentified)

/-- S-34.1, r. 2, s. 62. -/
def geochemicalWorkCommencementTimely
    (verifiedEditionApplicability : Prop) (firstScheduledStepStarted : Prop) (monthsAfterAuthorization : Nat) : Prop :=
  verifiedEditionApplicability ∧ (firstScheduledStepStarted ∧ monthsAfterAuthorization ≤ 12)

/-- S-34.1, r. 2, s. 63. -/
def geochemicalStartNoticeTimely (verifiedEditionApplicability : Prop) (ministerNotified : Prop) (daysBeforeWork : Nat) : Prop :=
  verifiedEditionApplicability ∧ (ministerNotified ∧ 7 ≤ daysBeforeWork)

/-- S-34.1, r. 2, s. 64. -/
def geochemicalCompletionNoticeTimely (verifiedEditionApplicability : Prop) (ministerNotified : Prop) (hoursBeforeCompletion : Nat) : Prop :=
  verifiedEditionApplicability ∧ (ministerNotified ∧ 24 ≤ hoursBeforeCompletion)

/-- S-34.1, r. 2, s. 65. -/
def geochemicalProgramChangeCompliant
    (verifiedEditionApplicability : Prop) (exceptionalChange : Bool) (agreedSupplementWithProfessionalCertification filedBeforeWork urgentSafetyOrQuality agreementAndJustificationSentImmediately immediateExceptionNotice : Prop) : Prop :=
  verifiedEditionApplicability ∧ (if exceptionalChange then immediateExceptionNotice else agreedSupplementWithProfessionalCertification ∧
    (filedBeforeWork ∨ (urgentSafetyOrQuality ∧ agreementAndJustificationSentImmediately)))

/-- S-34.1, r. 2, s. 66. -/
def geochemicalEquipmentSignDutySatisfied
    (verifiedEditionApplicability : Prop) (applicableNonAircraftEquipment signInstalled prescribedFieldsIncluded : Prop) : Prop :=
  verifiedEditionApplicability ∧ (applicableNonAircraftEquipment → signInstalled ∧ prescribedFieldsIncluded)

/-- S-34.1, r. 2, s. 67. -/
def geochemicalOnSiteSampleProtectionDuty (verifiedEditionApplicability : Prop) (plansToLeaveSamples integrityProtected : Prop) : Prop :=
  verifiedEditionApplicability ∧ (plansToLeaveSamples → integrityProtected)

/-- S-34.1, r. 2, s. 68. -/
def geochemicalRestorationDutySatisfied
    (verifiedEditionApplicability : Prop) (workEnded meteorologicalConditionsAllow promptlyRestored : Prop) : Prop :=
  verifiedEditionApplicability ∧ (workEnded ∧ meteorologicalConditionsAllow → promptlyRestored)

/-- S-34.1, r. 2, s. 69. -/
def geochemicalDailyReportDutySatisfied
    (verifiedEditionApplicability : Prop) (reportDrawnUp dailyApplicableContents keptOnSite : Prop) : Prop :=
  verifiedEditionApplicability ∧ (reportDrawnUp ∧ dailyApplicableContents ∧ keptOnSite)

/-- S-34.1, r. 2, s. 70. -/
def geochemicalWeeklyReportsTimely
    (verifiedEditionApplicability : Prop) (tuesdayHoliday : Bool) (sentOnTuesday sentFirstWorkingDayAfter : Prop) : Prop :=
  verifiedEditionApplicability ∧ (if tuesdayHoliday then sentFirstWorkingDayAfter else sentOnTuesday)

/-- S-34.1, r. 2, s. 71. -/
def geochemicalFinalReportCompliant
    (verifiedEditionApplicability : Prop) (sentToMinister withinSection100Period signedByGeologistOrEngineer : Prop) : Prop :=
  verifiedEditionApplicability ∧ (sentToMinister ∧ withinSection100Period ∧ signedByGeologistOrEngineer)

/-- S-34.1, r. 2, s. 71.1. -/
def geophysicalSurveyAuthorizationExemption
    (verifiedEditionApplicability : Prop) (noExplosiveSource usesVibration satisfiesApplicableSeparationAndVibrationStandards : Prop) : Prop :=
  verifiedEditionApplicability ∧ (noExplosiveSource ∧ (usesVibration → satisfiesApplicableSeparationAndVibrationStandards))

/-- S-34.1, r. 2, s. 71.2. -/
def geochemicalSurveyAuthorizationExemption (verifiedEditionApplicability : Prop) (noHydraulicMachinery noExplosiveSource : Prop) : Prop :=
  verifiedEditionApplicability ∧ (noHydraulicMachinery ∧ noExplosiveSource)

/-- S-34.1, r. 2, s. 72. -/
def stratigraphicSurveyApplicationCompliant (verifiedEditionApplicability : Prop) (licenceHolder writtenToMinister : Prop) : Prop :=
  verifiedEditionApplicability ∧ (licenceHolder ∧ writtenToMinister)

/-- S-34.1, r. 2, s. 73. -/
def stratigraphicApplicationContents
    (verifiedEditionApplicability : Prop) (holderIdentityAndLicence proposedSurveyName workSchedule estimatedCosts : Prop) : Prop :=
  verifiedEditionApplicability ∧ (holderIdentityAndLicence ∧ proposedSurveyName ∧ workSchedule ∧ estimatedCosts)

/-- S-34.1, r. 2, s. 74. -/
def stratigraphicApplicationAttachments
    (verifiedEditionApplicability : Prop) (separationComplianceDemonstrated prescribedMapIncluded otherRequiredAttachments : Prop) : Prop :=
  verifiedEditionApplicability ∧ (separationComplianceDemonstrated ∧ prescribedMapIncluded ∧ otherRequiredAttachments)

/-- S-34.1, r. 2, s. 75. -/
def stratigraphicProgramProfessionalIdentification
    (verifiedEditionApplicability : Prop) (responsibleEngineerIdentified preparersAndReviewersIdentified : Prop) : Prop :=
  verifiedEditionApplicability ∧ (responsibleEngineerIdentified ∧ preparersAndReviewersIdentified)

/-- S-34.1, r. 2, s. 76. -/
def stratigraphicSitePositionLegallyPermitted
    (verifiedEditionApplicability : Prop) (ordinarySiteRestrictionSatisfied qualifiedGeotechnicalEvidenceProvidedWithApplication : Prop) : Prop :=
  verifiedEditionApplicability ∧ (ordinarySiteRestrictionSatisfied ∨ qualifiedGeotechnicalEvidenceProvidedWithApplication)

/-- S-34.1, r. 2, s. 77. -/
def preDecisionIntegrityEvidenceMayBeRequired
    (verifiedEditionApplicability : Prop) (beforeDecision ministerDeemsNecessaryForLongTermIntegrity : Prop) : Prop :=
  verifiedEditionApplicability ∧ (beforeDecision ∧ ministerDeemsNecessaryForLongTermIntegrity)

/-- S-34.1, r. 2, s. 78. -/
def stratigraphicWorkCommencementTimely
    (verifiedEditionApplicability : Prop) (firstScheduledStepStarted : Prop) (monthsAfterAuthorization : Nat) : Prop :=
  verifiedEditionApplicability ∧ (firstScheduledStepStarted ∧ monthsAfterAuthorization ≤ 12)

/-- S-34.1, r. 2, s. 79. -/
def stratigraphicStartNoticeTimely
    (verifiedEditionApplicability : Prop) (coveredWork ministerNotified : Prop) (daysBeforeWork : Nat) : Prop :=
  verifiedEditionApplicability ∧ (coveredWork → ministerNotified ∧ 7 ≤ daysBeforeWork)

/-- S-34.1, r. 2, s. 80. -/
def stratigraphicReleaseNoticeTimely (verifiedEditionApplicability : Prop) (ministerNotified : Prop) (hoursBeforeRelease : Nat) : Prop :=
  verifiedEditionApplicability ∧ (ministerNotified ∧ 24 ≤ hoursBeforeRelease)

/-- S-34.1, r. 2, s. 81. -/
def stratigraphicProgramChangeCompliant
    (verifiedEditionApplicability : Prop) (exceptionalChange : Bool) (engineerSignedAndSealedSupplement filedBeforeWork urgentSafetyOrQuality agreementAndJustificationSentImmediately immediateExceptionNotice : Prop) : Prop :=
  verifiedEditionApplicability ∧ (if exceptionalChange then immediateExceptionNotice else engineerSignedAndSealedSupplement ∧
    (filedBeforeWork ∨ (urgentSafetyOrQuality ∧ agreementAndJustificationSentImmediately)))

/-- S-34.1, r. 2, s. 82. -/
def stratigraphicDesignComplianceDuty
    (verifiedEditionApplicability : Prop) (requiredIndustryStandardMet safetyRequirementsMet otherStatutoryRequirementsMet : Prop) : Prop :=
  verifiedEditionApplicability ∧ (requiredIndustryStandardMet ∧ safetyRequirementsMet ∧ otherStatutoryRequirementsMet)

/-- S-34.1, r. 2, s. 83. -/
def siteEntranceNoticeDuty
    (verifiedEditionApplicability : Prop) (duringRequiredPostingPeriod entranceSignInstalled prescribedFieldsIncluded : Prop) : Prop :=
  verifiedEditionApplicability ∧ (duringRequiredPostingPeriod → entranceSignInstalled ∧ prescribedFieldsIncluded)

/-- S-34.1, r. 2, s. 84. -/
def stratigraphicHeadSeparationCompliant (verifiedEditionApplicability : Prop) (applicableSetbackRulesSatisfied : Prop) : Prop :=
  verifiedEditionApplicability ∧ (applicableSetbackRulesSatisfied)

/-- S-34.1, r. 2, s. 85. -/
def stratigraphicLicenceBoundarySetbackSatisfied
    (verifiedEditionApplicability : Prop) (requiredLicenceBoundarySeparationMet : Prop) : Prop :=
  verifiedEditionApplicability ∧ (requiredLicenceBoundarySeparationMet)

/-- S-34.1, r. 2, s. 86. -/
def protectedAreaSetbackSatisfied (verifiedEditionApplicability : Prop) (requiredParkAndProtectedAreaSeparationMet : Prop) : Prop :=
  verifiedEditionApplicability ∧ (requiredParkAndProtectedAreaSeparationMet)

/-- S-34.1, r. 2, s. 87. -/
def stratigraphicDrillingComplianceCore
    (verifiedEditionApplicability : Prop) (wellboreProtectionCompliant equipmentControlsCompliant : Prop) : Prop :=
  verifiedEditionApplicability ∧ (wellboreProtectionCompliant ∧ equipmentControlsCompliant)

/-- S-34.1, r. 2, s. 88. -/
def stratigraphicMeasurementDutySatisfied
    (verifiedEditionApplicability : Prop) (accurateDeterminationPossible prescribedIntervalsMet stabilityException : Prop) : Prop :=
  verifiedEditionApplicability ∧ (accurateDeterminationPossible ∧ (prescribedIntervalsMet ∨ stabilityException))

/-- S-34.1, r. 2, s. 89. -/
def groundwaterProtectionDutySatisfied
    (verifiedEditionApplicability : Prop) (groundwaterProtected prescribedNonToxicityConditionMet : Prop) : Prop :=
  verifiedEditionApplicability ∧ (groundwaterProtected ∧ prescribedNonToxicityConditionMet)

/-- S-34.1, r. 2, s. 90. -/
def conditionalPreventionRequirementApplies
    (verifiedEditionApplicability : Prop) (unknownGeology documentedShallowGasEvent foreseeableIntersection : Prop) : Prop :=
  verifiedEditionApplicability ∧ (unknownGeology ∨ documentedShallowGasEvent ∨ foreseeableIntersection)

/-- S-34.1, r. 2, s. 91. -/
def defectiveSafetySystemRequiresSuspension
    (verifiedEditionApplicability : Prop) (componentDefective repaired workSuspended : Prop) : Prop :=
  verifiedEditionApplicability ∧ (componentDefective ∧ ¬ repaired → workSuspended)

/-- S-34.1, r. 2, s. 92. -/
def pressureControlInspectionRecordCompliant
    (verifiedEditionApplicability : Prop) (regularRequiredInspections registerKeptUntilSealWorkEnds : Prop) : Prop :=
  verifiedEditionApplicability ∧ (regularRequiredInspections ∧ registerKeptUntilSealWorkEnds)

/-- S-34.1, r. 2, s. 93. -/
def cementingStandardCompliance (verifiedEditionApplicability : Prop) (incorporatedPrimaryCementingStandardMet : Prop) : Prop :=
  verifiedEditionApplicability ∧ (incorporatedPrimaryCementingStandardMet)

/-- S-34.1, r. 2, s. 94. -/
def preCementingDutySatisfied (verifiedEditionApplicability : Prop) (prescribedPreparationCompletedBeforeCementing : Prop) : Prop :=
  verifiedEditionApplicability ∧ (prescribedPreparationCompletedBeforeCementing)

/-- S-34.1, r. 2, s. 95. -/
def cementingObservationDutySatisfied (verifiedEditionApplicability : Prop) (requiredReturnsObservedDuringOperation : Prop) : Prop :=
  verifiedEditionApplicability ∧ (requiredReturnsObservedDuringOperation)

/-- S-34.1, r. 2, s. 96. -/
def cementPerformanceDutySatisfied (verifiedEditionApplicability : Prop) (classifiedMinimumPerformanceMet : Prop) : Prop :=
  verifiedEditionApplicability ∧ (classifiedMinimumPerformanceMet)

/-- S-34.1, r. 2, s. 97. -/
def workBeforeCementThresholdProhibited
    (verifiedEditionApplicability : Prop) (duringProtectedInterval couldCompromiseIntegrity : Prop) : Prop :=
  verifiedEditionApplicability ∧ (duringProtectedInterval ∧ couldCompromiseIntegrity)

/-- S-34.1, r. 2, s. 98. -/
def casingCoverageEvidenceSatisfied (verifiedEditionApplicability : Prop) (classifiedUniformCoverageDemonstrated : Prop) : Prop :=
  verifiedEditionApplicability ∧ (classifiedUniformCoverageDemonstrated)

/-- S-34.1, r. 2, s. 99. -/
def postCasingTestGateSatisfied (verifiedEditionApplicability : Prop) (beforeNextCoveredWork requiredTestCompleted : Prop) : Prop :=
  verifiedEditionApplicability ∧ (beforeNextCoveredWork ∧ requiredTestCompleted)

/-- S-34.1, r. 2, s. 100. -/
def formationIntegrityTestGateSatisfied
    (verifiedEditionApplicability : Prop) (beforeCoveredDrilling requiredFormationTestCompleted : Prop) : Prop :=
  verifiedEditionApplicability ∧ (beforeCoveredDrilling ∧ requiredFormationTestCompleted)

/-- S-34.1, r. 2, s. 101. -/
def maxPressurePostingDutySatisfied (verifiedEditionApplicability : Prop) (computedUnderApplicableStandard postedOnSite : Prop) : Prop :=
  verifiedEditionApplicability ∧ (computedUnderApplicableStandard ∧ postedOnSite)

/-- S-34.1, r. 2, s. 102. -/
def drillStemTestLegalSafetyDutySatisfied
    (verifiedEditionApplicability : Prop) (pressureControlsCompliant environmentalProtectionCompliant equipmentLimitsCompliant : Prop) : Prop :=
  verifiedEditionApplicability ∧ (pressureControlsCompliant ∧ environmentalProtectionCompliant ∧ equipmentLimitsCompliant)

/-- S-34.1, r. 2, s. 103. -/
def encounteredMaterialsSamplingDuty
    (verifiedEditionApplicability : Prop) (coveredEventOrTest statutorySampleAndAnalysisComplete : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredEventOrTest → statutorySampleAndAnalysisComplete)

/-- S-34.1, r. 2, s. 104. -/
def coreAnalysisDuty (verifiedEditionApplicability : Prop) (coreSampleTaken statutoryCharacteristicsDetermined : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coreSampleTaken → statutoryCharacteristicsDetermined)

/-- S-34.1, r. 2, s. 105. -/
def coreSubmissionDuty (verifiedEditionApplicability : Prop) (analysisSamplesRemoved qualifyingRemainingMaterialSubmitted : Prop) : Prop :=
  verifiedEditionApplicability ∧ (analysisSamplesRemoved → qualifyingRemainingMaterialSubmitted)

/-- S-34.1, r. 2, s. 106. -/
def sampleCustodyDutySatisfied
    (verifiedEditionApplicability : Prop) (compliantStorage labelledWithSurveyAndLocation otherLegalCustodyConditionsMet : Prop) : Prop :=
  verifiedEditionApplicability ∧ (compliantStorage ∧ labelledWithSurveyAndLocation ∧ otherLegalCustodyConditionsMet)

/-- S-34.1, r. 2, s. 107. -/
def ordinarySampleSubmissionTimely
    (verifiedEditionApplicability : Prop) (daysFromRigRelease : Nat) (completedAnalysisSampleSubmitted : Prop) : Prop :=
  verifiedEditionApplicability ∧ (daysFromRigRelease ≤ 180 ∧ completedAnalysisSampleSubmitted)

/-- S-34.1, r. 2, s. 108. -/
def sampleDisposalOfferDutySatisfied (verifiedEditionApplicability : Prop) (priorOfferToMinister : Prop) : Prop :=
  verifiedEditionApplicability ∧ (priorOfferToMinister)

/-- S-34.1, r. 2, s. 109. -/
def correctiveActionsApprovalDuty
    (verifiedEditionApplicability : Prop) (qualifyingCorrectionTrigger submittedCorrectiveActionsForMinisterialApproval : Prop) : Prop :=
  verifiedEditionApplicability ∧ (qualifyingCorrectionTrigger → submittedCorrectiveActionsForMinisterialApproval)

/-- S-34.1, r. 2, s. 110. -/
def ordinarySurveySealingTimely (verifiedEditionApplicability : Prop) (daysFromDrillingCompletion : Nat) (sealingCompleted : Prop) : Prop :=
  verifiedEditionApplicability ∧ (daysFromDrillingCompletion ≤ 30 ∧ sealingCompleted)

end QuebecLaw.PetroleumLandRegulation.Provisions057To112
