namespace QuebecLaw.TerritorialVitality.Provisions001To026

/-- O-1.3, s. 1. -/
def territorialVitalityActPurpose (verifiedEditionApplicability : Prop) (contributesToTerritorialOccupancyAndVitality : Prop) : Prop :=
  verifiedEditionApplicability ∧ (contributesToTerritorialOccupancyAndVitality)

/-- O-1.3, s. 2. -/
def territorialVitalityMeasuresPurpose
    (verifiedEditionApplicability : Prop) (improvesGovernmentalEfficiencyAndCoherence administrationAccountableThroughMonitoringAndReporting : Prop) : Prop :=
  verifiedEditionApplicability ∧ (improvesGovernmentalEfficiencyAndCoherence ∧
    administrationAccountableThroughMonitoringAndReporting)

/-- O-1.3, s. 3. -/
def territorialVitalityDefinitionApplies
    (verifiedEditionApplicability : Prop) (developsTerritoryPotential consistentWithSustainableDevelopment supportedByCommitmentAndActionOfCoveredActors : Prop) : Prop :=
  verifiedEditionApplicability ∧ (developsTerritoryPotential ∧
    consistentWithSustainableDevelopment ∧ supportedByCommitmentAndActionOfCoveredActors)

/-- O-1.3, s. 4. -/
def actorWithinTerritorialVitalityAdministration
    (verifiedEditionApplicability : Prop) (contextIndicatesDifferentMeaning treasuryBoardSecretariat governmentDepartment excludedDepartment enumeratedAgencyOrEnterprise otherAgencyGovernmentDesignated subjectToAuditorGeneralAct : Prop) : Prop :=
  verifiedEditionApplicability ∧ (¬ contextIndicatesDifferentMeaning ∧
    (treasuryBoardSecretariat ∨ (governmentDepartment ∧ ¬ excludedDepartment) ∨ enumeratedAgencyOrEnterprise ∨ (otherAgencyGovernmentDesignated ∧ subjectToAuditorGeneralAct)))

/-- O-1.3, s. 5. -/
def territorialVitalityRevisionCoreContentCompliant
    (verifiedEditionApplicability : Prop) (administrationObjectivesSpecified decentralizationDelegationAndRegionalizationObjectivesSpecified governingPrinciplesStated : Prop) : Prop :=
  verifiedEditionApplicability ∧ (administrationObjectivesSpecified ∧
    decentralizationDelegationAndRegionalizationObjectivesSpecified ∧ governingPrinciplesStated)

/-- O-1.3, s. 6. -/
def ordinaryTerritorialStrategyRevisionScheduleCompliant
    (verifiedEditionApplicability : Prop) (consulted : Prop) (revisionIntervalYears deferralYears : Nat) (governmentDeferredRevision : Prop) : Prop :=
  verifiedEditionApplicability ∧ (consulted ∧
    deferralYears ≤ 2 ∧ revisionIntervalYears = 5 + deferralYears ∧ (0 < deferralYears → governmentDeferredRevision))

/-- O-1.3, s. 7. -/
def territorialStrategyRevisionPublicationAndTablingSatisfied
    (verifiedEditionApplicability : Prop) (revisionPublishedAndAccessibleUnderGovernmentTerms ministerTabledBeforeAssembly : Prop) : Prop :=
  verifiedEditionApplicability ∧ (revisionPublishedAndAccessibleUnderGovernmentTerms ∧ ministerTabledBeforeAssembly)

/-- O-1.3, s. 8. -/
def revisedStrategyIndicatorsSubmittedTimely
    (verifiedEditionApplicability : Prop) (consulted recommendedIndicatorListSubmitted : Prop) (byOneYearAfterEndOfAdoptionYear : Prop) : Prop :=
  verifiedEditionApplicability ∧ (consulted ∧ recommendedIndicatorListSubmitted ∧ byOneYearAfterEndOfAdoptionYear)

/-- O-1.3, s. 9. -/
def administrationStrategyContributionPlanDisclosureSatisfied
    (verifiedEditionApplicability : Prop) (coveredAdministrationEntity withinMultiYearPlanning jurisdictionAndStrategyPrinciplesRespected contributionPresentedAndPublic : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredAdministrationEntity → (withinMultiYearPlanning ∧
    jurisdictionAndStrategyPrinciplesRespected ∧ contributionPresentedAndPublic))

/-- O-1.3, s. 10. -/
def governmentContributionPlanningSpecificationAvailable
    (verifiedEditionApplicability : Prop) (conditionsProceduresOrPlanningDirectiveForSection9 : Prop) : Prop :=
  verifiedEditionApplicability ∧ (conditionsProceduresOrPlanningDirectiveForSection9)

/-- O-1.3, s. 11. -/
def regionalMinisterMetropolitanTableParticipationRequired
    (verifiedEditionApplicability : Prop) (ministerResponsibleForAdministrativeRegion regionAtLeastPartlyInMontrealOrQuebecMetropolitanCommunity : Prop) : Prop :=
  verifiedEditionApplicability ∧ (ministerResponsibleForAdministrativeRegion ∧
    regionAtLeastPartlyInMontrealOrQuebecMetropolitanCommunity)

/-- O-1.3, s. 12. -/
def regionalConferenceChairSupportDuty
    (verifiedEditionApplicability : Prop) (chairOfRegionalConference supportingMinisterForCorrespondingRegion : Prop) : Prop :=
  verifiedEditionApplicability ∧ (chairOfRegionalConference ∧ supportingMinisterForCorrespondingRegion)

/-- O-1.3, s. 13. -/
def municipalOfficerStrategyDutyWithinScope
    (verifiedEditionApplicability : Prop) (electedMunicipalOfficerOnCouncil municipalBodyWithinAccessActDefinition withinBodyJurisdiction : Prop) : Prop :=
  verifiedEditionApplicability ∧ (electedMunicipalOfficerOnCouncil ∧
    municipalBodyWithinAccessActDefinition ∧ withinBodyJurisdiction)

/-- O-1.3, s. 14. -/
def annualManagementReportStrategyResultsSatisfied
    (verifiedEditionApplicability : Prop) (subjectToSection9 reportsResultsAgainstPlanningAndGovernmentIndicators : Prop) : Prop :=
  verifiedEditionApplicability ∧ (subjectToSection9 → reportsResultsAgainstPlanningAndGovernmentIndicators)

/-- O-1.3, s. 15. -/
def strategyImplementationReportPublicAndTabledTimely
    (verifiedEditionApplicability : Prop) (madePublicByMinister tabledInAssembly : Prop) (daysSinceApplicableOrdinaryOrResumptionTrigger : Nat) : Prop :=
  verifiedEditionApplicability ∧ (madePublicByMinister ∧ tabledInAssembly ∧ daysSinceApplicableOrdinaryOrResumptionTrigger ≤ 30)

/-- O-1.3, s. 16. -/
def ministerTerritorialStrategyCoordinationDutySatisfied
    (verifiedEditionApplicability : Prop) (coordinatedIndicatorAndRevisionWork recommendedGovernmentAdoption coordinatedImplementationReport : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coordinatedIndicatorAndRevisionWork ∧
    recommendedGovernmentAdoption ∧ coordinatedImplementationReport)

/-- O-1.3, s. 20. -/
def recognizedRegionalAdministrativeConferenceDeemedEstablished
    (verifiedEditionApplicability : Prop) (recognizedUnderOrder1072000 : Prop) : Prop :=
  verifiedEditionApplicability ∧ (recognizedUnderOrder1072000)

/-- O-1.3, s. 21. -/
def priorRegionalConferenceResponsibilitiesContinue
    (verifiedEditionApplicability : Prop) (determinedUnderOrder1072000 governmentSpecifiedNewResponsibilitiesUnderM221Section21411 : Prop) : Prop :=
  verifiedEditionApplicability ∧ (determinedUnderOrder1072000 ∧ ¬ governmentSpecifiedNewResponsibilitiesUnderM221Section21411)

/-- O-1.3, s. 22. -/
def initialTerritorialStrategyContributionComplianceTimely
    (verifiedEditionApplicability : Prop) (subjectToSection9 firstComplianceAchieved : Prop) (complianceDate : Nat) : Prop :=
  verifiedEditionApplicability ∧ (subjectToSection9 ∧ firstComplianceAchieved ∧ complianceDate ≤ 20130331)

/-- O-1.3, s. 23. -/
def territorialVitalityActAdministeringMinister
    (verifiedEditionApplicability : Prop) (ministerOfMunicipalAffairsRegionsAndLandOccupancy : Prop) : Prop :=
  verifiedEditionApplicability ∧ (ministerOfMunicipalAffairsRegionsAndLandOccupancy)

/-- O-1.3, s. 24. -/
def initialTerritorialIndicatorsSubmissionTimely
    (verifiedEditionApplicability : Prop) (recommendedIndicatorListSubmitted : Prop) (submissionDate : Nat) : Prop :=
  verifiedEditionApplicability ∧ (recommendedIndicatorListSubmitted ∧ submissionDate ≤ 20130103)

end QuebecLaw.TerritorialVitality.Provisions001To026
