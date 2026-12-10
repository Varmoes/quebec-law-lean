namespace QuebecLaw.MunicipalPowers.Provisions001To035

/-- C-47.1, s. 1: Local and regional county municipalities covered, with exclusions for Northern, Cree and Naskapi villages. -/
def MunicipalPowersActApplies (localOrRegionalCountyMunicipality northernCreeOrNaskapiVillage : Prop) : Prop :=
  localOrRegionalCountyMunicipality ∧ ¬ northernCreeOrNaskapiVillage

/-- C-47.1, s. 2: Statutory rule against literal or restrictive interpretation. -/
def MunicipalPowersInterpretationComplies (literalOrRestrictiveInterpretation : Prop) : Prop :=
  ¬ literalOrRestrictiveInterpretation

/-- C-47.1, s. 3: Inoperability of a by-law provision inconsistent with superior legislation or regulation. -/
def InconsistentMunicipalBylawProvisionInoperative (adoptedUnderAct conflictsWithActOrGovernmentOrMinisterialRegulation : Prop) : Prop :=
  adoptedUnderAct ∧ conflictsWithActOrGovernmentOrMinisterialRegulation

/-- C-47.1, s. 4: Economic development jurisdiction bounded by Chapter III. -/
def LocalMunicipalityHasEconomicDevelopmentJurisdiction (withinChapterThreeScope : Prop) : Prop :=
  withinChapterThreeScope

/-- C-47.1, s. 5: By-law form for mandatory rules of a general and impersonal nature. -/
def GeneralMandatoryMunicipalRuleRequiresBylaw (generalImpersonal ruleIntendedToBeMandatory withinActAuthority : Prop) : Prop :=
  generalImpersonal ∧ ruleIntendedToBeMandatory ∧ withinActAuthority

/-- C-47.1, s. 6: By-law provisions may apply to part or all of the municipality's territory. -/
def MunicipalBylawTerritorialScopeMayBeSet (exercisingRegulatoryPowerGrantedByAct coversPartOrAllMunicipalTerritory : Prop) : Prop :=
  exercisingRegulatoryPowerGrantedByAct ∧ coversPartOrAllMunicipalTerritory

/-- C-47.1, s. 7: Local by-law power over offered cultural, recreational or community services and use of its parks. -/
def CultureAndParkMunicipalBylawAvailable (regulatesOfferedCulturalRecreationalOrCommunityService regulatesUseOfOwnParks : Prop) : Prop :=
  regulatesOfferedCulturalRecreationalOrCommunityService ∨ regulatesUseOfOwnParks

/-- C-47.1, s. 7.1: Municipal Works Act exclusion where covered operating contract requires private financing of work. -/
def MunicipalParkOperationContractWorkExemptFromMunicipalWorksAct (operationEntrustedByCoveredContract operatorObligedToFinanceContractWork : Prop) : Prop :=
  operationEntrustedByCoveredContract ∧ operatorObligedToFinanceContractWork

/-- C-47.1, s. 8: Local facility power with qualifying partner and notice for an outside facility. -/
def CooperativeLocalFacilityMayBeEstablishedOrOperated (coveredCulturalRecreationalOrCommunityFacility eligibleCooperationPartner insideTerritory concernedMunicipalityNotified : Prop) : Prop :=
  coveredCulturalRecreationalOrCommunityFacility ∧ eligibleCooperationPartner ∧ (insideTerritory ∨ concernedMunicipalityNotified)

/-- C-47.1, s. 9: Local authority to establish and operate listed facilities for economic development. -/
def MunicipalEconomicDevelopmentFacilityMayBeOperated (promotesLocalEconomicDevelopment designatedFacilityType : Prop) : Prop :=
  promotesLocalEconomicDevelopment ∧ designatedFacilityType

/-- C-47.1, s. 10: Three subjects of local economic regulation by by-law. -/
def MunicipalEconomicActivityBylawAvailable (regulatesSection9Services regulatesEconomicActivity regulatesListedPublicRoadOrPrivatePropertyDistribution : Prop) : Prop :=
  regulatesSection9Services ∨ regulatesEconomicActivity ∨ regulatesListedPublicRoadOrPrivatePropertyDistribution

/-- C-47.1, s. 11: Municipal creation of nonprofit for technical support to an enterprise in its territory. -/
def MunicipalTechnicalSupportBodyMayBeCreated (isNonprofit supportsEnterpriseInLocalTerritory : Prop) : Prop :=
  isNonprofit ∧ supportsEnterpriseInLocalTerritory

/-- C-47.1, s. 13.1: Financial interest in a qualifying locally created FIER development fund. -/
def MunicipalDevelopmentFundInterestAvailable (fundEstablishedInTerritory withinFierRegionsOrSupportFunds : Prop) : Prop :=
  fundEstablishedInTerritory ∧ withinFierRegionsOrSupportFunds

/-- C-47.1, s. 14: Local power to regulate by by-law the use of power it develops. -/
def MunicipalPowerUseBylawAvailable (powerDevelopedByMunicipality : Prop) : Prop :=
  powerDevelopedByMunicipality

/-- C-47.1, s. 15: Delegation of sale of power from one of two qualifying sources. -/
def MunicipalPowerSaleMayBeDelegated (producedByResidualWasteDisposalFacility producedByWaterPurificationWorks : Prop) : Prop :=
  producedByResidualWasteDisposalFacility ∨ producedByWaterPurificationWorks

/-- C-47.1, s. 16: By-law may require shared use of poles or other supporting facilities. -/
def MunicipalSharedSupportFacilityBylawAvailable (supportUsedByTelecommunicationsElectricityOrSimilarOperators : Prop) : Prop :=
  supportUsedByTelecommunicationsElectricityOrSimilarOperators

/-- C-47.1, s. 16.1: Local conduit installation power for burial of a listed system. -/
def MunicipalBurialConduitMayBeInstalled (forElectricPowerDistribution forTelecommunicationsSystem : Prop) : Prop :=
  forElectricPowerDistribution ∨ forTelecommunicationsSystem

/-- C-47.1, s. 16.2: Third-party financing gate and maximum tied to savings for efficiency projects. -/
def MunicipalEfficiencyFinancingAvailable (efficiencyImprovementEntrusted financingForRequiredGoodsWorkOrServices : Prop) (payment savings : Nat) : Prop :=
  efficiencyImprovementEntrusted ∧ financingForRequiredGoodsWorkOrServices ∧ payment ≤ savings

/-- C-47.1, s. 17: Hydro-Québec as general partner and continuous half-contribution floor. -/
def MunicipalHydroQuebecLimitedPartnershipRequirementsSatisfied (hydroQuebecIsGeneralPartner hydroQuebecAlwaysContributesAtLeastHalf : Prop) : Prop :=
  hydroQuebecIsGeneralPartner ∧ hydroQuebecAlwaysContributesAtLeastHalf

/-- C-47.1, s. 17.1: Renewable electricity authority, with additional hydroelectric voting and agreement requirements. -/
def MunicipalRenewableEnterpriseOperationPermitted (renewableElectricity hydroElectricPlant atLeastHalfEligibleVotingRights localWithinRegionalCounty regionalCountyAgreed : Prop) : Prop :=
  renewableElectricity ∧ (hydroElectricPlant → atLeastHalfEligibleVotingRights ∧ (localWithinRegionalCounty → regionalCountyAgreed))

/-- C-47.1, s. 17.2: Tender required for private partnership in a municipally controlled covered enterprise. -/
def MunicipalRenewableEnterpriseTenderRequired (sec17Point1Enterprise privateSectorPartner municipalOrRegionalCountyControl : Prop) : Prop :=
  sec17Point1Enterprise ∧ privateSectorPartner ∧ municipalOrRegionalCountyControl

/-- C-47.1, s. 17.3: C-65.01 applies with necessary modifications to operator of a covered municipally controlled enterprise. -/
def MunicipalContractingActAppliesToRenewableOperator (sec17Point1Enterprise municipalOrRegionalCountyControl : Prop) : Prop :=
  sec17Point1Enterprise ∧ municipalOrRegionalCountyControl

/-- C-47.1, s. 17.4: Participating municipality may stand surety for a covered operator. -/
def MunicipalRenewableOperatorSuretyAvailable (sec17Point1Enterprise municipalityParticipates personOperatesEnterprise : Prop) : Prop :=
  sec17Point1Enterprise ∧ municipalityParticipates ∧ personOperatesEnterprise

/-- C-47.1, s. 17.5: Combined participation and sureties capped by the statutory benchmark equipment cost. -/
def MunicipalRenewableInvestmentCapSatisfied (financialParticipation suretyBonds benchmarkCostFor100MWAndIncidentalStorage : Nat) : Prop :=
  financialParticipation + suretyBonds ≤ benchmarkCostFor100MWAndIncidentalStorage

/-- C-47.1, s. 18: Bars acquiring an existing community telecommunications system by expropriation. -/
def MunicipalCommunityTelecomAcquisitionBarApplies (existingCommunityTelecomSystem acquisitionByExpropriation : Prop) : Prop :=
  existingCommunityTelecomSystem ∧ acquisitionByExpropriation

/-- C-47.1, s. 19: Local environmental by-law authority. -/
def LocalMunicipalEnvironmentalBylawAvailable (environmentalMatter : Prop) : Prop :=
  environmentalMatter

/-- C-47.1, s. 20: Environmental social trust mandate for qualifying program work on an immovable. -/
def MunicipalSocialTrustMayReceiveEnvironmentalMandate (municipalityConstitutedTrustForEnvironmentalPurposes immovableWorkFromSection92Paragraph2Program : Prop) : Prop :=
  municipalityConstitutedTrustForEnvironmentalPurposes ∧ immovableWorkFromSection92Paragraph2Program

/-- C-47.1, s. 21: Damage liability exclusion based on failure to install required risk-reduction apparatus. -/
def MunicipalWaterOrSewerDamageExclusionApplies (damageToImmovableOrContents ownerFailedToInstallApparatusAsRequired : Prop) : Prop :=
  damageToImmovableOrContents ∧ ownerFailedToInstallApparatusAsRequired

/-- C-47.1, s. 22: Operations delegation term cap and approval by qualified voters and Government. -/
def MunicipalWaterworksOperationContractConditions (coveredWorks qualifiedVotersApproved governmentApproved : Prop) (termYears : Nat) : Prop :=
  coveredWorks ∧ qualifiedVotersApproved ∧ governmentApproved ∧ termYears ≤ 25

/-- C-47.1, s. 23: Agreement available despite municipal water-supply by-laws. -/
def MunicipalHighWaterConsumptionAgreementAvailable (activitiesRequireUnusuallyHighWaterConsumption : Prop) : Prop :=
  activitiesRequireUnusuallyHighWaterConsumption

/-- C-47.1, s. 24: Work on a private road and no compensation duty for use of the road to perform it. -/
def MunicipalWaterWorksOnPrivateRoadWithoutUseCompensation (exercisesWaterSupplySewerOrPurificationPower workOnPrivateRoad : Prop) : Prop :=
  exercisesWaterSupplySewerOrPurificationPower ∧ workOnPrivateRoad

/-- C-47.1, s. 25: Municipal installation or connection at owner's expense. -/
def MunicipalConduitWorksAtOwnerExpenseAvailable (installsCoveredPrivateInfrastructure connectsPrivateToPublicConduits : Prop) : Prop :=
  installsCoveredPrivateInfrastructure ∨ connectsPrivateToPublicConduits

/-- C-47.1, s. 25.1: Municipal wastewater-system intervention at owner's expense for qualifying isolated dwellings. -/
def MunicipalIsolatedDwellingWastewaterWorkAtOwnerExpenseAvailable (qualifyingIsolatedDwelling installationMaintenanceOrConformityWork : Prop) : Prop :=
  qualifyingIsolatedDwelling ∧ installationMaintenanceOrConformityWork

end QuebecLaw.MunicipalPowers.Provisions001To035
