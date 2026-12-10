namespace QuebecLaw.MiningAct.Provisions262To348

/-- M-13.1, s. 207. -/
def documentReceiptTime (verifiedApplicableVersion : Prop)
    (recordedTime receiptTime : Nat) : Prop :=
  verifiedApplicableVersion ∧ (recordedTime = receiptTime)

/-- M-13.1, s. 207.1. -/
def jointMiningRightRepresentation (verifiedApplicableVersion : Prop)
    (holderCount : Nat) (representativeDesignated representsAllBeforeMinister : Prop) : Prop :=
  verifiedApplicableVersion ∧ (1 < holderCount → representativeDesignated ∧ representsAllBeforeMinister)

/-- M-13.1, s. 208. -/
def miningParcelExtent (verifiedApplicableVersion : Prop)
    (surfaceBoundedByPerimeter depthBoundedByVerticalProjection : Prop) : Prop :=
  verifiedApplicableVersion ∧ (surfaceBoundedByPerimeter ∧ depthBoundedByVerticalProjection)

/-- M-13.1, s. 209. -/
def surveyCostAndRecordsDuty (verifiedApplicableVersion : Prop)
    (coveredSurvey holderBearsCosts sendsRecordsDiligently : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredSurvey → holderBearsCosts ∧ sendsRecordsDiligently)

/-- M-13.1, s. 210. -/
def requiredBoundarySurveyDuty (verifiedApplicableVersion : Prop)
    (coveredSurvey performedByLandSurveyor followsRegulation followsMinisterInstructions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredSurvey → performedByLandSurveyor ∧ followsRegulation ∧ followsMinisterInstructions)

/-- M-13.1, s. 211. -/
def evictionApplicationGate (verifiedApplicableVersion : Prop)
    (illegalPossessionOfStateMiningParcel refusalToRelinquish ministerApplicant miningOrProductionRightHolderApplicant : Prop) : Prop :=
  verifiedApplicableVersion ∧ (illegalPossessionOfStateMiningParcel ∧ refusalToRelinquish ∧ (ministerApplicant ∨ miningOrProductionRightHolderApplicant))

/-- M-13.1, s. 212. -/
def tailingsCompensationBar (verifiedApplicableVersion : Prop)
    (claimBetweenMiningRightHoldersForTailingsOnClaimantsParcel claimantLeaseOrConcession claimBarred : Prop) : Prop :=
  verifiedApplicableVersion ∧ (claimBetweenMiningRightHoldersForTailingsOnClaimantsParcel ∧ ¬ claimantLeaseOrConcession → claimBarred)

/-- M-13.1, s. 213. -/
def designatedProtectedAreaForestRules (verifiedApplicableVersion : Prop)
    (coveredMiningRight designatedProtectedArea followsSustainableForestRules : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredMiningRight ∧ designatedProtectedArea → followsSustainableForestRules)

/-- M-13.1, s. 213.1. -/
def authorizedTimberDuties (verifiedApplicableVersion : Prop)
    (section213Authorization timberScaledUnderSection70 equivalentPermitDutiesPaid : Prop) : Prop :=
  verifiedApplicableVersion ∧ (section213Authorization → timberScaledUnderSection70 ∧ equivalentPermitDutiesPaid)

/-- M-13.1, s. 214. -/
def deathOfRightHolderExtensionGate (verifiedApplicableVersion : Prop)
    (holderDied applicationBySuccessors receivedBeforeExpiry : Prop) : Prop :=
  verifiedApplicableVersion ∧ (holderDied ∧ applicationBySuccessors ∧ receivedBeforeExpiry)

/-- M-13.1, s. 215. -/
def specialWorkReportConfidentiality (verifiedApplicableVersion : Prop)
    (yearsSinceWork : Nat) (coveredReport remainsConfidential : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredReport ∧ yearsSinceWork < 5 → remainsConfidential)

/-- M-13.1, s. 215.1. -/
def propertyMovementOrderGate (verifiedApplicableVersion : Prop)
    (holderPropertyOrExtractedMaterialOnRightLand consistentWithGivenAuthorization statutoryPurpose : Prop) : Prop :=
  verifiedApplicableVersion ∧ (holderPropertyOrExtractedMaterialOnRightLand ∧ consistentWithGivenAuthorization ∧ statutoryPurpose)

/-- M-13.1, s. 216. -/
def explorationPropertyRemovalDuty (verifiedApplicableVersion : Prop)
    (exclusiveRightTerminated removedAllProperty : Prop) (daysAfterTermination : Nat) : Prop :=
  verifiedApplicableVersion ∧ (exclusiveRightTerminated → removedAllProperty ∧ daysAfterTermination ≤ 30)

/-- M-13.1, s. 216.1. -/
def ministerialRemovalAtExpenseGate (verifiedApplicableVersion : Prop)
    (coveredPersonFailedRemovalOrMovementDuty : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredPersonFailedRemovalOrMovementDuty)

/-- M-13.1, s. 217. -/
def chapterMineralScope (verifiedApplicableVersion : Prop)
    (section18Substance outsideStateDomain : Prop) : Prop :=
  verifiedApplicableVersion ∧ (section18Substance ∨ outsideStateDomain)

/-- M-13.1, s. 218. -/
def operatorDefinition (verifiedApplicableVersion : Prop)
    (ownerOrLesseeOrOccupant performsOrDirectsDirectlyOrIndirectly : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ownerOrLesseeOrOccupant ∧ performsOrDirectsDirectlyOrIndirectly)

/-- M-13.1, s. 219. -/
def changeNoticeDuty (verifiedApplicableVersion : Prop)
    (coveredRole notifiedInWriting : Prop) (elapsedDays : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredRole → notifiedInWriting ∧ elapsedDays ≤ 15)

/-- M-13.1, s. 220. -/
def requestedOperatorDocumentsDuty (verifiedApplicableVersion : Prop)
    (requestTargetsCoveredOperatorRecords forwardedToMinister : Prop) : Prop :=
  verifiedApplicableVersion ∧ (requestTargetsCoveredOperatorRecords → forwardedToMinister)

/-- M-13.1, s. 221. -/
def preliminaryAnnualMiningReportDuty (verifiedApplicableVersion : Prop)
    (coveredReporter filedPreliminaryReportAndForecast : Prop) (filingMonthDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredReporter → filedPreliminaryReportAndForecast ∧ filingMonthDay < 1031)

/-- M-13.1, s. 222. -/
def annualMiningActivityReportDuty (verifiedApplicableVersion : Prop)
    (coveredAnnualReporter filedPreviousYearReport : Prop) (filingMonthDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredAnnualReporter → filedPreviousYearReport ∧ filingMonthDay ≤ 331)

/-- M-13.1, s. 223. -/
def fiveYearOperatorPlansDuty (verifiedApplicableVersion : Prop)
    (operatorAtFiveYearDeadline submittedPlans signedByEngineer : Prop) : Prop :=
  verifiedApplicableVersion ∧ (operatorAtFiveYearDeadline → submittedPlans ∧ signedByEngineer)

/-- M-13.1, s. 223.1. -/
def surfaceMiningSections154And155 (verifiedApplicableVersion : Prop)
    (operatorOrExtractor commercialStateSurfaceMinerals : Prop) : Prop :=
  verifiedApplicableVersion ∧ (operatorOrExtractor ∧ commercialStateSurfaceMinerals)

/-- M-13.1, s. 224. -/
def startOrResumptionNoticeDuty (verifiedApplicableVersion : Prop)
    (coveredActor commencementOrResumptionAfterAtLeastSixMonths writtenConformingPriorNotice : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredActor ∧ commencementOrResumptionAfterAtLeastSixMonths → writtenConformingPriorNotice)

/-- M-13.1, s. 225. -/
def miningPlansAndRegistersDuty (verifiedApplicableVersion : Prop)
    (coveredHolderOrOperator keepsPlansAndRegistersCurrent : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredHolderOrOperator → keepsPlansAndRegistersCurrent)

/-- M-13.1, s. 226. -/
def ordinaryMiningSuspensionNoticeDuty (verifiedApplicableVersion : Prop)
    (coveredActor ordinarySuspensionAtLeastOneYear bothMinistersNotifiedInWriting : Prop) (daysBeforeSuspension : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredActor ∧ ordinarySuspensionAtLeastOneYear → bothMinistersNotifiedInWriting ∧ 10 ≤ daysBeforeSuspension)

/-- M-13.1, s. 231. -/
def protectiveOrderForDiscontinuanceGate (verifiedApplicableVersion : Prop)
    (coveredHolderOrOperator temporaryOrPermanentDiscontinuance statutoryException : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredHolderOrOperator ∧ temporaryOrPermanentDiscontinuance ∧ ¬ statutoryException)

/-- M-13.1, s. 232. -/
def rehabilitationAndRestorationDuty (verifiedApplicableVersion : Prop)
    (coveredPerson workRestoresLand followupMonitoringAndMaintenance : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredPerson → workRestoresLand ∧ followupMonitoringAndMaintenance)

/-- M-13.1, s. 232.0.1. -/
def miningTransferCompensationGate (verifiedApplicableVersion : Prop)
    (section232Person coveredTransfer excludedUnderSection123Point1 waiverGranted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (section232Person ∧ coveredTransfer ∧ ¬ excludedUnderSection123Point1 ∧ ¬ waiverGranted)

/-- M-13.1, s. 232.1. -/
def approvedRestorationPlanDuty (verifiedApplicableVersion : Prop)
    (section232Person submittedPlan performsApprovedWorkAndFollowup : Prop) : Prop :=
  verifiedApplicableVersion ∧ (section232Person → submittedPlan ∧ performsApprovedWorkAndFollowup)

/-- M-13.1, s. 232.2. -/
def preActivityPlanApprovalDuty (verifiedApplicableVersion : Prop)
    (section232Person miningLeaseApplicant ministerApprovedBeforeActivity : Prop) : Prop :=
  verifiedApplicableVersion ∧ (section232Person ∧ ¬ miningLeaseApplicant → ministerApprovedBeforeActivity)

/-- M-13.1, s. 232.3. -/
def planBaselineContents (verifiedApplicableVersion : Prop)
    (meetsRegulatoryStandards describesRestorationWork cessationConditionsAndPhases followupCommitments assessesExpectedWorkAndFollowupCosts : Prop) : Prop :=
  verifiedApplicableVersion ∧ (meetsRegulatoryStandards ∧ describesRestorationWork ∧ cessationConditionsAndPhases ∧ followupCommitments ∧ assessesExpectedWorkAndFollowupCosts)

/-- M-13.1, s. 232.4. -/
def restorationGuaranteeDuty (verifiedApplicableVersion : Prop)
    (section232Person guaranteeProvidedAndMaintained coversExpectedWorkAndFollowupCosts : Prop) : Prop :=
  verifiedApplicableVersion ∧ (section232Person → guaranteeProvidedAndMaintained ∧ coversExpectedWorkAndFollowupCosts)

/-- M-13.1, s. 232.5. -/
def favourableEnvironmentalOpinionForPlan (verifiedApplicableVersion : Prop)
    (planApproved favourableEnvironmentalOpinionObtained : Prop) : Prop :=
  verifiedApplicableVersion ∧ (planApproved → favourableEnvironmentalOpinionObtained)

/-- M-13.1, s. 232.6. -/
def ministerRequestedPlanRevisionDuty (verifiedApplicableVersion : Prop)
    (approvedPlan revisionRequested revisedPlanSubmittedForApproval : Prop) : Prop :=
  verifiedApplicableVersion ∧ (approvedPlan ∧ revisionRequested → revisedPlanSubmittedForApproval)

/-- M-13.1, s. 232.7. -/
def increasedGuaranteeDuty (verifiedApplicableVersion : Prop)
    (coveredPerson guaranteeIncreased extraGuaranteeWithinFixedTime : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredPerson ∧ guaranteeIncreased → extraGuaranteeWithinFixedTime)

/-- M-13.1, s. 232.7.1. -/
def restorationExtensionCap (verifiedApplicableVersion : Prop)
    (firstExtension : Bool) (extensionYears : Nat) : Prop :=
  verifiedApplicableVersion ∧ (extensionYears ≤ if firstExtension then 3 else 1)

/-- M-13.1, s. 232.8. -/
def ministerialSubstitutionAtExpenseGate (verifiedApplicableVersion : Prop)
    (validMinisterialOrder noncomplianceWithinFixedTime : Prop) : Prop :=
  verifiedApplicableVersion ∧ (validMinisterialOrder ∧ noncomplianceWithinFixedTime)

/-- M-13.1, s. 232.9. -/
def miningDebtCreatesStateHypothec (verifiedApplicableVersion : Prop)
    (listedSectionDebtOwing legalHypothecOnAllDebtorProperty : Prop) : Prop :=
  verifiedApplicableVersion ∧ (listedSectionDebtOwing → legalHypothecOnAllDebtorProperty)

/-- M-13.1, s. 232.10. -/
def ministerSatisfactionDeclarationGate (verifiedApplicableVersion : Prop)
    (workConformsInMinisterOpinion noWorkSumDue favourableEnvironmentalOpinion : Prop) : Prop :=
  verifiedApplicableVersion ∧ (workConformsInMinisterOpinion ∧ noWorkSumDue ∧ favourableEnvironmentalOpinion)

/-- M-13.1, s. 232.10.1. -/
def thirdPartyReleaseCertificateDuty (verifiedApplicableVersion : Prop)
    (ministerAgreesToAssumption releasesPerson issuesCertificate : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerAgreesToAssumption ∧ releasesPerson → issuesCertificate)

/-- M-13.1, s. 232.10.2. -/
def restorationGuaranteeReturnStages (verifiedApplicableVersion : Prop)
    (ministerSatisfied workPortionReturned followupEnded remainderReturned : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((ministerSatisfied → workPortionReturned) ∧ (followupEnded → remainderReturned))

/-- M-13.1, s. 232.10.3. -/
def stateLandFollowupCompensationGate (verifiedApplicableVersion : Prop)
    (section232Person prescribedByRegulation followupOnStateLandAtPlanEnd : Prop) : Prop :=
  verifiedApplicableVersion ∧ (section232Person ∧ prescribedByRegulation ∧ followupOnStateLandAtPlanEnd)

/-- M-13.1, s. 232.11. -/
def historicalTailingsOrderGate (verifiedApplicableVersion : Prop)
    (coveredWorkDate : Nat) (coveredWork outsideSection232 relevantLandAffectedByOwnTailings requiredConsentSatisfied : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredWorkDate < 19950309 ∧ coveredWork ∧ outsideSection232 ∧ relevantLandAffectedByOwnTailings ∧ requiredConsentSatisfied)

/-- M-13.1, s. 232.12. -/
def environmentQualityActPreserved (verifiedApplicableVersion : Prop)
    (restrictsEnvironmentQualityActUnderListedMiningProvisions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (¬ restrictsEnvironmentQualityActUnderListedMiningProvisions)

/-- M-13.1, s. 233. -/
def writtenPermissionForInterferenceDuty (verifiedApplicableVersion : Prop)
    (interferenceWithCoveredFacility writtenPermissionFromMineOwner writtenPermissionFromMinister : Prop) : Prop :=
  verifiedApplicableVersion ∧ (interferenceWithCoveredFacility → writtenPermissionFromMineOwner ∧ writtenPermissionFromMinister)

/-- M-13.1, s. 233.1. -/
def restorationWorkerEntryGate (verifiedApplicableVersion : Prop)
    (ministerAuthorizedWorker reasonableTime regulatedActivitySite : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerAuthorizedWorker ∧ reasonableTime ∧ regulatedActivitySite)

/-- M-13.1, s. 234. -/
def noncompliantOperatorSuspensionGate (verifiedApplicableVersion : Prop)
    (operatorFailedMinisterialRequirement : Prop) : Prop :=
  verifiedApplicableVersion ∧ (operatorFailedMinisterialRequirement)

/-- M-13.1, s. 235. -/
def residentialImmovableRelocationBar (verifiedApplicableVersion : Prop)
    (moveOrDemolishResidentialImmovable miningLeaseIssued : Prop) : Prop :=
  verifiedApplicableVersion ∧ (moveOrDemolishResidentialImmovable → miningLeaseIssued)

/-- M-13.1, s. 239. -/
def publicLandDispositionPurposeGate (verifiedApplicableVersion : Prop)
    (miningRightHolderOrMineralOwner coveredMiningFacilityPurpose stateLandActCompliance : Prop) : Prop :=
  verifiedApplicableVersion ∧ (miningRightHolderOrMineralOwner ∧ coveredMiningFacilityPurpose ∧ stateLandActCompliance)

/-- M-13.1, s. 240. -/
def mineralProcessingSiteApprovalDuty (verifiedApplicableVersion : Prop)
    (coveredProcessingSite priorApprovalByMinister : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredProcessingSite → priorApprovalByMinister)

/-- M-13.1, s. 241. -/
def tailingsStorageSiteApprovalDuty (verifiedApplicableVersion : Prop)
    (coveredTailingsSite priorApproval prescribedDocumentsSent : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredTailingsSite → priorApproval ∧ prescribedDocumentsSent)

/-- M-13.1, s. 242. -/
def miningRoadWorkAuthorizationGate (verifiedApplicableVersion : Prop)
    (governmentAuthorized facilitatesMining privateLand neededPropertyAcquired : Prop) : Prop :=
  verifiedApplicableVersion ∧ (governmentAuthorized ∧ facilitatesMining ∧ (privateLand → neededPropertyAcquired))

/-- M-13.1, s. 243. -/
def miningRoadTimeScope (verifiedApplicableVersion : Prop)
    (coveredInfrastructure laidOut closed : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredInfrastructure ∧ laidOut ∧ ¬ closed)

/-- M-13.1, s. 244. -/
def forestryRightHolderMiningRoadNoticeDuty (verifiedApplicableVersion : Prop)
    (plannedRouteOverlapsForestryRight ministerInformedHolder : Prop) : Prop :=
  verifiedApplicableVersion ∧ (plannedRouteOverlapsForestryRight → ministerInformedHolder)

/-- M-13.1, s. 245. -/
def privateLandMaterialsAcquisitionDuty (verifiedApplicableVersion : Prop)
    (takingCoveredMaterialsOnPrivateLand acquiredLandOrTemporaryRightOfWay : Prop) : Prop :=
  verifiedApplicableVersion ∧ (takingCoveredMaterialsOnPrivateLand → acquiredLandOrTemporaryRightOfWay)

/-- M-13.1, s. 246. -/
def miningRoadTrafficRegulationPower (verifiedApplicableVersion : Prop)
    (regulationAppliesHighwayTrafficOrSafetyRulesToMiningRoad : Prop) : Prop :=
  verifiedApplicableVersion ∧ (regulationAppliesHighwayTrafficOrSafetyRulesToMiningRoad)

/-- M-13.1, s. 247. -/
def miningRoadChangeAuthorizationDuty (verifiedApplicableVersion : Prop)
    (ministerClosesRelocatesOrDeclassifiesMiningRoad governmentAuthorized : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerClosesRelocatesOrDeclassifiesMiningRoad → governmentAuthorized)

/-- M-13.1, s. 250. -/
def miningRoadFaultActionBar (verifiedApplicableVersion : Prop)
    (roadUser claimsDamagesForFaultyConstructionImprovementOrMaintenance actionBarred : Prop) : Prop :=
  verifiedApplicableVersion ∧ (roadUser ∧ claimsDamagesForFaultyConstructionImprovementOrMaintenance → actionBarred)

/-- M-13.1, s. 251. -/
def miningInspectorAccessGate (verifiedApplicableVersion : Prop)
    (ministerAuthorizedInspector regulatedActivityPlace : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerAuthorizedInspector ∧ regulatedActivityPlace)

end QuebecLaw.MiningAct.Provisions262To348
