namespace QuebecLaw.PetroleumLandRegulation.Provisions169To224

private def weeklyReports (operationContinues tuesdayHoliday sentOnTuesday
    sentOnFirstFollowingWorkingDay : Prop) : Prop :=
  operationContinues →
    (tuesdayHoliday → sentOnFirstFollowingWorkingDay) ∧ (¬ tuesdayHoliday → sentOnTuesday)

private def programChange (baseProgramCompliedWith modifying engineerSignedAndSealed natureAndReasons
    givenBeforeWork urgentChange immediatelySent urgencyJustified : Prop) : Prop :=
  baseProgramCompliedWith ∧
    (modifying → engineerSignedAndSealed ∧ natureAndReasons ∧
      (urgentChange → immediatelySent ∧ urgencyJustified) ∧ (¬ urgentChange → givenBeforeWork))

/-- S-34.1, r. 2, s. 167. -/
def drillingWeeklyReports (verifiedApplicableVersion : Prop)
    (operationContinues tuesdayHoliday sentPreviousWeeksReportsOnTuesday sentPreviousWeeksReportsOnFirstFollowingWorkingDay : Prop) : Prop :=
  verifiedApplicableVersion ∧ (weeklyReports operationContinues tuesdayHoliday sentPreviousWeeksReportsOnTuesday sentPreviousWeeksReportsOnFirstFollowingWorkingDay)

/-- S-34.1, r. 2, s. 168. -/
def drillingEndReportDuty (verifiedApplicableVersion : Prop)
    (reportRequired engineerSigned sentToMinisterWithinSection100PeriodFromRigRelease : Prop) : Prop :=
  verifiedApplicableVersion ∧ (reportRequired → engineerSigned ∧ sentToMinisterWithinSection100PeriodFromRigRelease)

/-- S-34.1, r. 2, s. 169. -/
def completionWrittenApplicationDuty (verifiedApplicableVersion : Prop)
    (licenceHolderSeeksAuthorization appliedToMinisterInWriting : Prop) : Prop :=
  verifiedApplicableVersion ∧ (licenceHolderSeeksAuthorization → appliedToMinisterInWriting)

/-- S-34.1, r. 2, s. 170. -/
def completionApplicationContents (verifiedApplicableVersion : Prop)
    (holderDetailsAndLicenceNumber wellNameAndNumber scheduleAndEstimatedCosts : Prop) : Prop :=
  verifiedApplicableVersion ∧ (holderDetailsAndLicenceNumber ∧ wellNameAndNumber ∧ scheduleAndEstimatedCosts)

/-- S-34.1, r. 2, s. 171. -/
def completionApplicationAccompaniments (verifiedApplicableVersion : Prop)
    (distanceComplianceDemonstrated engineerSignedAndSealedProgram ministerAdditionalRequestsSatisfied : Prop) (feeDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (distanceComplianceDemonstrated ∧ engineerSignedAndSealedProgram ∧ ministerAdditionalRequestsSatisfied ∧ feeDollars = 3171)

/-- S-34.1, r. 2, s. 172. -/
def completionTechnicalProgramPersonnel (verifiedApplicableVersion : Prop)
    (responsibleEngineerNameAndContact preparersNamesProfessionsAndFunctions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (responsibleEngineerNameAndContact ∧ preparersNamesProfessionsAndFunctions)

/-- S-34.1, r. 2, s. 173. -/
def completionCommencement (verifiedApplicableVersion : Prop)
    (firstScheduledStepInitiated : Prop) (withinTwelveMonthsOfAuthorization : Prop) : Prop :=
  verifiedApplicableVersion ∧ (firstScheduledStepInitiated ∧ withinTwelveMonthsOfAuthorization)

/-- S-34.1, r. 2, s. 174. -/
def completionAdvanceNotice (verifiedApplicableVersion : Prop)
    (noticeSentToMinister : Prop) (daysBeforeStart : Nat) : Prop :=
  verifiedApplicableVersion ∧ (noticeSentToMinister ∧ 7 ≤ daysBeforeStart)

/-- S-34.1, r. 2, s. 175. -/
def completionProgramChange (verifiedApplicableVersion : Prop)
    (baseProgramCompliedWith modifying engineerSignedAndSealed natureAndReasons givenBeforeWork urgentChange immediatelySent urgencyJustified : Prop) : Prop :=
  verifiedApplicableVersion ∧ (programChange baseProgramCompliedWith modifying engineerSignedAndSealed natureAndReasons givenBeforeWork urgentChange immediatelySent urgencyJustified)

/-- S-34.1, r. 2, s. 176. -/
def completionAtTemporarilyClosedWell (verifiedApplicableVersion : Prop)
    (workPlannedAtTemporarilyClosedWell prescribedPreWorkChecksAndMaintenanceCompleted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (workPlannedAtTemporarilyClosedWell → prescribedPreWorkChecksAndMaintenanceCompleted)

/-- S-34.1, r. 2, s. 177. -/
def completionPreOperationTestsDuty (verifiedApplicableVersion : Prop)
    (completionOperationsToBegin prescribedTestsAlreadyCompleted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (completionOperationsToBegin → prescribedTestsAlreadyCompleted)

/-- S-34.1, r. 2, s. 178. -/
def completionPressureWithinTestLimit (verifiedApplicableVersion : Prop)
    (completionWork pressureAtOrBelowTestLimit : Prop) : Prop :=
  verifiedApplicableVersion ∧ (completionWork → pressureAtOrBelowTestLimit)

/-- S-34.1, r. 2, s. 179. -/
def completionIntervalIsolationDuty (verifiedApplicableVersion : Prop)
    (coveredCompletionInterval commingledProduction isolatedAsPrescribed : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredCompletionInterval ∧ ¬ commingledProduction → isolatedAsPrescribed)

/-- S-34.1, r. 2, s. 180. -/
def completionCorrosiveFluidProtection (verifiedApplicableVersion : Prop)
    (corrosiveFluidForCasings requiredTubingInstalled standardsMet : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((corrosiveFluidForCasings → requiredTubingInstalled) ∧ standardsMet)

/-- S-34.1, r. 2, s. 181. -/
def completionCementCompliance (verifiedApplicableVersion : Prop)
    (coveredCementUse meetsStrengthAndRiskStandards : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredCementUse → meetsStrengthAndRiskStandards)

/-- S-34.1, r. 2, s. 182. -/
def completionProtectiveBarrierDuty (verifiedApplicableVersion : Prop)
    (workNotEnded necessaryProtectiveBarrierMaintained : Prop) : Prop :=
  verifiedApplicableVersion ∧ (workNotEnded → necessaryProtectiveBarrierMaintained)

/-- S-34.1, r. 2, s. 183. -/
def completionPreventionSystemOversight (verifiedApplicableVersion : Prop)
    (verifiedDaily defectiveComponent workSuspendedUntilRepair : Prop) : Prop :=
  verifiedApplicableVersion ∧ (verifiedDaily ∧ (defectiveComponent → workSuspendedUntilRepair))

/-- S-34.1, r. 2, s. 184. -/
def completionInspectionRegisterDuty (verifiedApplicableVersion : Prop)
    (regularInspections registerKeptThroughEndOfPermanentClosure : Prop) : Prop :=
  verifiedApplicableVersion ∧ (regularInspections ∧ registerKeptThroughEndOfPermanentClosure)

/-- S-34.1, r. 2, s. 185. -/
def completionIntegrityGate (verifiedApplicableVersion : Prop)
    (coveredCasingOrShoeWork meetsPrescribedCementResistance : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredCasingOrShoeWork → meetsPrescribedCementResistance)

/-- S-34.1, r. 2, s. 186. -/
def completionDailyReportDuty (verifiedApplicableVersion : Prop)
    (applicableDailyWork reportDrawnUp reportKeptOnSite : Prop) : Prop :=
  verifiedApplicableVersion ∧ (applicableDailyWork → reportDrawnUp ∧ reportKeptOnSite)

/-- S-34.1, r. 2, s. 187. -/
def completionWeeklyReports (verifiedApplicableVersion : Prop)
    (operationContinues tuesdayHoliday sentPreviousWeeksReportsOnTuesday sentPreviousWeeksReportsOnFirstFollowingWorkingDay : Prop) : Prop :=
  verifiedApplicableVersion ∧ (weeklyReports operationContinues tuesdayHoliday sentPreviousWeeksReportsOnTuesday sentPreviousWeeksReportsOnFirstFollowingWorkingDay)

/-- S-34.1, r. 2, s. 188. -/
def completionEndReportDuty (verifiedApplicableVersion : Prop)
    (reportRequired engineerSigned sentToMinisterWithinSection100Period : Prop) : Prop :=
  verifiedApplicableVersion ∧ (reportRequired → engineerSigned ∧ sentToMinisterWithinSection100Period)

/-- S-34.1, r. 2, s. 189. -/
def fracturingWrittenApplicationDuty (verifiedApplicableVersion : Prop)
    (licenceHolderSeeksAuthorization appliedToMinisterInWriting : Prop) : Prop :=
  verifiedApplicableVersion ∧ (licenceHolderSeeksAuthorization → appliedToMinisterInWriting)

/-- S-34.1, r. 2, s. 190. -/
def fracturingApplicationContents (verifiedApplicableVersion : Prop)
    (holderDetailsAndLicenceNumber wellNameAndNumber scheduleAndEstimatedCosts : Prop) : Prop :=
  verifiedApplicableVersion ∧ (holderDetailsAndLicenceNumber ∧ wellNameAndNumber ∧ scheduleAndEstimatedCosts)

/-- S-34.1, r. 2, s. 191. -/
def fracturingApplicationAccompaniments (verifiedApplicableVersion : Prop)
    (distancesComplianceDemonstrated engineerSignedAndSealedProgram ministerAdditionalRequestsSatisfied : Prop) (feeDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (distancesComplianceDemonstrated ∧ engineerSignedAndSealedProgram ∧ ministerAdditionalRequestsSatisfied ∧ feeDollars = 3171)

/-- S-34.1, r. 2, s. 192. -/
def fracturingTechnicalProgramParticipants (verifiedApplicableVersion : Prop)
    (responsibleEngineerDetails preparerProfessionalDetails operatorEnterpriseDetails : Prop) : Prop :=
  verifiedApplicableVersion ∧ (responsibleEngineerDetails ∧ preparerProfessionalDetails ∧ operatorEnterpriseDetails)

/-- S-34.1, r. 2, s. 193. -/
def olderWellTechnicalProgramSupplement (verifiedApplicableVersion : Prop)
    (fiveYearsOrMoreSinceInitialCementing requiredIntegrityDemonstrationIncluded : Prop) : Prop :=
  verifiedApplicableVersion ∧ (fiveYearsOrMoreSinceInitialCementing → requiredIntegrityDemonstrationIncluded)

/-- S-34.1, r. 2, s. 194. -/
def fracturingCommencement (verifiedApplicableVersion : Prop)
    (firstScheduledStepInitiated withinTwelveMonthsOfAuthorization : Prop) : Prop :=
  verifiedApplicableVersion ∧ (firstScheduledStepInitiated ∧ withinTwelveMonthsOfAuthorization)

/-- S-34.1, r. 2, s. 195. -/
def fracturingAdvanceNotice (verifiedApplicableVersion : Prop)
    (noticeSentToMinister : Prop) (daysBeforeStart : Nat) : Prop :=
  verifiedApplicableVersion ∧ (noticeSentToMinister ∧ 7 ≤ daysBeforeStart)

/-- S-34.1, r. 2, s. 196. -/
def fracturingProgramChange (verifiedApplicableVersion : Prop)
    (baseProgramCompliedWith modifying engineerSignedAndSealed natureAndReasons givenBeforeWork urgentChange immediatelySent urgencyJustified : Prop) : Prop :=
  verifiedApplicableVersion ∧ (programChange baseProgramCompliedWith modifying engineerSignedAndSealed natureAndReasons givenBeforeWork urgentChange immediatelySent urgencyJustified)

/-- S-34.1, r. 2, s. 197. -/
def fracturingProhibition (verifiedApplicableVersion : Prop)
    (inShale shallowerThanStatutoryVerticalDepth : Prop) : Prop :=
  verifiedApplicableVersion ∧ (inShale ∨ shallowerThanStatutoryVerticalDepth)

/-- S-34.1, r. 2, s. 198. -/
def fracturingAtTemporarilyClosedWell (verifiedApplicableVersion : Prop)
    (workPlannedAtTemporarilyClosedWell prescribedPreWorkChecksAndMaintenanceCompleted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (workPlannedAtTemporarilyClosedWell → prescribedPreWorkChecksAndMaintenanceCompleted)

/-- S-34.1, r. 2, s. 199. -/
def fracturingEquipmentIntegrityDuty (verifiedApplicableVersion : Prop)
    (equipmentUsed meetsWellIntegrityAndProtectionStandards : Prop) : Prop :=
  verifiedApplicableVersion ∧ (equipmentUsed → meetsWellIntegrityAndProtectionStandards)

/-- S-34.1, r. 2, s. 200. -/
def fracturingPreOperationTestsDuty (verifiedApplicableVersion : Prop)
    (operationsToBegin prescribedTestsAlreadyCompleted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (operationsToBegin → prescribedTestsAlreadyCompleted)

/-- S-34.1, r. 2, s. 201. -/
def fracturingTestOrExemptionDuty (verifiedApplicableVersion : Prop)
    (operationsToBegin testCompleted ministerialExemptionGranted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (operationsToBegin → testCompleted ∨ ministerialExemptionGranted)

/-- S-34.1, r. 2, s. 202. -/
def fracturingProtectiveEquipmentDuty (verifiedApplicableVersion : Prop)
    (workNotStopped compliantPreventionSystemOrWellhead : Prop) : Prop :=
  verifiedApplicableVersion ∧ (workNotStopped → compliantPreventionSystemOrWellhead)

/-- S-34.1, r. 2, s. 203. -/
def fracturingPreventionSystemOversight (verifiedApplicableVersion : Prop)
    (verifiedDaily defectiveComponent workSuspendedUntilRepair : Prop) : Prop :=
  verifiedApplicableVersion ∧ (verifiedDaily ∧ (defectiveComponent → workSuspendedUntilRepair))

/-- S-34.1, r. 2, s. 204. -/
def fracturingInspectionRegisterDuty (verifiedApplicableVersion : Prop)
    (regularInspections registerKeptThroughEndOfPermanentClosure : Prop) : Prop :=
  verifiedApplicableVersion ∧ (regularInspections ∧ registerKeptThroughEndOfPermanentClosure)

/-- S-34.1, r. 2, s. 205. -/
def fracturingAlarmDuty (verifiedApplicableVersion : Prop)
    (coveredOperations rigHasRequiredAlertIndicatorsAndAlarms : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredOperations → rigHasRequiredAlertIndicatorsAndAlarms)

/-- S-34.1, r. 2, s. 206. -/
def seismicityPlanOnSiteDuty (verifiedApplicableVersion : Prop)
    (seismicityPlanApplicable alwaysKeptOnSite : Prop) : Prop :=
  verifiedApplicableVersion ∧ (seismicityPlanApplicable → alwaysKeptOnSite)

/-- S-34.1, r. 2, s. 207. -/
def seismicIncidentResponseDuties (verifiedApplicableVersion : Prop)
    (responseThresholdMet interruptionThresholdMet responsePlanImplemented immediatelyInterruptedAndSecured sentNoticeWithCharacterization : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((responseThresholdMet → responsePlanImplemented) ∧ (interruptionThresholdMet → immediatelyInterruptedAndSecured ∧ sentNoticeWithCharacterization))

/-- S-34.1, r. 2, s. 208. -/
def postSeismicResumptionGate (verifiedApplicableVersion : Prop)
    (section207Interruption approvedSupplementaryAgreement correctiveMeasuresImplementedToMinisterSatisfaction : Prop) : Prop :=
  verifiedApplicableVersion ∧ (section207Interruption → approvedSupplementaryAgreement ∧ correctiveMeasuresImplementedToMinisterSatisfaction)

/-- S-34.1, r. 2, s. 209. -/
def fracturingDailyReportDuty (verifiedApplicableVersion : Prop)
    (applicableDailyWork reportDrawnUp reportKeptOnSite : Prop) : Prop :=
  verifiedApplicableVersion ∧ (applicableDailyWork → reportDrawnUp ∧ reportKeptOnSite)

/-- S-34.1, r. 2, s. 210. -/
def fracturingWeeklyReports (verifiedApplicableVersion : Prop)
    (operationContinues tuesdayHoliday sentPreviousWeeksReportsOnTuesday sentPreviousWeeksReportsOnFirstFollowingWorkingDay : Prop) : Prop :=
  verifiedApplicableVersion ∧ (weeklyReports operationContinues tuesdayHoliday sentPreviousWeeksReportsOnTuesday sentPreviousWeeksReportsOnFirstFollowingWorkingDay)

/-- S-34.1, r. 2, s. 211. -/
def fracturingEndReportDuty (verifiedApplicableVersion : Prop)
    (reportRequired engineerSigned sentToMinisterWithinSection100Period : Prop) : Prop :=
  verifiedApplicableVersion ∧ (reportRequired → engineerSigned ∧ sentToMinisterWithinSection100Period)

/-- S-34.1, r. 2, s. 212. -/
def immediateListedIncidentNotification (verifiedApplicableVersion : Prop)
    (listedIncident notifiedMinisterImmediately : Prop) : Prop :=
  verifiedApplicableVersion ∧ (listedIncident → notifiedMinisterImmediately)

/-- S-34.1, r. 2, s. 213. -/
def adjacentWellIncidentNotification (verifiedApplicableVersion : Prop)
    (observedInvoluntaryFormationFluidEntryIntoAdjacentWell notifiedMinisterImmediately notifiedResponsiblePersonImmediately : Prop) : Prop :=
  verifiedApplicableVersion ∧ (observedInvoluntaryFormationFluidEntryIntoAdjacentWell → notifiedMinisterImmediately ∧ notifiedResponsiblePersonImmediately)

/-- S-34.1, r. 2, s. 214. -/
def reconditioningWrittenApplicationDuty (verifiedApplicableVersion : Prop)
    (licenceHolderSeeksAuthorization appliedToMinisterInWriting : Prop) : Prop :=
  verifiedApplicableVersion ∧ (licenceHolderSeeksAuthorization → appliedToMinisterInWriting)

/-- S-34.1, r. 2, s. 215. -/
def reconditioningApplicationContents (verifiedApplicableVersion : Prop)
    (holderDetailsAndLicenceNumber wellNameNumberAndType scheduleAndEstimatedCosts : Prop) : Prop :=
  verifiedApplicableVersion ∧ (holderDetailsAndLicenceNumber ∧ wellNameNumberAndType ∧ scheduleAndEstimatedCosts)

/-- S-34.1, r. 2, s. 216. -/
def reconditioningApplicationAccompaniments (verifiedApplicableVersion : Prop)
    (engineerSignedAndSealedProgram ministerAdditionalRequestsSatisfied : Prop) (feeDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (engineerSignedAndSealedProgram ∧ ministerAdditionalRequestsSatisfied ∧ feeDollars = 5492)

/-- S-34.1, r. 2, s. 217. -/
def reconditioningTechnicalProgramPersonnel (verifiedApplicableVersion : Prop)
    (engineerDetails preparersNamesProfessionsAndFunctions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (engineerDetails ∧ preparersNamesProfessionsAndFunctions)

/-- S-34.1, r. 2, s. 218. -/
def reconditioningCommencement (verifiedApplicableVersion : Prop)
    (firstScheduledStepInitiated withinTwelveMonthsOfAuthorization : Prop) : Prop :=
  verifiedApplicableVersion ∧ (firstScheduledStepInitiated ∧ withinTwelveMonthsOfAuthorization)

/-- S-34.1, r. 2, s. 219. -/
def reconditioningAdvanceNotice (verifiedApplicableVersion : Prop)
    (noticeSentToMinister : Prop) (daysBeforeStart : Nat) : Prop :=
  verifiedApplicableVersion ∧ (noticeSentToMinister ∧ 7 ≤ daysBeforeStart)

/-- S-34.1, r. 2, s. 220. -/
def reconditioningProgramChange (verifiedApplicableVersion : Prop)
    (baseProgramCompliedWith modifying engineerSignedAndSealed natureAndReasons givenBeforeWork urgentChange immediatelySent urgencyJustified : Prop) : Prop :=
  verifiedApplicableVersion ∧ (programChange baseProgramCompliedWith modifying engineerSignedAndSealed natureAndReasons givenBeforeWork urgentChange immediatelySent urgencyJustified)

/-- S-34.1, r. 2, s. 221. -/
def reconditioningAtTemporarilyClosedWell (verifiedApplicableVersion : Prop)
    (workPlannedAtTemporarilyClosedWell prescribedPreWorkChecksAndMaintenanceCompleted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (workPlannedAtTemporarilyClosedWell → prescribedPreWorkChecksAndMaintenanceCompleted)

/-- S-34.1, r. 2, s. 222. -/
def reconditioningProtectionDuties (verifiedApplicableVersion : Prop)
    (workSafe wellIntegrityPreserved meetsFluidSafetyStandard groundwaterIntegrityProtected petroleumZonesIsolatedFromAquiferLayers : Prop) : Prop :=
  verifiedApplicableVersion ∧ (workSafe ∧ wellIntegrityPreserved ∧ meetsFluidSafetyStandard ∧ groundwaterIntegrityProtected ∧ petroleumZonesIsolatedFromAquiferLayers)

end QuebecLaw.PetroleumLandRegulation.Provisions169To224
