namespace QuebecLaw.NaturalGasStorageAndPipelines.Provisions102To151

/-- S-34.1 s. 95. Plan and prescribed closure work duties. -/
def storagePermanentClosureAuthorizationDutyComplies (permanentClosureAuthorizationHolder
    planAndRegulationWorkPerformed : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (permanentClosureAuthorizationHolder →
    planAndRegulationWorkPerformed)

/-- S-34.1 s. 96. Permanent duties after deeming. -/
def storageTemporaryClosureDeemedPermanentDutyComplies (temporaryAuthorizationHolder
    closureDeemedPermanentUnder92 planAndRegulationWorkPerformed : Prop) (verifiedArchivedVersionApplies
    : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ ((temporaryAuthorizationHolder ∧ closureDeemedPermanentUnder92) →
    planAndRegulationWorkPerformed)

/-- S-34.1 s. 97. Closure deadline. -/
def storageWellClosureBeforeExpiryComplies (licenceHolder closedWellBeforeLicenceExpiry : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (licenceHolder → closedWellBeforeLicenceExpiry)

/-- S-34.1 s. 98. Thirty-day registration. -/
def storageWellClosureDeclarationRegisteredTimely (daysAfterPermanentClosure : Nat)
    (declarationEnteredInRequiredLandRegisters : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (daysAfterPermanentClosure ≤ 30 ∧
    declarationEnteredInRequiredLandRegisters)

/-- S-34.1 s. 99. Facility protection. -/
def storageClosureFacilityInterferenceProhibited (movesDisturbsOrDamagesFacility
    requiredWrittenAuthorizationsObtained : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (movesDisturbsOrDamagesFacility ∧ ¬
    requiredWrittenAuthorizationsObtained)

/-- S-34.1 s. 100. Ninety-day report. -/
def storageActivityReportTimely (daysAfterActivityEnded : Nat)
    (coveredAuthorizationHolderOrPrescribedSurveyLicensee reportedToMinister : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredAuthorizationHolderOrPrescribedSurveyLicensee ∧
    reportedToMinister ∧ daysAfterActivityEnded ≤ 90)

/-- S-34.1 s. 101. Approval submission trigger. -/
def storageDrillingApplicantClosurePlanDutyComplies (storageHolderApplyingForDrillingAuthorization
    submittedClosureRestorationPlanForMinisterApproval : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (storageHolderApplyingForDrillingAuthorization →
    submittedClosureRestorationPlanForMinisterApproval)

/-- S-34.1 s. 102. Prescribed information. -/
def storageClosurePlanInformationComplies (containsInformationPrescribedByGovernment : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (containsInformationPrescribedByGovernment)

/-- S-34.1 s. 103. Financial guarantee amount, submission and conditions. -/
def storageClosureGuaranteeFurnishedCompliantly (submittedWithPlan toMinister
    coversAnticipatedRequiredWorkCost compliesWithPrescribedTerms : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (submittedWithPlan ∧ toMinister ∧ coversAnticipatedRequiredWorkCost ∧
    compliesWithPrescribedTerms)

/-- S-34.1 s. 104. Demand authority. -/
def storageClosureAdditionalInformationDemandPermitted (ministerConsidersMaterialNecessaryToApprovePlan
    : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (ministerConsidersMaterialNecessaryToApprovePlan)

/-- S-34.1 s. 105. Prior opinion. -/
def storageClosurePlanApprovalPrerequisiteMet (favourableEnvironmentMinisterOpinion : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (favourableEnvironmentMinisterOpinion)

/-- S-34.1 s. 106. Registration duty following approval. -/
def storageApprovedClosurePlanRegistrationDutyComplies (ministerApproved
    ministerRegisteredInPublicStorageAndPipelineRightsRegister : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (ministerApproved →
    ministerRegisteredInPublicStorageAndPipelineRightsRegister)

/-- S-34.1 s. 107. Exemption from seizure. -/
def storageClosureGuaranteeExemptFromSeizure (propertyOrMoneyServesAsGuarantee : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (propertyOrMoneyServesAsGuarantee)

/-- S-34.1 s. 108. Revision triggers. -/
def storageClosurePlanRevisionSubmissionRequired (drillingAuthorizationHolder
    changedActivitiesWarrantRevision ministerRequiresRevision : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (drillingAuthorizationHolder ∧ (changedActivitiesWarrantRevision ∨
    ministerRequiresRevision))

/-- S-34.1 s. 109. Additional guarantee trigger. -/
def storageClosureAdditionalGuaranteeRequestPermitted
    (ministerConsidersCurrentGuaranteeInsufficientAgainstForeseeableCosts : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧
    (ministerConsidersCurrentGuaranteeInsufficientAgainstForeseeableCosts)

/-- S-34.1 s. 110. Separate caps for individual extensions, measured in whole months. -/
def storageClosureWorkExtensionDurationComplies (extensionMonths : Nat) (firstExtension ministerGranted
    : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (ministerGranted ∧ (firstExtension → extensionMonths ≤ 6) ∧ (¬
    firstExtension → extensionMonths ≤ 12))

/-- S-34.1 s. 111. Ministerial performance after noncompliance. -/
def storageClosureMinisterialPerformanceAtHolderExpenseAvailable
    (failedToComplyWithOrderForPlanObligation : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (failedToComplyWithOrderForPlanObligation)

/-- S-34.1 s. 112. Discretionary release and assumption gate. -/
def storageClosureObligationReleaseAvailable (storageLicenceHolder
    ministerAgreesThirdPersonAssumesSpecifiedObligations : Prop) (verifiedArchivedVersionApplies : Prop)
    : Prop :=
  verifiedArchivedVersionApplies ∧ (storageLicenceHolder ∧
    ministerAgreesThirdPersonAssumesSpecifiedObligations)

/-- S-34.1 s. 113. Certified completion report. -/
def storageClosureCompletionReportComplies (sentToMinisterUponPlanWorkCompletion
    signedByQualifiedProfessional attestsApplicableWorkPerformedInAccordanceWithPlan : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (sentToMinisterUponPlanWorkCompletion ∧ signedByQualifiedProfessional
    ∧ attestsApplicableWorkPerformedInAccordanceWithPlan)

/-- S-34.1 s. 114. Satisfaction and return of guarantee prerequisites. -/
def storageClosureDeclarationAndGuaranteeReturnCore
    (ministerSatisfiedWorkCompliesWithPlanAsModifiedBy93Point1 noSumOwing
    ministerSatisfiedNoEnvironmentalOrHealthSafetyRisk favourableEnvironmentMinisterOpinion
    receivedSection113Certificate : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (ministerSatisfiedWorkCompliesWithPlanAsModifiedBy93Point1 ∧
    noSumOwing ∧ ministerSatisfiedNoEnvironmentalOrHealthSafetyRisk ∧
    favourableEnvironmentMinisterOpinion ∧ receivedSection113Certificate)

/-- S-34.1 s. 115. Preservation of Environment Quality Act application. -/
def storageClosureSectionsDoNotRestrictEnvironmentalAct (invokedSections101To112
    environmentalActApplication : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (invokedSections101To112 ∧ environmentalActApplication)

/-- S-34.1 s. 116. Authorization requirement. -/
def pipelineConstructionOrUseWithoutAuthorizationProhibited (buildsOrUsesPipeline
    holdsRelevantAuthorization : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (buildsOrUsesPipeline ∧ ¬ holdsRelevantAuthorization)

/-- S-34.1 s. 117. Regulatory transfer gate. -/
def pipelineAuthorizationTransferCore (inPrescribedTransferCase prescribedConditionsMet : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (inPrescribedTransferCase ∧ prescribedConditionsMet)

/-- S-34.1 s. 121. Conditions, fee and prior environmental approval. -/
def pipelineAuthorizationGrantPrerequisitesMet (regulatoryConditionsMet prescribedFeePaid
    requiredEnvironmentalAuthorizationIssued : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (regulatoryConditionsMet ∧ prescribedFeePaid ∧
    requiredEnvironmentalAuthorizationIssued)

/-- S-34.1 s. 122. Required inclusion of lawful agreed conditions. -/
def pipelineAuthorizationConditionsCore (includedAgreedConditionsConsistentWithActAndRegulations : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (includedAgreedConditionsConsistentWithActAndRegulations)

/-- S-34.1 s. 123. Renewal subject to prescribed term and conditions. -/
def pipelineAuthorizationRenewalCore (renewalTermAndConditionsComplyWithRegulation : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (renewalTermAndConditionsComplyWithRegulation)

/-- S-34.1 s. 124. Thirty-day prescribed written notice to owner or lessee and municipal recipients when
    applicable. -/
def pipelineAuthorizationNoticeComplies (daysAfterRegistration : Nat) (privateOrStateLeasedLand
    writtenNoticeToAllRequiredRecipients prescribedMethod : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (privateOrStateLeasedLand → daysAfterRegistration ≤ 30 ∧
    writtenNoticeToAllRequiredRecipients ∧ prescribedMethod)

/-- S-34.1 s. 125. Power to modify. -/
def pipelineAuthorizationConditionModificationAvailable
    (ministerConsidersModificationNecessaryForSafetyAndEnvironmentalProtection : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧
    (ministerConsidersModificationNecessaryForSafetyAndEnvironmentalProtection)

/-- S-34.1 s. 126. Immediate restoration duty. -/
def pipelineConstructionRestorationDutyComplies (holderCompletedConstruction
    promptlyRestoredAffectedLandToFormerCondition meetsOtherPrescribedConditions : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (holderCompletedConstruction →
    promptlyRestoredAffectedLandToFormerCondition ∧ meetsOtherPrescribedConditions)

/-- S-34.1 s. 127. Prevention and monitoring duty. -/
def pipelineLeakProtectionDutyComplies (holderPreventedAndMonitoredLeakageRisk : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (holderPreventedAndMonitoredLeakageRisk)

/-- S-34.1 s. 128. Capped no-fault recovery and government standing. -/
def storagePipelineStrictReparationClaimCore (claim statutoryPerEventCap : Nat) (coveredHolder
    injuryFromCoveredActivities publicNonUseLoss claimantIsGovernment : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredHolder ∧ injuryFromCoveredActivities ∧ claim ≤
    statutoryPerEventCap ∧ (publicNonUseLoss → claimantIsGovernment))

/-- S-34.1 s. 129. Fault claims unaffected by section 128. -/
def storagePipelineFaultClaimsPreserved (againstCoveredHolder
    forFaultAttributedToHolderOrEmployeeOrSubcontractor : Prop) (verifiedArchivedVersionApplies : Prop)
    : Prop :=
  verifiedArchivedVersionApplies ∧ (againstCoveredHolder ∧
    forFaultAttributedToHolderOrEmployeeOrSubcontractor)

/-- S-34.1 s. 130. Remedial order gate. -/
def storagePipelineHazardRemedialOrderAvailable (specifiedReleaseFromWellOrPipeline posesStatutoryRisk
    addressedToPersonInCharge : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (specifiedReleaseFromWellOrPipeline ∧ posesStatutoryRisk ∧
    addressedToPersonInCharge)

/-- S-34.1 s. 131. Ministerial performance at expense after noncompliance. -/
def storagePipelineProtectiveMeasurePerformanceAtExpenseAvailable (holderOrPersonInCharge
    failedToComplyWithProtectiveOrSafetyMeasure : Prop) (verifiedArchivedVersionApplies : Prop) : Prop
    :=
  verifiedArchivedVersionApplies ∧ (holderOrPersonInCharge ∧
    failedToComplyWithProtectiveOrSafetyMeasure)

/-- S-34.1 s. 132. Legal management duty. -/
def storageReservoirManagementDutyComplies (storageLicenceHolder
    optimalManagementUsingRecognizedBestPractices : Prop) (verifiedArchivedVersionApplies : Prop) : Prop
    :=
  verifiedArchivedVersionApplies ∧ (storageLicenceHolder →
    optimalManagementUsingRecognizedBestPractices)

/-- S-34.1 s. 133. Purpose-limited lawful access. -/
def storagePipelineAuthorizedRemedialAccessCore (ministerAuthorizedProtectiveClosureOrRestorationWork
    reasonableTime coveredPlace entryForAuthorizedWork : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (ministerAuthorizedProtectiveClosureOrRestorationWork ∧
    reasonableTime ∧ coveredPlace ∧ entryForAuthorizedWork)

/-- S-34.1 s. 134. Removal deadline in whole months and extension. -/
def storageLicencePropertyRemovalComplies (monthsAfterTitleEnds : Nat) (removedAllCoveredProperty
    effectiveMinisterialExtension : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (removedAllCoveredProperty ∧ (monthsAfterTitleEnds ≤ 12 ∨
    effectiveMinisterialExtension))

/-- S-34.1 s. 135. Legal hypothec on all debtor property after covered amounts become payable. -/
def storagePipelineStateLegalHypothecArises (sumOwedToStateUnder111_130_131_134 : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (sumOwedToStateUnder111_130_131_134)

/-- S-34.1 s. 136. Forestry Act requirements prevail in exceptional forest ecosystem. -/
def storageLicenceExceptionalForestTimberRuleApplies (licenceHolder
    timberActivityWithinClassifiedExceptionalForest : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (licenceHolder ∧ timberActivityWithinClassifiedExceptionalForest)

/-- S-34.1 s. 137. Scaling and payment cross-references. -/
def storageLicenceAuthorizedTimberDutiesComply (authorizationUnder136 scaledAccordingToForestryAct70
    paidEquivalentForestPermitDuties : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (authorizationUnder136 → scaledAccordingToForestryAct70 ∧
    paidEquivalentForestPermitDuties)

/-- S-34.1 s. 138. Transport Minister authority. -/
def storageRelatedRoadAuthorizationCore (transportMinisterActs governmentAuthorized
    facilitatesGasStorageWorkOrActivity : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (transportMinisterActs ∧ governmentAuthorized ∧
    facilitatesGasStorageWorkOrActivity)

/-- S-34.1 s. 139. Triennial publication starting April 1, 2018. -/
def unownedOrAbandonedWellReportPublicationComplies (withinTriennialDeadline
    publishedOnDepartmentWebsite concernsIdentifiedUnownedOrAbandonedWells : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (withinTriennialDeadline ∧ publishedOnDepartmentWebsite ∧
    concernsIdentifiedUnownedOrAbandonedWells)

/-- S-34.1 s. 140. Five-year survey information rule. -/
def storageLicenceSurveyInformationBecomesPublic (yearsAfterWorkCompleted : Nat)
    (coveredGeophysicalOrGeochemicalSurveyInformationSentToMinister : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredGeophysicalOrGeochemicalSurveyInformationSentToMinister ∧ 5 ≤
    yearsAfterWorkCompleted)

/-- S-34.1 s. 142. Reservation or withdrawal power. -/
def storageLandReservationOrderCore (landContainsUndergroundReservoir
    ministerConsidersNecessaryForPublicInterest madeByOrder : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (landContainsUndergroundReservoir ∧
    ministerConsidersNecessaryForPublicInterest ∧ madeByOrder)

/-- S-34.1 s. 143. Publication or later specified date. -/
def storagePipelineMinisterDelegationEffectiveDate (gazettePublicationDate effectiveDate : Nat)
    (specifiedLaterDate : Option Nat) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (effectiveDate = max gazettePublicationDate (specifiedLaterDate.getD
    gazettePublicationDate))

/-- S-34.1 s. 144. Four discretionary grounds. -/
def storageLicenceTermSuspensionGround (licenceValidityContested preventedFromAuthorizedWork
    renewalOrSurrenderDecisionPending publicUtilityUse : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (licenceValidityContested ∨ preventedFromAuthorizedWork ∨
    renewalOrSurrenderDecisionPending ∨ publicUtilityUse)

end QuebecLaw.NaturalGasStorageAndPipelines.Provisions102To151
