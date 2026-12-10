namespace QuebecLaw.MunicipalPublicBuildings.Provisions001To008

/-- R-18 s. 1. Cross-reference to the definition in S-3 section 2. -/
def publicBuildingUnderAct (publicBuildingUnderSafetyActSection2 : Prop) : Prop :=
  publicBuildingUnderSafetyActSection2

/-- R-18 s. 2. Territorial and subject-matter scope of local public building by-laws.. -/
def localPublicBuildingBylawAuthorized
    (localMunicipality publicBuildingInTerritory constructionFurnishingOrPuttingIntoUse : Prop) :
      Prop :=
  localMunicipality ∧ publicBuildingInTerritory ∧ constructionFurnishingOrPuttingIntoUse

/-- R-18 s. 3. Commission and subcommission power. -/
def publicBuildingSupervisionCommissionAuthorized
    (publicBuildingInTerritory supervisionOfConstructionArrangementOrOperation : Prop) : Prop :=
  publicBuildingInTerritory ∧ supervisionOfConstructionArrangementOrOperation

/-- R-18 s. 4. Special regulations including public entertainment venues, in addition to general by-laws.. -/
def specialPublicBuildingRegulationAuthorized
    (cityOrTown concernsPublicBuildings policingOrderOrSupervisionPurpose : Prop) : Prop :=
  cityOrTown ∧ concernsPublicBuildings ∧ policingOrderOrSupervisionPurpose

/-- R-18 s. 5. Two authorized enactors for establishment-specific regulations.. -/
def specialEstablishmentRegulationEnactorAuthorized
    (municipalCouncil commissionAppointedByMunicipalCouncil : Prop) : Prop :=
  municipalCouncil ∨ commissionAppointedByMunicipalCouncil

/-- R-18 s. 6. Enumerated criteria for varying order and supervision.. -/
def publicBuildingSupervisionVariationGround (nature destination use importance : Prop) : Prop :=
  nature ∨ destination ∨ use ∨ importance

/-- R-18 s. 7. Payment obligation, with separate tariff and external staffing predicates. -/
def establishmentDirectorsMustPayServices
    (policeOrderAndSupervisionServicesDeemedNecessary : Prop) : Prop :=
  policeOrderAndSupervisionServicesDeemedNecessary

/-- R-18 s. 7(1). A tariff may set remuneration costs for the specified personnel on duty. -/
def publicBuildingServiceTariffAuthorized
    (establishedByMunicipalCouncil coveredMunicipalPersonnelOnDuty
      performanceOrPublicAttendance : Prop) : Prop :=
  establishedByMunicipalCouncil ∧ coveredMunicipalPersonnelOnDuty ∧ performanceOrPublicAttendance

/-- R-18 s. 7(2). Conditions applicable to outside personnel. -/
def outsidePublicBuildingSafetyPersonnelComply
    (councilDeemsExpedient councilAccepted personnelWearPrescribedUniform : Prop) : Prop :=
  councilDeemsExpedient ∧ councilAccepted ∧ personnelWearPrescribedUniform

end QuebecLaw.MunicipalPublicBuildings.Provisions001To008
