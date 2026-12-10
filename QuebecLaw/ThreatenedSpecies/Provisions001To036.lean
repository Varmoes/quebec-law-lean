namespace QuebecLaw.ThreatenedSpecies.Provisions001To036

/-- E-12.01, s. 1. -/
def threatenedSpeciesActScope (designatedUnderAct livingInQuebec importedIntoQuebec : Prop) : Prop :=
  designatedUnderAct ∧ (livingInQuebec ∨ importedIntoQuebec)

/-- E-12.01, s. 2. -/
def speciesDefinitionDeeming
    (subspecies geographicallyIsolatedPopulation strainOrVariety : Prop) : Prop :=
  subspecies ∨ geographicallyIsolatedPopulation ∨ strainOrVariety

/-- E-12.01, s. 3. -/
def stateIsBoundByAct (government orStateMandataryDepartmentOrAgency : Prop) : Prop :=
  government ∨ orStateMandataryDepartmentOrAgency

/-- E-12.01, s. 4. -/
def actAppliesSubjectToJamesBayRights (coveredByJamesBayHuntingAndFishingRightsAct : Prop) : Prop :=
  coveredByJamesBayHuntingAndFishingRightsAct

/-- E-12.01, s. 5. -/
def wildlifeGovernedByWildlifeConservationAct
    (designatedThreatenedOrVulnerableWildlifeOrHabitat : Prop) : Prop :=
  designatedThreatenedOrVulnerableWildlifeOrHabitat

/-- E-12.01, s. 6. -/
def ministerMustProposeProtectionPolicy
    (policyForDesignatedOrLikelyToBeDesignatedSpecies : Prop) : Prop :=
  policyForDesignatedOrLikelyToBeDesignatedSpecies

/-- E-12.01, s. 7. -/
def ministersMayArrangeProtectionActivities
    (withinRespectiveMinisterialResponsibilities coveredProtectionOrManagementPurpose : Prop) : Prop :=
  withinRespectiveMinisterialResponsibilities ∧ coveredProtectionOrManagementPurpose

/-- E-12.01, s. 8. -/
def plantProtectionMinisterialPowerScope
    (forProtectionOrManagement ofDesignatedOrLikelyDesignatedPlantSpecies : Prop) : Prop :=
  forProtectionOrManagement ∧ ofDesignatedOrLikelyDesignatedPlantSpecies

/-- E-12.01, s. 8.1. -/
def plantConservationProgramGate
    (concernedMinistersConsulted promotesCoveredPlantConservationOrManagement : Prop) : Prop :=
  concernedMinistersConsulted ∧ promotesCoveredPlantConservationOrManagement

/-- E-12.01, s. 8.2. -/
def plantProgramDelegationGate
    (agreementUnderSectionEightTwo qualifyingConservationOrManagementOrganization : Prop) : Prop :=
  agreementUnderSectionEightTwo ∧ qualifyingConservationOrManagementOrganization

/-- E-12.01, s. 9. -/
def potentialDesignationListOrderGate
    (jointMinisterialOrder concernsSpeciesLikelyToBeDesignated : Prop) : Prop :=
  jointMinisterialOrder ∧ concernsSpeciesLikelyToBeDesignated

/-- E-12.01, s. 10. -/
def speciesDesignationRegulationGate
    (jointRecommendation consultedOtherSpecifiedMinisters governmentRegulation : Prop) : Prop :=
  jointRecommendation ∧ consultedOtherSpecifiedMinisters ∧ governmentRegulation

/-- E-12.01, s. 11. -/
def wildlifeHabitatChartPreparationDue (governmentDeterminesChartRequired : Prop) : Prop :=
  governmentDeterminesChartRequired

/-- E-12.01, s. 12. -/
def plantHabitatChartPreparationDue (governmentDeterminesPlantHabitatChartRequired : Prop) : Prop :=
  governmentDeterminesPlantHabitatChartRequired

/-- E-12.01, s. 13. -/
def plantHabitatChartCommencementTiming
    (daysAfterNoticePublication : Nat) (laterStatedDays : Option Nat) : Prop :=
  daysAfterNoticePublication = laterStatedDays.getD 15 ∧
    (∀ later, laterStatedDays = some later → 15 < later)

/-- E-12.01, s. 14. -/
def plantHabitatChartCopyDue (personRequestsPreparedChart : Prop) : Prop :=
  personRequestsPreparedChart

/-- E-12.01, s. 15. -/
def plantHabitatChartCopyTransmissionToWildlifeMinisterDue (plantHabitatChartPrepared : Prop) : Prop :=
  plantHabitatChartPrepared

/-- E-12.01, s. 16. -/
def protectedPlantConductProhibited
    (conductWithinPlantSpecimenProhibition : Prop) (regulatoryException statutoryAuthorization educationalScientificOrManagementAuthorization disasterException sectionEightOneProgram : Prop) : Prop :=
  conductWithinPlantSpecimenProhibition ∧
    ¬ (regulatoryException ∨ statutoryAuthorization ∨ educationalScientificOrManagementAuthorization ∨ disasterException ∨ sectionEightOneProgram)

/-- E-12.01, s. 17. -/
def protectedPlantHabitatConductProhibited
    (wouldCarryOnCoveredActivityThatMayAlterProtectedHabitat : Prop) (regulatoryException statutoryAuthorization disasterException educationalScientificOrManagementAuthorization sectionEightOneProgram : Prop) : Prop :=
  wouldCarryOnCoveredActivityThatMayAlterProtectedHabitat ∧
    ¬ (regulatoryException ∨ statutoryAuthorization ∨ disasterException ∨ educationalScientificOrManagementAuthorization ∨ sectionEightOneProgram)

/-- E-12.01, s. 18. -/
def ministerialAuthorizationConclusionsGate
    (survivalInQuebecNotLikelyUndermined habitatCompatibilityIfApplicable alternativesEvaluated reasonableLimitingMeasuresInPlace : Prop) : Prop :=
  survivalInQuebecNotLikelyUndermined ∧
    habitatCompatibilityIfApplicable ∧ alternativesEvaluated ∧ reasonableLimitingMeasuresInPlace

/-- E-12.01, s. 19. -/
def governmentHabitatAuthorizationGate
    (ministerAdvice publicHearing governmentAssessesGreaterPublicHarmFromOmissionOrAbandonment : Prop) : Prop :=
  ministerAdvice ∧ publicHearing ∧ governmentAssessesGreaterPublicHarmFromOmissionOrAbandonment

/-- E-12.01, s. 20. -/
def authorizationApplicationWrittenForm (applicationMadeInWritingToMinister : Prop) : Prop :=
  applicationMadeInWritingToMinister

/-- E-12.01, s. 21. -/
def authorizationDenialNoticeGate (writtenNoticeToApplicant givesReasons : Prop) : Prop :=
  writtenNoticeToApplicant ∧ givesReasons

/-- E-12.01, s. 22. -/
def ministerMayDemandHabitatActivityInformation
    (informationRelatesToActivityInPlantSpeciesHabitat : Prop) : Prop :=
  informationRelatesToActivityInPlantSpeciesHabitat

/-- E-12.01, s. 23. -/
def authorizationSuspensionOrRevocationGround
    (authorizationHolderFailedToComplyWithConditions : Prop) : Prop :=
  authorizationHolderFailedToComplyWithConditions

/-- E-12.01, s. 24. -/
def adverseAuthorizationProcedureGate
    (writtenPriorNoticeUnderAdministrativeJusticeAct : Prop) (daysToPresentObservations : Nat) : Prop :=
  writtenPriorNoticeUnderAdministrativeJusticeAct ∧ 10 ≤ daysToPresentObservations

/-- E-12.01, s. 25. -/
def ministerialPlantProtectionOrderGround
    (activityFoundMayCauseSeriousOrIrreparableDamage : Prop) : Prop :=
  activityFoundMayCauseSeriousOrIrreparableDamage

/-- E-12.01, s. 25.1. -/
def plantProtectionOrderCostClaimSuspended
    (contestedBeforeSuperiorCourt : Prop) (orderConfirmedInWholeOrPart : Bool) : Prop :=
  contestedBeforeSuperiorCourt ∧ orderConfirmedInWholeOrPart = false

/-- E-12.01, s. 25.2. -/
def plantProtectionOrderMayBeEnforcedAtOffenderExpense (orderNotCompliedWith : Prop) : Prop :=
  orderNotCompliedWith

/-- E-12.01, s. 26. -/
def municipalDelegationTakesEffect
    (territorialMemorandumOfAgreement noticePublishedInGazette : Prop) (dateYYYYMMDD effectiveDateYYYYMMDD : Nat) : Prop :=
  territorialMemorandumOfAgreement ∧
    noticePublishedInGazette ∧ effectiveDateYYYYMMDD ≤ dateYYYYMMDD

/-- E-12.01, s. 27. -/
def enforcementChapterApplies (coveredInspectionInvestigationOrExecutionNotice : Prop) : Prop :=
  coveredInspectionInvestigationOrExecutionNotice

/-- E-12.01, s. 28. -/
def indemnityForDisposedPropertyDue
    (propertyDisposedOf noGroundForConfiscation entitledPersonRequests : Prop) : Prop :=
  propertyDisposedOf ∧ noGroundForConfiscation ∧ entitledPersonRequests

end QuebecLaw.ThreatenedSpecies.Provisions001To036
