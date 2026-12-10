namespace QuebecLaw.NorthernVillages.Provisions181To216

/-- V-6.1, s. 167. Permit or certificate fees for the listed bylaws. -/
def permitFeeBylawAuthorized (listedBylaw requiresPermitOrCertificate councilSetsTariff : Prop) : Prop := listedBylaw ∧ requiresPermitOrCertificate ∧ councilSetsTariff

/-- V-6.1, s. 168. Delegation by agreement, bylaw exception and ministerial authorization branch. -/
def outboundDelegationAllowed (agreement legallyEmpoweredAct bylawPassage municipalityOrRegionalGovernment ministerAuthorization : Prop) : Prop := agreement ∧ legallyEmpoweredAct ∧ ¬ bylawPassage ∧ (municipalityOrRegionalGovernment ∨ ministerAuthorization)

/-- V-6.1, s. 168.1. Necessary powers to implement a listed delegation agreement. -/
def implementationPowerAvailable (jurisdictionDelegatedUnderListedAgreement powerRequiredForImplementation : Prop) : Prop := jurisdictionDelegatedUnderListedAgreement ∧ powerRequiredForImplementation

/-- V-6.1, s. 168.2. Delegated powers transferred to Regional Government by agreement with original delegator approval. -/
def onwardRegionalDelegationAllowed (inboundDelegationPermittedByLaw agreementWithRegionalGovernment priorApprovalByOriginalDelegator : Prop) : Prop := inboundDelegationPermittedByLaw ∧ agreementWithRegionalGovernment ∧ priorApprovalByOriginalDelegator

/-- V-6.1, s. 169. Taking classes and procedural prerequisite, including §§170–171. -/
def councilTakingAllowed (orderedWorkWithinJurisdiction municipalPurpose privateRoadInsideMunicipality lawfulProcedure : Prop) : Prop := (orderedWorkWithinJurisdiction ∨ municipalPurpose ∨ privateRoadInsideMunicipality) ∧ lawfulProcedure

/-- V-6.1, s. 170. Government authorization for enumerated protected property. -/
def specialExpropriationAuthorizationRequired (listedProtectedProperty : Prop) : Prop := listedProtectedProperty

/-- V-6.1, s. 171. Special notice recipients, timing and content. -/
def noticeOfExpropriationPetitionCompliant (notifiedEveryInterestedOwner statesThirtyDaySubmission statesWrittenOppositionToMinisterWithinPeriod : Prop) : Prop := notifiedEveryInterestedOwner ∧ statesThirtyDaySubmission ∧ statesWrittenOppositionToMinisterWithinPeriod

/-- V-6.1, s. 172. Census bylaw purpose. -/
def municipalCensusBylawPurpose (territorialInhabitants countOrSocialEconomicStatistics : Prop) : Prop := territorialInhabitants ∧ countOrSocialEconomicStatistics

/-- V-6.1, s. 173. Inspection bylaw purpose and officer designation. -/
def inspectionBylawCoversOfficer (officerDesignated councilBylawEnforcementOrPublicSafetyPurpose : Prop) : Prop := officerDesignated ∧ councilBylawEnforcementOrPublicSafetyPurpose

/-- V-6.1, s. 174. Sanitary seizure bylaw ground. -/
def sanitaryProductSeizureBylawGround (coveredProductOrContainer unsoundSpoiledOrUnwholesome : Prop) : Prop := coveredProductOrContainer ∧ unsoundSpoiledOrUnwholesome

/-- V-6.1, s. 175. Unclaimed movable auction gate. -/
def unclaimedMovableAuctionAllowed (inMunicipalPossession unclaimedWithinSixMonths abandonedOrOwnerUnfindable requiredNotices saleByBailiffAtAuction : Prop) : Prop := inMunicipalPossession ∧ unclaimedWithinSixMonths ∧ abandonedOrOwnerUnfindable ∧ requiredNotices ∧ saleByBailiffAtAuction

/-- V-6.1, s. 176. Master-plan constraint on zoning. -/
def zoningBylawMasterPlanGate (consistentWithApplicableMasterPlan : Prop) : Prop := consistentWithApplicableMasterPlan

/-- V-6.1, s. 177. Water infrastructure bylaw scope. -/
def waterSystemBylawScope (forMunicipalTerritoryWaterSupply coveredWaterSystemActivity : Prop) : Prop := forMunicipalTerritoryWaterSupply ∧ coveredWaterSystemActivity

/-- V-6.1, s. 178. Area-based reservoir and water system financing tax. -/
def annualWaterInfrastructureTax (bylaw areaBased servesInterestAndCapitalFund : Prop) : Prop := bylaw ∧ areaBased ∧ servesInterestAndCapitalFund

/-- V-6.1, s. 179. Annual compensation branch. -/
def annualWaterServiceCompensation (bylaw forWaterDistributionService coveredConstructionHouseOrBuilding : Prop) : Prop := bylaw ∧ forWaterDistributionService ∧ coveredConstructionHouseOrBuilding

/-- V-6.1, s. 180. Special agreement for above-ordinary consumption. -/
def specialWaterSupplyAgreement (specialCase moreThanOrdinaryConsumption : Prop) : Prop := specialCase ∧ moreThanOrdinaryConsumption

/-- V-6.1, s. 181. Levy according to council rules for covered water charges. -/
def waterChargesLevyCompliant (coveredWaterTaxOrCompensation councilRulesAndMannerFollowed : Prop) : Prop := coveredWaterTaxOrCompensation ∧ councilRulesAndMannerFollowed

/-- V-6.1, s. 182. Compensation payable after notice independently of consent. -/
def waterTariffPayableAfterNotice (newSupplyReady publicNotice personLiable : Prop) : Prop := newSupplyReady ∧ publicNotice ∧ personLiable

/-- V-6.1, s. 183. Discontinuance while default continues. -/
def waterSupplyDiscontinuanceAllowed (personCausedOrAllowedApparatusDisrepair personCausedOrAllowedWasteOrUndueConsumption compensationUnpaidForThirtyDays defaultContinues : Prop) : Prop := (personCausedOrAllowedApparatusDisrepair ∨ personCausedOrAllowedWasteOrUndueConsumption ∨ compensationUnpaidForThirtyDays) ∧ defaultContinues

/-- V-6.1, s. 184. Water inspection entry gate, including outside territory. -/
def waterInspectionEntryGate (appointedOfficer reasonableTime purposeWaterWasteOrBylawCompliance : Prop) : Prop := appointedOfficer ∧ reasonableTime ∧ purposeWaterWasteOrBylawCompliance

/-- V-6.1, s. 185. Quantity shortfall alone does not excuse payment. -/
def supplyShortfallExcusesWaterCompensation : Prop := False

/-- V-6.1, s. 186. Outside-territory agreement gate. -/
def outsideTerritoryWaterAgreement (outsideMunicipalTerritory counterpartyCompliesWithWaterBylaws : Prop) : Prop := outsideMunicipalTerritory ∧ counterpartyCompliesWithWaterBylaws

/-- V-6.1, s. 187. Transfer by bylaw and rate ceiling. -/
def waterSupplyPowerTransfer (transferByBylaw willingTransferee ratesWithinCouncilLimit : Prop) : Prop := transferByBylaw ∧ willingTransferee ∧ ratesWithinCouncilLimit

/-- V-6.1, s. 188. Bylaw and related contract for territory lighting. -/
def contractForMunicipalLighting (providesLightingForMunicipalTerritory : Prop) : Prop := providesLightingForMunicipalTerritory

/-- V-6.1, s. 189. Lighting system power for public and willing private users. -/
def municipalLightingSystemPower (establishmentOrManagement publicOrWillingPrivateUserPurpose : Prop) : Prop := establishmentOrManagement ∧ publicOrWillingPrivateUserPurpose

/-- V-6.1, s. 190. Régie extension or renewal gate. -/
def regieMayExtendElectricityContract (qualifiedUtilitySupplyContract expired municipalityRedistributesToRatepayers petition : Prop) : Prop := qualifiedUtilitySupplyContract ∧ expired ∧ municipalityRedistributesToRatepayers ∧ petition

/-- V-6.1, s. 191. Area-based lighting infrastructure financing tax. -/
def annualLightingInfrastructureTax (bylaw areaBased servesInterestAndCapitalFund : Prop) : Prop := bylaw ∧ areaBased ∧ servesInterestAndCapitalFund

/-- V-6.1, s. 192. Ownership limit for charges. -/
def lightingOrMeterCompensationBylaw (municipallyOwnedLighting lightingOrMeterCharge : Prop) : Prop := municipallyOwnedLighting ∧ lightingOrMeterCharge

/-- V-6.1, s. 193. Levy according to council rules. -/
def lightingChargesLevyCompliant (coveredLightingTaxOrCompensation councilRulesAndMannerFollowed : Prop) : Prop := coveredLightingTaxOrCompensation ∧ councilRulesAndMannerFollowed

/-- V-6.1, s. 194. Citizen choice for controlled premises. -/
def mayRefuseMunicipallySuppliedLight (citizen controlsCoveredPremises lightSuppliedByMunicipality : Prop) : Prop := citizen ∧ controlsCoveredPremises ∧ lightSuppliedByMunicipality

/-- V-6.1, s. 195. Lighting inspection entry gate. -/
def lightingInspectionEntryGate (appointedLightingOfficer reasonableTime purposeLightingBylawCompliance : Prop) : Prop := appointedLightingOfficer ∧ reasonableTime ∧ purposeLightingBylawCompliance

/-- V-6.1, s. 196. Duty to permit placement on covered premises. -/
def mustPermitPublicLightingEquipment (coveredOwnerLesseeOrOccupant premisesInMunicipality necessaryForPublicLighting : Prop) : Prop := coveredOwnerLesseeOrOccupant ∧ premisesInMunicipality ∧ necessaryForPublicLighting

/-- V-6.1, s. 197. Preserves external Hydro-Québec jurisdiction and control limits. -/
def additionalHydroJurisdictionUnderLightingSubdivision : Prop := False

/-- V-6.1, s. 198. Heating and power authority. -/
def heatingAndPowerSystemAuthority (establishmentOrAdministration publicOrWillingPrivateUserPurpose : Prop) : Prop := establishmentOrAdministration ∧ publicOrWillingPrivateUserPurpose

/-- V-6.1, s. 199. Street closure requirements. -/
def streetClosureBylawGate (consistentWithMasterPlan indemnityRequired providesIndemnity : Prop) : Prop := consistentWithMasterPlan ∧ (indemnityRequired → providesIndemnity)

/-- V-6.1, s. 200. Damages for bad condition of listed municipal infrastructure. -/
def municipalBadConditionLiability (coveredStreetRoadSidewalkBridgePlaceOrWatercourse badCondition causedDamage : Prop) : Prop := coveredStreetRoadSidewalkBridgePlaceOrWatercourse ∧ badCondition ∧ causedDamage

end QuebecLaw.NorthernVillages.Provisions181To216
