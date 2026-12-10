namespace QuebecLaw.RoadsAct.Provisions001To042

/-- V-9, s. 1. -/
def roadsActApplies
    (ministerManaged partnershipInfrastructure agreementProvidesApplication : Prop) : Prop :=
  ministerManaged ∧ (¬ partnershipInfrastructure ∨ agreementProvidesApplication)

/-- V-9, s. 2. -/
def localRoadManagement (ministerDesignated governmentDepartmentOrAgencyResponsible : Prop) : Prop :=
  ¬ ministerDesignated ∧ ¬ governmentDepartmentOrAgencyResponsible

/-- V-9, s. 3. -/
def managementTransferEffective (orderPublished dateReached : Prop) : Prop :=
  orderPublished ∧ dateReached

/-- V-9, s. 4. -/
def includedRoadComponent
    (infrastructure workOrInstallation neededForImprovementAndManagement : Prop) : Prop :=
  infrastructure ∨ (workOrInstallation ∧ neededForImprovementAndManagement)

/-- V-9, s. 5. -/
def roadRulesExtendToFacility (listedFacility onRightOfWay sectionSix : Prop) : Prop :=
  listedFacility ∧ onRightOfWay ∧ ¬ sectionSix

/-- V-9, s. 6. -/
def localMunicipalityOwnsGovernmentRoad
    (builtOrRebuiltUnderEitherAct onLocalTerritory sectionSevenException : Prop) : Prop :=
  builtOrRebuiltUnderEitherAct ∧ onLocalTerritory ∧ ¬ sectionSevenException

/-- V-9, s. 7. -/
def ownershipRuleExcluded (stateOwnedAutoroute declaredAutoroute : Prop) : Prop :=
  stateOwnedAutoroute ∨ declaredAutoroute

/-- V-9, s. 8. -/
def stateTitleOnAutorouteDeclaration (declaringOrder gazettePublication : Prop) : Prop :=
  declaringOrder ∧ gazettePublication

/-- V-9, s. 9. -/
def tollEstablishedByOrder (orderEstablishesToll roadDesignatedInOrder : Prop) : Prop :=
  orderEstablishesToll ∧ roadDesignatedInOrder

/-- V-9, s. 10. -/
def routePreparationSatisfied
    (surveysAndWorks rightOfWayDetermined plansAndSpecificationsPrepared : Prop) : Prop :=
  surveysAndWorks ∧ rightOfWayDetermined ∧ plansAndSpecificationsPrepared

/-- V-9, s. 11. -/
def roadPlanTimely (month day : Nat) : Prop :=
  month < 6 ∨ (month = 6 ∧ day ≤ 30)

/-- V-9, s. 12. -/
def statePropertyAcquisitionAuthorized
    (actPurpose agreementOrExpropriation inFavourOfStateDomain : Prop) : Prop :=
  actPurpose ∧ agreementOrExpropriation ∧ inFavourOfStateDomain

/-- V-9, s. 13. -/
def surplusPropertyDispositionAllowed (noLongerRequired alienationOrLease : Prop) : Prop :=
  noLongerRequired ∧ alienationOrLease

/-- V-9, s. 13.1. -/
def lineServitudeEnforceableAfterTransfer
    (qualifyingLine siteRequired agreedTerms dismantled published protectedAcquirer : Prop) : Prop :=
  qualifyingLine ∧ siteRequired ∧ agreedTerms ∧ ¬ dismantled ∧ published ∧ protectedAcquirer

/-- V-9, s. 14. -/
def ministerMustMaintainAncillaryInstallation
    (ministerOwns agreementRequiresMaintenance : Prop) : Prop :=
  ministerOwns ∨ agreementRequiresMaintenance

/-- V-9, s. 15. -/
def municipalityMustMaintainInstallation
    (locallyOwned noAgreement ministerDoesNotMaintain sidewalkSnowClearing : Prop) : Prop :=
  locallyOwned ∧ (noAgreement ∨ ministerDoesNotMaintain) ∧ ¬ sidewalkSnowClearing

/-- V-9, s. 16. -/
def municipalBridgeComponentMaintenance
    (overMinisterialRoad strategicBridge listedComponent : Prop) : Prop :=
  (overMinisterialRoad ∨ strategicBridge) ∧ listedComponent

/-- V-9, s. 17. -/
def snowControlAllowed (contiguousLand causesNoDamage : Prop) : Prop :=
  contiguousLand ∧ causesNoDamage

/-- V-9, s. 18. -/
def treePlantingAndMaintenanceAllowed (contiguousLand borderingOwnerPermits : Prop) : Prop :=
  contiguousLand ∧ borderingOwnerPermits

/-- V-9, s. 19. -/
def fenceNoticeAvailable
    (takesPossession contiguousLand recipientOwnsRemainder writtenNotice : Prop) : Prop :=
  takesPossession ∧ contiguousLand ∧ recipientOwnsRemainder ∧ writtenNotice

/-- V-9, s. 20. -/
def drainageNoticeAvailable
    (ownerRecipient contiguousDitchOrWatercourse liableToDamageRoad poorlyMaintained writtenNotice : Prop) : Prop :=
  ownerRecipient ∧
    contiguousDitchOrWatercourse ∧ (liableToDamageRoad ∨ poorlyMaintained) ∧ writtenNotice

/-- V-9, s. 21. -/
def roadsideHazardNoticeAvailable
    (ownerRecipient contiguousObject reducesVisibilityAndInterferes dangerOfFalling writtenNotice : Prop) : Prop :=
  ownerRecipient ∧
    contiguousObject ∧ (reducesVisibilityAndInterferes ∨ dangerOfFalling) ∧ writtenNotice

/-- V-9, s. 22. -/
def accessBetweenRoadsProhibited
    (contiguous currentOrFormerMinisterialRoad existingOnDecember162005 : Prop) : Prop :=
  contiguous ∧ currentOrFormerMinisterialRoad ∧ ¬ existingOnDecember162005

/-- V-9, s. 22.1. -/
def accessRestrictionMayBeLifted
    (qualifyingRestriction ministerConsents meetsMinisterialConditions : Prop) : Prop :=
  qualifyingRestriction ∧ ministerConsents ∧ meetsMinisterialConditions

/-- V-9, s. 23. -/
def accessConstructionCompliant
    (authorizationBeforeConstruction conformsToLocationAndConditions : Prop) : Prop :=
  authorizationBeforeConstruction ∧ conformsToLocationAndConditions

/-- V-9, s. 24. -/
def accessDemolitionNoticeAvailable
    (borderingOwner contraveningAccessWork writtenNotice : Prop) : Prop :=
  borderingOwner ∧ contraveningAccessWork ∧ writtenNotice

/-- V-9, s. 25. -/
def substituteWorksAtOwnerExpense (noticeSection : Nat) (failedToComply : Prop) : Prop :=
  (noticeSection = 20 ∨ noticeSection = 21 ∨ noticeSection = 24) ∧ failedToComply

/-- V-9, s. 26. -/
def drainageWorkCompliant (liableToAlterDrainage authorized conditionsMet : Prop) : Prop :=
  liableToAlterDrainage → authorized ∧ conditionsMet

/-- V-9, s. 27. -/
def tribunalHasAccessJurisdiction
    (borderingOwner contestsLocationOrWidth ministerDeterminedUnderSection23 : Prop) : Prop :=
  borderingOwner ∧ contestsLocationOrWidth ∧ ministerDeterminedUnderSection23

/-- V-9, s. 28. -/
def builderDamageLiabilityExcluded
    (builderOrContractorFault entrustedBuildingOrRebuilding duringWorks : Prop) : Prop :=
  builderOrContractorFault ∧ entrustedBuildingOrRebuilding ∧ duringWorks

/-- V-9, s. 29. -/
def missingFenceLiabilityExcluded
    (damageFromMissingBoundaryFence section19PeriodExpired : Prop) : Prop :=
  damageFromMissingBoundaryFence ∧ section19PeriodExpired

/-- V-9, s. 30. -/
def roadStateDamageLiabilityExcluded
    (roadwayConditionCausedDamage motorVehicleTireOrSuspension : Prop) : Prop :=
  roadwayConditionCausedDamage ∧ motorVehicleTireOrSuspension

/-- V-9, s. 31. -/
def roadObjectDamageLiabilityExcluded (damageCausedByRoadwayObject : Prop) : Prop :=
  damageCausedByRoadwayObject

/-- V-9, s. 32. -/
def municipalRoadWorkAgreementAllowed
    (localMunicipality qualifyingWork ministerOrMunicipalityManaged : Prop) : Prop :=
  localMunicipality ∧ qualifyingWork ∧ ministerOrMunicipalityManaged

/-- V-9, s. 32.1. -/
def indigenousRoadWorkAgreementAllowed
    (qualifyingBandCouncil representationConfirmed applicableLawSatisfied communityPerforms governmentPays : Prop) : Prop :=
  qualifyingBandCouncil ∧
    representationConfirmed ∧ applicableLawSatisfied ∧ communityPerforms ∧ governmentPays

/-- V-9, s. 34. -/
def municipalityMayWorkOutsideTerritory
    (section32Agreement agreementRequiresOutsideWork : Prop) : Prop :=
  section32Agreement ∧ agreementRequiresOutsideWork

/-- V-9, s. 35. -/
def railwayCrossingAgreementAllowed
    (railwayCompany workOnRightOfWayCrossingOrRoadViaduct : Prop) : Prop :=
  railwayCompany ∧ workOnRightOfWayCrossingOrRoadViaduct

/-- V-9, s. 36. -/
def utilityAgreementAllowed (eligibleServiceProvider equipmentNeeded onRightOfWay : Prop) : Prop :=
  eligibleServiceProvider ∧ equipmentNeeded ∧ onRightOfWay

/-- V-9, s. 37. -/
def rightOfWayConstructionCompliant (constructsWorkOnRightOfWay ministerAuthorized : Prop) : Prop :=
  constructsWorkOnRightOfWay → ministerAuthorized

/-- V-9, s. 38. -/
def rightOfWayUseCompliant (encroachesOrInstallsListedEquipment ministerAuthorized : Prop) : Prop :=
  encroachesOrInstallsListedEquipment → ministerAuthorized

/-- V-9, s. 39. -/
def removalAndRestorationAllowed
    (contravenedSection37Or38 writtenRemovalNotice failedToComply : Prop) : Prop :=
  contravenedSection37Or38 ∧ writtenRemovalNotice ∧ failedToComply

end QuebecLaw.RoadsAct.Provisions001To042
