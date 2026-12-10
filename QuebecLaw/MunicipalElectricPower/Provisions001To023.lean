namespace QuebecLaw.MunicipalElectricPower.Provisions001To023

/-- The archived edition and any transitional limits must be verified for the case. -/
structure Context where
  applicableEditionVerified : Prop

/-- Section 1. Application to local municipalities. -/
def actApplies (c : Context) (localMunicipality : Prop) : Prop :=
  c.applicableEditionVerified ∧ (localMunicipality)

/-- Section 2. Public service definition with context and Hydro-Québec exclusion. -/
def publicServiceDefinitionApplies (c : Context) (qualifyingPersonOrEntity controlsOrOperatesCoveredSystem hydroQuebec contraryContext : Prop) : Prop :=
  c.applicableEditionVerified ∧ (qualifyingPersonOrEntity ∧ controlsOrOperatesCoveredSystem ∧ ¬ hydroQuebec ∧ ¬ contraryContext)

/-- Section 3. Local municipal authority to establish an electricity system for public and private needs. -/
def mayEstablishElectricitySystem (c : Context) (localMunicipality forPublicAndPrivateNeeds : Prop) : Prop :=
  c.applicableEditionVerified ∧ (localMunicipality ∧ forPublicAndPrivateNeeds)

/-- Section 5. Capital-interest and sinking-fund tax by-law gate. -/
def specialAnnualTaxAuthorized (c : Context) (municipalCouncil enactedBylaw coversAllRelevantOwnersOrOccupants assessedValueIncludesGround fundsInterestAndSinkingFund : Prop) : Prop :=
  c.applicableEditionVerified ∧ (municipalCouncil ∧ enactedBylaw ∧ coversAllRelevantOwnersOrOccupants ∧ assessedValueIncludesGround ∧ fundsInterestAndSinkingFund)

/-- Section 6. Watercourse appropriation subject to riparian rights and agreement or expropriation. -/
def watercourseAppropriationAuthorized (c : Context) (requiredToEstablishSystem eligibleWaterBody riparianRightsRespected agreement expropriationProceedings : Prop) : Prop :=
  c.applicableEditionVerified ∧ (requiredToEstablishSystem ∧ eligibleWaterBody ∧ riparianRightsRespected ∧ (agreement ∨ expropriationProceedings))

/-- Section 7. Surviving by-law purposes, including penalties subject to C-19 section 369. -/
def electricityBylawPurposeAuthorized (c : Context) (preventsSupplyQuantityFraud protectsDistributionEquipment prescribesQualifyingPenalties : Prop) : Prop :=
  c.applicableEditionVerified ∧ (preventsSupplyQuantityFraud ∨ protectsDistributionEquipment ∨ prescribesQualifyingPenalties)

/-- Section 8. General tax collection and equivalent-class cost cap. -/
def equivalentClassCostCapSatisfied (c : Context) (collectionAsGeneralTaxes applicableCapVerified : Prop) (municipalCost applicableCap : Nat) : Prop :=
  c.applicableEditionVerified ∧ (collectionAsGeneralTaxes ∧ applicableCapVerified ∧ municipalCost ≤ applicableCap)

/-- Section 9. Choice to use or refuse municipal supply at premises under control. -/
def mayChooseMunicipalSupply (c : Context) (citizenOrLegalPerson controlsPremises : Prop) : Prop :=
  c.applicableEditionVerified ∧ (citizenOrLegalPerson ∧ controlsPremises)

/-- Section 10. Regulatory entry at reasonable time and credentials on request. -/
def inspectionEntryAuthorized (c : Context) (appointedOperator reasonableTime compliancePurpose credentialsRequested identified bearsSignedCapacityCertificate : Prop) : Prop :=
  c.applicableEditionVerified ∧ (appointedOperator ∧ reasonableTime ∧ compliancePurpose ∧ (credentialsRequested → identified ∧ bearsSignedCapacityCertificate))

/-- Section 11. Duty to allow necessary work within the municipality. -/
def necessaryWorkMustBeAllowed (c : Context) (ownerOrOccupant premisesWithinSystemMunicipality coveredSystem necessaryWork : Prop) : Prop :=
  c.applicableEditionVerified ∧ (ownerOrOccupant ∧ premisesWithinSystemMunicipality ∧ coveredSystem ∧ necessaryWork)

/-- Section 12. Joint powers and uniform resolutions submitted to qualified voters. -/
def jointSystemResolutionRequirementsMet (c : Context) (municipalitiesAdoptedSection3Resolutions agreement uniformResolutions submittedToQualifiedVoters : Prop) : Prop :=
  c.applicableEditionVerified ∧ (municipalitiesAdoptedSection3Resolutions ∧ agreement ∧ uniformResolutions ∧ submittedToQualifiedVoters)

/-- Section 13. Final Board referral when municipalities agree on partition in principle only. -/
def partitionReferralAvailable (c : Context) (jointSystem agreeOnExpediency agreeOnTerms : Prop) : Prop :=
  c.applicableEditionVerified ∧ (jointSystem ∧ agreeOnExpediency ∧ ¬ agreeOnTerms)

/-- Section 14. Commission management through unanimous council applications or qualifying single-council or voter application with referendum approval in every municipality. -/
def commissionManagementAuthorized (c : Context) (jointSystem allCouncilsApplyWithQualifiedMajorities singleCouncilAppliesWithQualifiedMajority qualifiedVoterApplicationToMinister referendumApprovedInEachMunicipality : Prop) (applyingVoters : Nat) : Prop :=
  c.applicableEditionVerified ∧ (jointSystem ∧ (allCouncilsApplyWithQualifiedMajorities ∨ ((singleCouncilAppliesWithQualifiedMajority ∨ (qualifiedVoterApplicationToMinister ∧ 50 ≤ applyingVoters)) ∧ referendumApprovedInEachMunicipality)))

/-- Section 15. Submission to qualified voters required for disposal or cessation resolution. -/
def disposalResolutionRequiresSubmission (c : Context) (municipalityOwnsSystem disposesOfSystem stopsOperating : Prop) : Prop :=
  c.applicableEditionVerified ∧ (municipalityOwnsSystem ∧ (disposesOfSystem ∨ stopsOperating))

/-- Section 16. Authorized third-party supply for municipal exclusive-right holders. -/
def nonHydroSupplyAuthorized (c : Context) (municipalityHoldsCoveredExclusiveRights publicServiceOtherThanHydroQuebec governmentAuthorized conditionsMet : Prop) : Prop :=
  c.applicableEditionVerified ∧ (municipalityHoldsCoveredExclusiveRights ∧ publicServiceOtherThanHydroQuebec ∧ governmentAuthorized ∧ conditionsMet)

end QuebecLaw.MunicipalElectricPower.Provisions001To023
