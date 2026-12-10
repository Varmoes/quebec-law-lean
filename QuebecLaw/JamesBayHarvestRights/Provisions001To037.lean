namespace QuebecLaw.JamesBayHarvestRights.Provisions001To037


/-- Section 1. Cross-referenced legal identity of the Cree Nation Government. -/
def creeNationGovernmentIdentified
    (establishedUnderG1031 : Prop) : Prop :=
  establishedUnderG1031

/-- Section 2. Territorial application subject to the conservation principle. -/
def regimeAppliesSubjectToConservation
    (withinTerritory coveredByAct : Prop) : Prop :=
  withinTerritory ∧ coveredByAct

/-- Section 3. Wildlife Act and regulations apply subject to statutory conflict priority. -/
def wildlifeLawApplies
    (withinTerritory inconsistentWithHarvestAct : Prop) : Prop :=
  withinTerritory ∧ ¬ inconsistentWithHarvestAct

/-- Section 4. Covered wildlife officers and assistants enforce the regime. -/
def officerEnforcementResponsibility
    (coveredOfficerSuperiorOrAssistant chargedUnderWildlifeAct : Prop) : Prop :=
  coveredOfficerSuperiorOrAssistant ∧ chargedUnderWildlifeAct

/-- Section 5. Presumptive reference to authorizations under the Wildlife Act. -/
def referenceMeansWildlifeActAuthorization
    (coveredReference contraryContext : Prop) : Prop :=
  coveredReference ∧ ¬ contraryContext

/-- Section 6. Northern, middle and southern zones identified through supplied legal geography. -/
def territorialZoneClassified
    (withinTerritory satisfiesStatutoryBoundary : Prop) : Prop :=
  withinTerritory ∧ satisfiesStatutoryBoundary

/-- Section 7. Southern-zone application confined to covered land and specified trapline rights. -/
def southernZoneScope
    (southernZone categoryIOrII coveredCreeTraplineRight : Prop) : Prop :=
  southernZone ∧ (categoryIOrII ∨ coveredCreeTraplineRight)

/-- Section 8. Exemption to the section 39 outfitting requirement for covered residents. -/
def middleZoneOutfittingExemption
    (middleZone nonNativeQuebecResident requirementUnder39 : Prop) : Prop :=
  middleZone ∧ nonNativeQuebecResident ∧ requirementUnder39

/-- Section 9. Western-sector outfitting exception and ministerial override. -/
def northernZoneOutfittingExemption
    (westernNortheasternSector residentOfRegion coveredExistingOutfitterRequirement ministerDecidedOtherwise : Prop) : Prop :=
  westernNortheasternSector ∧ residentOfRegion ∧ coveredExistingOutfitterRequirement ∧ ¬ ministerDecidedOtherwise

/-- Section 10. Default Cree, Inuit or Naskapi beneficiary classes. -/
def beneficiaryUnderAct
    (cree inuit naskapi contraryStatutoryContext : Prop) : Prop :=
  (cree ∨ inuit ∨ naskapi) ∧ ¬ contraryStatutoryContext

/-- Section 11. Cree eligibility for generally granted rights in section 11 areas. -/
def creeExclusiveGeneralRights
    (creeBeneficiary areaListedIn11 : Prop) : Prop :=
  creeBeneficiary ∧ areaListedIn11

/-- Section 12. Inuit eligibility for generally granted rights in section 12 areas. -/
def inuitExclusiveGeneralRights
    (inuitBeneficiary areaListedIn12 : Prop) : Prop :=
  inuitBeneficiary ∧ areaListedIn12

/-- Section 12.1. Naskapi eligibility for generally granted rights in western sector. -/
def naskapiExclusiveGeneralRights
    (naskapiBeneficiary westernNortheasternSector : Prop) : Prop :=
  naskapiBeneficiary ∧ westernNortheasternSector

/-- Section 13. Shared eligibility in two designated areas north of the 55th parallel. -/
def creeInuitJointRights
    (creeOrInuitBeneficiary qualifyingGreatWhaleRiverIIorFortGeorgeReserveNorth : Prop) : Prop :=
  creeOrInuitBeneficiary ∧ qualifyingGreatWhaleRiverIIorFortGeorgeReserveNorth

/-- Section 13.1. Shared Inuit and Naskapi eligibility in eastern sector. -/
def inuitNaskapiJointRights
    (inuitOrNaskapiBeneficiary easternNortheasternSector : Prop) : Prop :=
  inuitOrNaskapiBeneficiary ∧ easternNortheasternSector

/-- Section 14. Historic northern area and agreement-based regulatory eligibility. -/
def historicCreeRightsAreaEligible
    (creeOfGreatWhaleRiverOrFortGeorge section12AndNorthOf55th historicUseOnSpecifiedDate dulyRegulatedUnderAgreement : Prop) : Prop :=
  creeOfGreatWhaleRiverOrFortGeorge ∧ section12AndNorthOf55th ∧ historicUseOnSpecifiedDate ∧ dulyRegulatedUnderAgreement

/-- Section 15. Historic southern area and agreement-based regulatory eligibility for paragraph (a). -/
def historicInuitRightsAreaEligible
    (inuitOfGreatWhaleRiverOrFortGeorge section11AndSouthOf55th historicUseOnSpecifiedDate dulyRegulatedUnderAgreement : Prop) : Prop :=
  inuitOfGreatWhaleRiverOrFortGeorge ∧ section11AndSouthOf55th ∧ historicUseOnSpecifiedDate ∧ dulyRegulatedUnderAgreement

/-- Section 15.1. Threshold for the Naskapi Schedule 6 exception in a section 11 area. -/
def naskapiSpecialScheduleSixEligibility
    (naskapiBeneficiary section11Area inScheduleSix : Prop) : Prop :=
  naskapiBeneficiary ∧ section11Area ∧ inScheduleSix

/-- Section 15.2. Threshold and Inuit Category I or II exclusion for Naskapi Schedule 6 exception. -/
def naskapiSpecialSection12Eligibility
    (naskapiBeneficiary section12Area inScheduleSix inuitCategoryIOrII : Prop) : Prop :=
  naskapiBeneficiary ∧ section12Area ∧ inScheduleSix ∧ ¬ inuitCategoryIOrII

/-- Section 15.3. Threshold and Naskapi Category I-N or II-N exclusion for Inuit Schedule 6 exception. -/
def inuitSpecialSection12OneEligibility
    (inuitBeneficiary section12OneArea inScheduleSix naskapiCategoryINOrIIN : Prop) : Prop :=
  inuitBeneficiary ∧ section12OneArea ∧ inScheduleSix ∧ ¬ naskapiCategoryINOrIIN

/-- Section 16. Legal activity and wildlife classes of the defined right. -/
def harvestDefinitionIncludes
    (statutoryActivity coveredFishOrWildMammalOrBird : Prop) : Prop :=
  statutoryActivity ∧ coveredFishOrWildMammalOrBird

/-- Section 17. Complete-protection exclusion through government regulation. -/
def speciesExclusionAuthority
    (completeProtectionNeededForContinuance exclusionByGovernmentRegulation : Prop) : Prop :=
  completeProtectionNeededForContinuance ∧ exclusionByGovernmentRegulation

/-- Section 18. Ancillary travel and camps only where necessary for the legal right. -/
def necessaryTravelOrCampWithinRight
    (qualifyingHarvestRight necessaryTravelOrCamp : Prop) : Prop :=
  qualifyingHarvestRight ∧ necessaryTravelOrCamp

/-- Section 19. Gifts, exchange and sales within a single statutory family class as personal use. -/
def familyTransferPersonalUse
    (productOfExercisingRight statutoryGiftExchangeOrSale sameFamily : Prop) : Prop :=
  productOfExercisingRight ∧ statutoryGiftExchangeOrSale ∧ sameFamily

/-- Section 20. Year-round default for a qualifying right. -/
def harvestHasNoStandingSeasonLimit
    (qualifyingRight : Prop) : Prop :=
  qualifyingRight

/-- Section 21. General geographic gate and actual physical interference and public safety constraints. -/
def generalTerritorialExerciseGate
    (withinTerritory physicallyPossible actualPhysicalInterference publicSafetyConflict : Prop) : Prop :=
  withinTerritory ∧ physicallyPossible ∧ ¬ actualPhysicalInterference ∧ ¬ publicSafetyConflict

/-- Section 22. Sanctuary restriction limited by species, period and part, with a separate settlement rule. -/
def sanctuaryRestrictionApplies
    (inWildlifeSanctuary protectedSpecies protectionPeriod directlyInvolvedPart : Prop) : Prop :=
  inWildlifeSanctuary ∧ protectedSpecies ∧ protectionPeriod ∧ directlyInvolvedPart

/-- Section 23. Ministerial permission in no-agreement case requires process and four-year cap. -/
def temporaryPermissionWithoutAgreementGate
    (necessaryForWildlifeManagement committeeConsultationAndPriorNotice noticeNotActedOnWithinReasonableTime discussedButNoAgreement committeeRecommended : Prop) (years : Nat) : Prop :=
  necessaryForWildlifeManagement ∧ committeeConsultationAndPriorNotice ∧ noticeNotActedOnWithinReasonableTime ∧ discussedButNoAgreement ∧ committeeRecommended ∧ years ≤ 4

/-- Section 24. Interested community consent to modify the preserved system. -/
def traplineModificationAuthorized
    (preexistingCreeSystem interestedCommunityAuthorized : Prop) : Prop :=
  preexistingCreeSystem ∧ interestedCommunityAuthorized

/-- Section 25. Default no authorization, subject to exceptional ministerial management prescription. -/
def harvestAuthorizationRequired
    (exceptionallyPrescribedByMinister managementPurpose : Prop) : Prop :=
  exceptionallyPrescribedByMinister ∧ managementPurpose

/-- Section 26. Every beneficiary has the statutory right, subject to other provisions. -/
def individualHarvestRightClass
    (nativeBeneficiary : Prop) : Prop :=
  nativeBeneficiary

/-- Section 27. Exclusive collective exercise given to beneficiaries. -/
def collectiveHarvestRightExclusive
    (nativePeopleAsCollectivity : Prop) : Prop :=
  nativePeopleAsCollectivity

/-- Section 28. Commercial right relating to by-products of exercise. -/
def tradeInByproductsWithinRight
    (nativeBeneficiary byproductFromExerciseOfOwnRight : Prop) : Prop :=
  nativeBeneficiary ∧ byproductFromExerciseOfOwnRight

/-- Section 29. Section-limited agreement, consultation, geographic and rights safeguards and qualifying reasons. -/
def rightsModificationEligible
    (mutualCreeNationAndMakivikAgreement committeeConsulted concernsOnlyListedSections affectsNortheasternRegion prejudicesNaskapiRights qualifiesByStatutoryWildlifeReason : Prop) : Prop :=
  mutualCreeNationAndMakivikAgreement ∧ committeeConsulted ∧ concernsOnlyListedSections ∧ ¬ affectsNortheasternRegion ∧ ¬ prejudicesNaskapiRights ∧ qualifiesByStatutoryWildlifeReason

/-- Section 30. Exclusive commercial fisheries scope by land category and category III species rule. -/
def exclusiveCommercialFisheryScope
    (categoryIOrINOrIIOrIIN categoryIII speciesWithin34 : Prop) : Prop :=
  categoryIOrINOrIIOrIIN ∨ (categoryIII ∧ speciesWithin34)

/-- Section 31. Prior committee referral, two impact classes and recommendation to Minister. -/
def commercialFisheryReviewCompliant
    (territoryLicenceApplication referredFirst assessedNativeHarvestAndNonNativeSportFishingImpact madeRecommendationsToMinister : Prop) : Prop :=
  territoryLicenceApplication → referredFirst ∧ assessedNativeHarvestAndNonNativeSportFishingImpact ∧ madeRecommendationsToMinister

/-- Section 32. Commercial fishery consent routes for Cree, Inuit and Naskapi land categories. -/
def commercialFisheryConsentGate
    (coveredLand relevantAuthorityConsented : Prop) : Prop :=
  coveredLand → relevantAuthorityConsented

/-- Section 22. Annexation of vacant land does not itself trigger the settlement exclusion. -/
def settlementExclusionApplies (withinNonNativeSettlement : Prop) : Prop :=
  withinNonNativeSettlement

/-- Section 24. Additional Inuit community consent for the specified northern limits. -/
def reserveBoundaryModificationAuthorized (allInterestedCreeCommunitiesConsent
    modifiesNorthernLimitOfFortGeorgeOrMistassini allInterestedInuitCommunitiesConsent :
    Prop) : Prop :=
  allInterestedCreeCommunitiesConsent ∧
    (modifiesNorthernLimitOfFortGeorgeOrMistassini → allInterestedInuitCommunitiesConsent)

inductive FisheryConsentLand where
  | creeIA | creeIB | creeII | inuitI | inuitII | naskapiIAN | naskapiIBN | naskapiIIN

inductive FisheryConsentAuthority where
  | creeBandCouncil | creeVillage | inuitLandholdingCorporation | naskapiBandCouncil
  | naskapiVillage
  deriving DecidableEq

/-- Section 32. Consent recipient by legally classified land. -/
def fisheryConsentAuthority : FisheryConsentLand → FisheryConsentAuthority
  | .creeIA => .creeBandCouncil
  | .creeIB | .creeII => .creeVillage
  | .inuitI | .inuitII => .inuitLandholdingCorporation
  | .naskapiIAN => .naskapiBandCouncil
  | .naskapiIBN | .naskapiIIN => .naskapiVillage

end QuebecLaw.JamesBayHarvestRights.Provisions001To037
