namespace QuebecLaw.EnvironmentQuality.LandfillOffsetEligibility

/-- Q-2, r. 35.5, s. 1. Three objects of the regulation. -/
def regulationPurposeCovers (projectEligibility projectConditionsAndMethods recordsAndSubmissions : Prop) : Prop :=
  projectEligibility ∨ projectConditionsAndMethods ∨ recordsAndSubmissions

/-- Q-2, r. 35.5, s. 2. Origin-based definition of landfill gas. -/
def landfillGasDefinedByOrigin (gasFromDecomposition disposedResidualMaterials landfillSite : Prop) : Prop :=
  gasFromDecomposition ∧ disposedResidualMaterials ∧ landfillSite

/-- Q-2, r. 35.5, s. 3. Registration, local nexus, additionality and eligible project conditions. -/
def offsetProjectEligibilityGate (promoterRegistered quebecDomicileOrEstablishment voluntaryReductions compliantAppendixA projectWithinEligibilityPeriod qualifyingSite : Prop) : Prop :=
  promoterRegistered ∧ quebecDomicileOrEstablishment ∧ voluntaryReductions ∧ compliantAppendixA ∧ projectWithinEligibilityPeriod ∧ qualifyingSite

/-- Q-2, r. 35.5, s. 4. Strict size and annual intake tests. -/
def landfillThresholdMet (tonnesPerYear capacityCubicMetres : Nat) : Prop :=
  tonnesPerYear < 50000 ∧ capacityCubicMetres < 1500000

/-- Q-2, r. 35.5, s. 5. Eligibility defined by the applicable notice and condition snapshot. -/
def eligibilityPeriodConditionsMet (withinCreditPeriod compliesWithConditionsInForceAtApplicableNotice : Prop) : Prop :=
  withinCreditPeriod ∧ compliesWithConditionsInForceAtApplicableNotice

/-- Q-2, r. 35.5, s. 6. Ten consecutive years for initial or renewed eligibility. -/
def eligibilityTermYears : Nat :=
  10

/-- Q-2, r. 35.5, s. 7. Compliance with project-type and location-specific requirements. -/
def siteAndProjectRequirementsMet (compliesWithProjectTypeRequirements compliesWithLocationRequirements : Prop) : Prop :=
  compliesWithProjectTypeRequirements ∧ compliesWithLocationRequirements

/-- Q-2, r. 35.5, s. 8. Thirty-day notice for end or transfer and event-specific content. -/
def terminationOrTransferNoticeComplies (daysAfterEvent : Nat) (noticeToMinister contentsForEvent : Prop) : Prop :=
  daysAfterEvent ≤ 30 ∧ noticeToMinister ∧ contentsForEvent

/-- Q-2, r. 35.5, s. 9. Required forms or templates for submissions. -/
def usesPublishedSubmissionForm (applicableDepartmentFormOrTemplateUsed : Prop) : Prop :=
  applicableDepartmentFormOrTemplateUsed

/-- Q-2, r. 35.5, s. 10. Retention throughout project and at least seven years after end. -/
def retentionApplies (projectContinues withinSevenYearsAfterEnd : Prop) : Prop :=
  projectContinues ∨ withinSevenYearsAfterEnd

/-- Q-2, r. 35.5, s. 11. Latest filing date and key notice requirements. -/
def projectNoticeTimelyAndComplete (atOrBeforeFirstIssuanceRequest requiredContents sentToMinister : Prop) : Prop :=
  atOrBeforeFirstIssuanceRequest ∧ requiredContents ∧ sentToMinister

/-- Q-2, r. 35.5, s. 12. Ministerial assignment and communication of project code. -/
def projectCodeDutyComplies (codeAssigned codeCommunicatedToPromoter : Prop) : Prop :=
  codeAssigned ∧ codeCommunicatedToPromoter

/-- Q-2, r. 35.5, s. 13. New notice when project fails to start within two years. -/
def newNoticeRequiredForLateStart (twoYearsElapsed projectHasNotStarted : Prop) : Prop :=
  twoYearsElapsed ∧ projectHasNotStarted

/-- Q-2, r. 35.5, s. 14. Filing window and supplemental renewal contents. -/
def renewalNoticeComplies (monthsBeforeEnd : Nat) (section11Contents includesProjectCode describesChanges : Prop) : Prop :=
  1 ≤ monthsBeforeEnd ∧ monthsBeforeEnd ≤ 6 ∧ section11Contents ∧ includesProjectCode ∧ describesChanges

/-- Q-2, r. 35.5, s. 15. Three statutory purposes of quantification chapter. -/
def quantificationChapterCovers (projectBoundaryAndAttribution periodAndCalculations monitoringConditions : Prop) : Prop :=
  projectBoundaryAndAttribution ∨ periodAndCalculations ∨ monitoringConditions

/-- Q-2, r. 35.5, s. 16. Boundary identification by both Figure 1 and Table 1. -/
def withinQuantificationBoundary (withinFigure1DottedLine describedInAppendixBTable1 : Prop) : Prop :=
  withinFigure1DottedLine ∧ describedInAppendixBTable1

/-- Q-2, r. 35.5, s. 17. No prior credits in either program for the reduction. -/
def reductionAttributable (eligibleProject creditsPreviouslyIssuedInQuebec issuedUnderOtherProgram : Prop) : Prop :=
  eligibleProject ∧ ¬ creditsPreviouslyIssuedInQuebec ∧ ¬ issuedUnderOtherProgram

/-- Q-2, r. 35.5, s. 18. First-period range and ordinary twelve-month length. -/
def reportingLengthComplies (months : Nat) (firstPeriod : Bool) : Prop :=
  if firstPeriod then 1 ≤ months ∧ months ≤ 18 else months = 12

/-- Q-2, r. 35.5, s. 19. Equation 1, baseline less project scenario emissions. -/
def netEmissionReduction (baseline projectEmissions : Int) : Int :=
  baseline - projectEmissions

/-- Q-2, r. 35.5, s. 20. Required operands for baseline calculation. -/
def baselineCalculationInputsComplete (reclaimedOrDestroyedMethane methaneWarmingPotential soilOxidationFactor : Prop) : Prop :=
  reclaimedOrDestroyedMethane ∧ methaneWarmingPotential ∧ soilOxidationFactor

/-- Q-2, r. 35.5, s. 21. Quantification must use corrected values in the specified case. -/
def correctedFlowInputRequired (meterDoesNotCorrectForStandardConditions : Prop) : Prop :=
  meterDoesNotCorrectForStandardConditions

/-- Q-2, r. 35.5, s. 22. Selected inputs of Equation 9 for fossil-fuel emissions. -/
def projectScenarioAccountingInputsComplete (fuelQuantities requiredEmissionFactors requiredWarmingPotentials : Prop) : Prop :=
  fuelQuantities ∧ requiredEmissionFactors ∧ requiredWarmingPotentials

/-- Q-2, r. 35.5, s. 23. Limited replacement in Appendix C where statutory evidence gates are met. -/
def missingDataReplacementAllowed (unforeseenNonchronicGap onlyOneMeasurementMissing satisfactoryDeviceEvidence counterpartDataMeetsRule : Prop) : Prop :=
  unforeseenNonchronicGap ∧ onlyOneMeasurementMissing ∧ satisfactoryDeviceEvidence ∧ counterpartDataMeetsRule

/-- Q-2, r. 35.5, s. 24. Promoter’s responsibility and Appendix D conformity. -/
def monitoringDutyComplies (promoterMonitors compliesWithAppendixD : Prop) : Prop :=
  promoterMonitors ∧ compliesWithAppendixD

/-- Q-2, r. 35.5, s. 25. General reliability and specific installation compliance gate. -/
def quantificationInstrumentsComply (manufacturerInstructions soundAndReliable installationConditionsMet : Prop) : Prop :=
  manufacturerInstructions ∧ soundAndReliable ∧ installationConditionsMet

/-- Q-2, r. 35.5, s. 26. Flow, concentration and conditional pressure and temperature recording duties. -/
def measurementRecordsConform (flowRecordComplies concentrationRecordComplies pressureTemperatureRequired pressureTemperatureRecordsComply : Prop) : Prop :=
  flowRecordComplies ∧ concentrationRecordComplies ∧ (pressureTemperatureRequired → pressureTemperatureRecordsComply)

/-- Q-2, r. 35.5, s. 27. Maintenance and statutory instrument verification gates. -/
def instrumentVerificationComplies (maintenanceMeetsPlanAndManufacturer timelyQualifiedVerification analyzerPathComplies : Prop) : Prop :=
  maintenanceMeetsPlanAndManufacturer ∧ timelyQualifiedVerification ∧ analyzerPathComplies

/-- Q-2, r. 35.5, s. 28. Out-of-range measurement and continued error trigger calibration duty. -/
def laterCalibrationRequired (outsidePermittedErrorRange correctiveActionAndRetestFailed : Prop) : Prop :=
  outsidePermittedErrorRange ∧ correctiveActionAndRetestFailed

/-- Q-2, r. 35.5, s. 29. Correction gate for positive error in affected interval. -/
def positiveErrorCorrectionRequired (withinAffectedInterval positiveErrorShown : Prop) : Prop :=
  withinAffectedInterval ∧ positiveErrorShown

/-- Q-2, r. 35.5, s. 30. Device-use and reliability compliance. -/
def deviceComplianceVerified (followsManufacturerInstructions goodWorkingOrder worksReliablyDuringOperatingHours : Prop) : Prop :=
  followsManufacturerInstructions ∧ goodWorkingOrder ∧ worksReliablyDuringOperatingHours

/-- Q-2, r. 35.5, s. 31. Hourly monitoring record and prescribed evidence route. -/
def operatingStatusRecordComplies (loggedAtLeastHourly usesPrescribedMonitoringRoute : Prop) : Prop :=
  loggedAtLeastHourly ∧ usesPrescribedMonitoringRoute

/-- Q-2, r. 35.5, s. 32. No credit during a period lacking qualifying operating evidence. -/
def reductionCreditingDisallowed (belowStatutoryFlareThreshold otherDeviceOrMonitorNotInGoodWorkingOrder : Prop) : Prop :=
  belowStatutoryFlareThreshold ∨ otherDeviceOrMonitorNotInGoodWorkingOrder

end QuebecLaw.EnvironmentQuality.LandfillOffsetEligibility
