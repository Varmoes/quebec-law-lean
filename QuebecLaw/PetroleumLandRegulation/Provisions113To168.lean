namespace QuebecLaw.PetroleumLandRegulation.Provisions113To168

/-- S-34.1, r. 2, s. 111. Pre-sealing authorization gate. -/
def stratigraphicSealingMayBegin (authorizationHolder requiredPreSealingTestPassed : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (authorizationHolder ∧ requiredPreSealingTestPassed)

/-- S-34.1, r. 2, s. 112. Required sealing and integrity outcomes. -/
def stratigraphicSealingIntegrityDutyComplies (sealedFullLength
    satisfiesRequiredIsolationAndIntegrityOutcomes : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (sealedFullLength ∧ satisfiesRequiredIsolationAndIntegrityOutcomes)

/-- S-34.1, r. 2, s. 113. Discretionary agricultural exception. -/
def stratigraphicAgriculturalCasingExceptionAuthorized (justifiedByAgriculturalActivities
    ministerAuthorized meetsPrescribedException : Prop) (verifiedArchivedVersionApplies : Prop) : Prop
    :=
  verifiedArchivedVersionApplies ∧ (justifiedByAgriculturalActivities ∧ ministerAuthorized ∧
    meetsPrescribedException)

/-- S-34.1, r. 2, s. 114. Protective cover requirement. -/
def stratigraphicCasingCoverRequirementComplies (installedRequiredProtectiveCover : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (installedRequiredProtectiveCover)

/-- S-34.1, r. 2, s. 115. Seven-day written notice on approved extension. -/
def stratigraphicExtendedRestorationStartNoticeComplies (daysBeforeRestoration : Nat)
    (ministerGrantedExtraTime writtenNoticeOfStartToMinister : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (ministerGrantedExtraTime → writtenNoticeOfStartToMinister ∧ 7 ≤
    daysBeforeRestoration)

/-- S-34.1, r. 2, s. 116. Alternative marker placement authorization. -/
def stratigraphicMarkingAlternativeLocationAvailable (justifiedByTerritoryUse ministerAuthorized
    meetsAlternativeIdentificationRequirements : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (justifiedByTerritoryUse ∧ ministerAuthorized ∧
    meetsAlternativeIdentificationRequirements)

/-- S-34.1, r. 2, s. 117. Daily report and local retention. -/
def stratigraphicDailySealingReportComplies (preparedDaily retainedOnSite includesDailyApplicableMatters
    : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (preparedDaily ∧ retainedOnSite ∧ includesDailyApplicableMatters)

/-- S-34.1, r. 2, s. 118. Weekly submission and holiday adjustment. -/
def stratigraphicWeeklySealingReportSubmissionComplies (tuesdayIsHoliday sentToMinisterOnTuesday
    sentFirstFollowingBusinessDay includesPriorWeeksDailyReports : Prop) (verifiedArchivedVersionApplies
    : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (includesPriorWeeksDailyReports ∧ (tuesdayIsHoliday →
    sentFirstFollowingBusinessDay) ∧ (¬ tuesdayIsHoliday → sentToMinisterOnTuesday))

/-- S-34.1, r. 2, s. 119. Engineer-signed final report and cross-referenced deadline. -/
def stratigraphicSealingFinalReportComplies (submittedToMinister withinAct100Period signedByEngineer
    requiredParticularsIncluded : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (submittedToMinister ∧ withinAct100Period ∧ signedByEngineer ∧
    requiredParticularsIncluded)

/-- S-34.1, r. 2, s. 120. Written application requirement. -/
def landDrillingAuthorizationApplicationWritten (licenceHolderApplying appliedToMinisterInWriting :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (licenceHolderApplying → appliedToMinisterInWriting)

/-- S-34.1, r. 2, s. 121. Core application content. -/
def landDrillingAuthorizationApplicationInformationComplies (holderAndLicenceInformation
    wellIdentification scheduleAndCostEstimate : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (holderAndLicenceInformation ∧ wellIdentification ∧
    scheduleAndCostEstimate)

/-- S-34.1, r. 2, s. 122. Application evidence and dated archived fee ($5,492, April 1, 2026). -/
def landDrillingAuthorizationApplicationDocumentsComply (feeDollars : Nat) (section22Demonstration
    qualifyingMap signedAndSealedProgram closurePlanAndGuarantee otherRequiredDocuments : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (feeDollars = 5492 ∧ section22Demonstration ∧ qualifyingMap ∧
    signedAndSealedProgram ∧ closurePlanAndGuarantee ∧ otherRequiredDocuments)

/-- S-34.1, r. 2, s. 123. Schedule 2 worksheet trigger. -/
def landDrillingProgramTemporaryClosureWorksheetComplies (temporarilyClosedWellWorkPlanned
    includesAnnualInspectionWorksheet : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (temporarilyClosedWellWorkPlanned →
    includesAnnualInspectionWorksheet)

/-- S-34.1, r. 2, s. 124. Siting exception with expert evidence. -/
def landDrillingGroundMovementSitingExceptionApplies (groundMovementArea
    suppliedSection76ExpertiseWithApplication : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (groundMovementArea ∧ suppliedSection76ExpertiseWithApplication)

/-- S-34.1, r. 2, s. 125. Duty to submit requested test results. -/
def landDrillingApplicationTestingReportDutyComplies (ministerRequiredLabTest submittedResults : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (ministerRequiredLabTest → submittedResults)

/-- S-34.1, r. 2, s. 126. Twelve-month commencement deadline. -/
def landDrillingAuthorizationStartTimely (elapsedMonths : Nat) (authorizationGranted workStarted : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (authorizationGranted ∧ workStarted ∧ elapsedMonths ≤ 12)

/-- S-34.1, r. 2, s. 127. Seven-day notice. -/
def landDrillingWorkStartNoticeTimely (daysBeforeStart : Nat) (applicableWorkStartDate notifiedMinister
    : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (applicableWorkStartDate ∧ notifiedMinister ∧ 7 ≤ daysBeforeStart)

/-- S-34.1, r. 2, s. 128. Advance release notice. -/
def landDrillingRigReleaseNoticeTimely (hoursBeforeRelease : Nat) (notifiedMinister : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (notifiedMinister ∧ 24 ≤ hoursBeforeRelease)

/-- S-34.1, r. 2, s. 129. Ordinary, urgent and excluded-change notification routes. -/
def landDrillingTechnicalProgramChangeNotificationComplies (supplementaryAgreementException
    immediateChangeNotice qualifyingUrgency engineerAgreementSentBeforeWork
    engineerAgreementSentImmediatelyWithUrgencyReason : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ ((supplementaryAgreementException → immediateChangeNotice) ∧ (¬
    supplementaryAgreementException → (qualifyingUrgency ∧
    engineerAgreementSentImmediatelyWithUrgencyReason) ∨ engineerAgreementSentBeforeWork))

/-- S-34.1, r. 2, s. 130. Design and construction compliance outcomes. -/
def landWellDesignConstructionRegulatoryComplianceCore (requiredDesignStandardMet
    requiredSafetyAndEnvironmentalOutcomesMet : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (requiredDesignStandardMet ∧
    requiredSafetyAndEnvironmentalOutcomesMet)

/-- S-34.1, r. 2, s. 131. Posting duration and location. -/
def landDrillingSiteSignDutyComplies (withinWorkPeriodBeforePermanentClosure
    siteEntranceSignContainsRequiredParticulars : Prop) (verifiedArchivedVersionApplies : Prop) : Prop
    :=
  verifiedArchivedVersionApplies ∧ (withinWorkPeriodBeforePermanentClosure →
    siteEntranceSignContainsRequiredParticulars)

/-- S-34.1, r. 2, s. 132. Siting gate and exceptions. -/
def landDrillingCasingHeadSitingCore (prescribedSetbacksMet allowedReducedSetbacks compliedWithReduction
    exemptInfrastructure : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (prescribedSetbacksMet ∨ (allowedReducedSetbacks ∧
    compliedWithReduction) ∨ exemptInfrastructure)

/-- S-34.1, r. 2, s. 133. Licence boundary setback. -/
def landDrillingLicenceBoundarySitingCore (meetsPrescribedLicenceBoundarySetback : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (meetsPrescribedLicenceBoundarySetback)

/-- S-34.1, r. 2, s. 134. Protected-area siting gate. -/
def landDrillingProtectedAreaSitingCore (meetsPrescribedNationalParkAndProtectedAreaSetback : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (meetsPrescribedNationalParkAndProtectedAreaSetback)

/-- S-34.1, r. 2, s. 135. Pre-work compliance gate. -/
def landDrillingTemporaryClosurePreworkComplianceCore (workPlannedInTemporarilyClosedWell
    requiredPreworkInspectionMaintenanceAndTestCompleted : Prop) (verifiedArchivedVersionApplies : Prop)
    : Prop :=
  verifiedArchivedVersionApplies ∧ (workPlannedInTemporarilyClosedWell →
    requiredPreworkInspectionMaintenanceAndTestCompleted)

/-- S-34.1, r. 2, s. 136. Prohibition and relief well exception. -/
def landDrillingExistingWellboreIntersectionProhibited (wouldIntersectExistingWellbore
    authorizedReliefWell : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (wouldIntersectExistingWellbore ∧ ¬ authorizedReliefWell)

/-- S-34.1, r. 2, s. 137. Measurement accuracy and interval exception. -/
def landDrillingWellPathMeasurementComplianceCore (measurementsAllowAccuratePositioning
    meetsPrescribedInterval wellboreStabilityException : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (measurementsAllowAccuratePositioning ∧ (meetsPrescribedInterval ∨
    wellboreStabilityException))

/-- S-34.1, r. 2, s. 138. Logging and exemption as legal facts. -/
def landDrillingWellLogDutyComplies (requiredLogsCompletedOrLawfullyExempted : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (requiredLogsCompletedOrLawfullyExempted)

/-- S-34.1, r. 2, s. 139. Evidence obligation. -/
def landDrillingCementCoverageEvidenceComplies (uniformCoverageDemonstrated
    meetsApplicableEvidenceRequirements : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (uniformCoverageDemonstrated ∧ meetsApplicableEvidenceRequirements)

/-- S-34.1, r. 2, s. 140. Groundwater and substance safeguards. -/
def landDrillingGroundwaterProtectionDutyComplies (protectedUsableGroundwater
    metPrescribedNontoxicSubstanceDuty : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (protectedUsableGroundwater ∧ metPrescribedNontoxicSubstanceDuty)

/-- S-34.1, r. 2, s. 141. Trigger for statutory safeguard. -/
def landDrillingRiskRegionSafeguardApplies (unknownGeology documentedShallowGasKicks
    foreseeablePetroleumZoneIntersection : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (unknownGeology ∨ documentedShallowGasKicks ∨
    foreseeablePetroleumZoneIntersection)

/-- S-34.1, r. 2, s. 142. Verification and mandatory suspension. -/
def landDrillingDailySafetyCheckDutyComplies (dailySystemVerification defectiveComponent
    workSuspendedUntilRepaired : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (dailySystemVerification ∧ (defectiveComponent →
    workSuspendedUntilRepaired))

/-- S-34.1, r. 2, s. 143. Inspection and register retention. -/
def landDrillingSafetyEquipmentInspectionRecordComplies (requiredRegularInspections
    registerMaintainedUntilEndOfPermanentClosureWork : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (requiredRegularInspections ∧
    registerMaintainedUntilEndOfPermanentClosureWork)

/-- S-34.1, r. 2, s. 144. Conditional safety duty. -/
def landDrillingSurfaceCasingSafetyDutyComplies (surfaceCasingInstalled prescribedSafetyConditionsMet :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (surfaceCasingInstalled → prescribedSafetyConditionsMet)

/-- S-34.1, r. 2, s. 145. Trigger and safety requirement are legal inputs. -/
def landDrillingConductorCasingDutyComplies (prescribedTriggerApplies prescribedRequirementsSatisfied :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (prescribedTriggerApplies → prescribedRequirementsSatisfied)

/-- S-34.1, r. 2, s. 146. Prohibition on strength-reducing additions. -/
def landDrillingSurfaceCasingCementCompositionComplies (surfaceCasingCementing
    addedStrengthReducingMatter : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (surfaceCasingCementing → ¬ addedStrengthReducingMatter)

/-- S-34.1, r. 2, s. 147. External industry-standard obligation. -/
def landDrillingCasingCementStandardDutyComplies (casingCementing
    usedStandardForRequiredVolumeDetermination : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (casingCementing → usedStandardForRequiredVolumeDetermination)

/-- S-34.1, r. 2, s. 148. Inspection trigger. -/
def landDrillingCasingWearInspectionDutyComplies (coveredCasingSubjectToWear
    integrityInspectionCompleted : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredCasingSubjectToWear → integrityInspectionCompleted)

/-- S-34.1, r. 2, s. 149. Precondition under prescribed standard. -/
def landDrillingAnnularCementPreconditionComplies (proceedingWithCoveredCementing
    prescribedPreconditionsMetUnderStandard : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (proceedingWithCoveredCementing →
    prescribedPreconditionsMetUnderStandard)

/-- S-34.1, r. 2, s. 150. Observation duty. -/
def landDrillingCementObservationDutyComplies (coveredCementing requiredObservationsMade : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredCementing → requiredObservationsMade)

/-- S-34.1, r. 2, s. 151. Performance and integrity legal gate. -/
def landDrillingCementPerformanceDutyComplies (prescribedMinimumStrengthReached
    otherRequiredIntegrityOutcomesMet : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (prescribedMinimumStrengthReached ∧
    otherRequiredIntegrityOutcomesMet)

/-- S-34.1, r. 2, s. 152. Work restriction and standard. -/
def landDrillingCementIntegrityWorkRestrictionComplies (withinPrescribedCementIntegrityPeriod
    workCouldCompromiseCement compliedWithRequiredStandard : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (withinPrescribedCementIntegrityPeriod → ¬ workCouldCompromiseCement
    ∧ compliedWithRequiredStandard)

/-- S-34.1, r. 2, s. 153. Prior test gate. -/
def landDrillingCasingIntegrityPreconditionComplies (proposesWorkRequiringPriorCasingTest
    requiredPressureAndLeakTestPassed : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (proposesWorkRequiringPriorCasingTest →
    requiredPressureAndLeakTestPassed)

/-- S-34.1, r. 2, s. 154. Prior formation test gate. -/
def landDrillingFormationIntegrityPreconditionComplies (workBeyondPrescribedThreshold
    requiredFormationTestCompletedCompliantly : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (workBeyondPrescribedThreshold →
    requiredFormationTestCompletedCompliantly)

/-- S-34.1, r. 2, s. 155. Calculation and posting duty. -/
def landDrillingMaximumPressurePostingComplies (applicableMaximumPressureDetermined postedOnActivitySite
    : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (applicableMaximumPressureDetermined ∧ postedOnActivitySite)

/-- S-34.1, r. 2, s. 156. Test safety obligation. -/
def landDrillingDrillStemTestSafetyDutyComplies (holderConductsCoveredTest
    prescribedEquipmentAndProtectionRequirementsMet : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (holderConductsCoveredTest →
    prescribedEquipmentAndProtectionRequirementsMet)

/-- S-34.1, r. 2, s. 157. Sampling and analysis duty with exemption accounted for as a fact. -/
def landDrillingPetroleumGroundwaterSamplingDutyComplies (triggeringEventOrTest coveredSamplingRequired
    fulfilledSamplingAndAnalysisWithoutContamination : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ ((triggeringEventOrTest ∧ coveredSamplingRequired) →
    fulfilledSamplingAndAnalysisWithoutContamination)

/-- S-34.1, r. 2, s. 158. Core analysis and uncored-section sampling exception. -/
def landDrillingCoreSamplingDutyComplies (coreSampleTaken requiredCoreCharacterizationDone
    uncoredSection adjacentSampleAndVariabilityException requiredCuttingSampleTaken : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ ((coreSampleTaken → requiredCoreCharacterizationDone) ∧
    ((uncoredSection ∧ ¬ adjacentSampleAndVariabilityException) → requiredCuttingSampleTaken))

/-- S-34.1, r. 2, s. 159. Submission and destructive testing exception. -/
def landDrillingCoreSubmissionDutyComplies (samplesForAnalysisTakenFromCore
    destructiveTestsOnLaterallyRemovedCore submittedQualifyingPortionOrRemainder : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ ((samplesForAnalysisTakenFromCore ∧ ¬
    destructiveTestsOnLaterallyRemovedCore) → submittedQualifyingPortionOrRemainder)

/-- S-34.1, r. 2, s. 160. Labeling and preservation. -/
def landDrillingSampleCustodyComplies (requiredContainers labelsIncludeRequiredIdentifiers
    protectedFromLossAndDeterioration : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (requiredContainers ∧ labelsIncludeRequiredIdentifiers ∧
    protectedFromLossAndDeterioration)

/-- S-34.1, r. 2, s. 161. Ordinary 90-day submission. -/
def landDrillingSampleSubmissionTimely (daysSinceRigRelease : Nat) (submittedAnalyzedSamplesToMinister :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (submittedAnalyzedSamplesToMinister ∧ daysSinceRigRelease ≤ 90)

/-- S-34.1, r. 2, s. 162. Prior offer before disposal. -/
def landDrillingSampleDisposalPrerequisiteMet (disposesOfCoveredSamples offeredToMinisterBeforeDisposal
    : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (disposesOfCoveredSamples → offeredToMinisterBeforeDisposal)

/-- S-34.1, r. 2, s. 163. Approval submission on specified triggers. -/
def landDrillingCementCorrectiveActionApprovalDutyComplies (qualifyingCorrectiveActionTrigger
    submittedActionsForMinisterApproval : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (qualifyingCorrectiveActionTrigger →
    submittedActionsForMinisterApproval)

/-- S-34.1, r. 2, s. 164. Observation well equipment obligation. -/
def landDrillingObservationWellEquipmentDutyComplies (observationWell statutoryEquipmentRequirementMet :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (observationWell → statutoryEquipmentRequirementMet)

/-- S-34.1, r. 2, s. 165. Annual reporting and worksheet per well. -/
def landDrillingObservationWellAnnualReportComplies (sentToMinisterByDecember31
    signedAndSealedByGeologistOrEngineer summaryAndSamplingFrequencyCovered worksheetForEachWell : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (sentToMinisterByDecember31 ∧ signedAndSealedByGeologistOrEngineer ∧
    summaryAndSamplingFrequencyCovered ∧ worksheetForEachWell)

/-- S-34.1, r. 2, s. 166. Daily work report and on-site retention. -/
def landDrillingDailyWorkReportComplies (preparedDaily retainedOnSite containsAllApplicableMatters :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (preparedDaily ∧ retainedOnSite ∧ containsAllApplicableMatters)

end QuebecLaw.PetroleumLandRegulation.Provisions113To168
