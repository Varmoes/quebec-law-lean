import QuebecLaw.JamesBayHarvestRights.Renewal2025

namespace QuebecLaw.JamesBayHarvestRights.Provisions038To067

/-- Dates are supplied as valid YYYYMMDD values. This interval models only the five-year
renewal beginning 10 November 2024 recorded in the archive's O.C. 1446-2025 notes. -/
def renewalWindow (date : Nat) : Prop := Renewal2025.withinRenewedPeriod date

def renewedCommercialExclusivity32_1
    (listedInSchedule8 coveredTerritory : Prop) (date : Nat) : Prop :=
  renewalWindow date ∧ listedInSchedule8 ∧ coveredTerritory

def renewedCaptiveWildlifeExclusivity32_2
    (listedInSchedule9 northernZone middleZone inOrAroundNonNativeSettlement : Prop) (date : Nat) : Prop :=
  renewalWindow date ∧ listedInSchedule9 ∧ (northernZone ∨ (middleZone ∧ ¬ inOrAroundNonNativeSettlement))

def rightMayBeShared32_3
    (coveredRight authorizedByRequiredBodies : Prop) : Prop :=
  coveredRight ∧ authorizedByRequiredBodies

def licenceConditions32_4
    (ministerIssued compliesMinisterConditions protectedPerson prescribedDollarPaid : Prop) (durationMonths : Nat) : Prop :=
  ministerIssued ∧ compliesMinisterConditions ∧ durationMonths ≤ 12 ∧ (protectedPerson → prescribedDollarPaid)

def commercialHarvestPopulationGate32_5
    (eligibleIndigenousHarvestNeedsCanBeMet eligibleNonIndigenousSportNeedsCanBeMet : Prop) : Prop :=
  eligibleIndigenousHarvestNeedsCanBeMet ∧ eligibleNonIndigenousSportNeedsCanBeMet

def licenceReview32_6
    (applicationToMinister copyAndProposedConditionsToCommittee committeeAssessedRelevantImpacts recommendationToMinister : Prop) : Prop :=
  applicationToMinister ∧ copyAndProposedConditionsToCommittee ∧ committeeAssessedRelevantImpacts ∧ recommendationToMinister

def creeApprovalGate32_7
    (middleZoneCaptiveActivitySettlementException authorizedWrittenApproval : Prop) : Prop :=
  middleZoneCaptiveActivitySettlementException ∨ authorizedWrittenApproval

def inuitApprovalGate32_8
    (writtenApprovalFromRequiredAuthority : Prop) : Prop :=
  writtenApprovalFromRequiredAuthority

def naskapiApprovalGate32_9
    (writtenApprovalFromRequiredAuthority : Prop) : Prop :=
  writtenApprovalFromRequiredAuthority

def sharedCreeInuitApproval32_10
    (coveredArea requiredCreeVillageWrittenApproval relevantInuitBodyWrittenApproval : Prop) : Prop :=
  coveredArea ∧ requiredCreeVillageWrittenApproval ∧ relevantInuitBodyWrittenApproval

def sharedNaskapiInuitApproval32_11
    (areaUnder131 makivikWrittenApproval naskapiVillageWrittenApproval : Prop) : Prop :=
  areaUnder131 ∧ makivikWrittenApproval ∧ naskapiVillageWrittenApproval

def noInherentIncompatibility32_12
    (resourceRights coexistWithCoveredIndigenousActivity : Prop) : Prop :=
  resourceRights ∧ coexistWithCoveredIndigenousActivity

def mammalReserved33
    (listedSchedule2Mammal : Prop) : Prop :=
  listedSchedule2Mammal

def fishReserved34
    (listedSchedule2Fish : Prop) : Prop :=
  listedSchedule2Fish

def nonNativeCategoryIIIActivity35
    (categoryIII enumeratedActivity compliesWithAct : Prop) : Prop :=
  categoryIII ∧ enumeratedActivity ∧ compliesWithAct

def authorizedSportActivity36
    (coveredLand eligiblePerson authorizedByRequiredBody compliesWithEstablishedConditions : Prop) : Prop :=
  coveredLand ∧ eligiblePerson ∧ authorizedByRequiredBody ∧ compliesWithEstablishedConditions

def residentSportException37
    (eligibleNonIndigenousResident inCoveredArea meetsResidenceRules compliesWithAct unusualLargeInflux meetsCommunityDetermination : Prop) : Prop :=
  eligibleNonIndigenousResident ∧ inCoveredArea ∧ meetsResidenceRules ∧ compliesWithAct ∧ (unusualLargeInflux → meetsCommunityDetermination)

def creeOrInuitPersonalUsePermit38
    (creeOrInuitAncestry ineligibleUnderAgreement traditionalHarvestInTerritory personalUse requiredBodyPermits : Prop) : Prop :=
  creeOrInuitAncestry ∧ ineligibleUnderAgreement ∧ traditionalHarvestInTerritory ∧ personalUse ∧ requiredBodyPermits

def naskapiPersonalUsePermit38_1
    (naskapiAncestry quebecResident ineligibleUnderNortheasternAgreement traditionalHarvestInRegion personalUse requiredBodyPermits : Prop) : Prop :=
  naskapiAncestry ∧ quebecResident ∧ ineligibleUnderNortheasternAgreement ∧ traditionalHarvestInRegion ∧ personalUse ∧ requiredBodyPermits

def temporaryWorkforceRegulation39
    (requiredCommitteeImpactFinding : Prop) : Prop :=
  requiredCommitteeImpactFinding

def outfittingConsentGate40
    (coveredCategoryLand expressConsentOfRequiredAuthority whaleRiverConsentRequired whaleRiverConsentGiven : Prop) : Prop :=
  coveredCategoryLand ∧ expressConsentOfRequiredAuthority ∧ (whaleRiverConsentRequired → whaleRiverConsentGiven)

def outfittingOperationAttachment41
    (usedByOutfitter relatedToOutfittingOperation statutoryItemClass : Prop) : Prop :=
  usedByOutfitter ∧ relatedToOutfittingOperation ∧ statutoryItemClass

def outfitterDefinition42
    (designatedAuthorizedArea suppliesLodgingAndOpportunity rentsEquipmentOrSmallCraft providesOtherCoveredServices : Prop) : Prop :=
  designatedAuthorizedArea ∧ (suppliesLodgingAndOpportunity ∨ rentsEquipmentOrSmallCraft ∨ providesOtherCoveredServices)

def historicalOutfitterContinuation42_1
    (verifiedHistoricalEligibility effectiveCessationNotice differentOperatingConditions : Prop) : Prop :=
  verifiedHistoricalEligibility ∧ ¬ effectiveCessationNotice ∧ ¬ differentOperatingConditions

def historicalSitePreference43
    (qualifying1975Operator notifiedBeforeFebruary141979 categoryIIISite outsideSection50Area committeeApproves governmentOwnedOrOperated : Prop) : Prop :=
  qualifying1975Operator ∧ notifiedBeforeFebruary141979 ∧ categoryIIISite ∧ outsideSection50Area ∧ committeeApproves ∧ ¬ governmentOwnedOrOperated

def naskapiHistoricalSitePreference43_1
    (coveredUnder421ParagraphA categoryIIISite outsideSection50Area committeeApproves governmentOwnedOrOperated : Prop) : Prop :=
  coveredUnder421ParagraphA ∧ categoryIIISite ∧ outsideSection50Area ∧ committeeApproves ∧ ¬ governmentOwnedOrOperated

def replacementOperation44
    (indigenousApplicant coveredOutgoingOutfitter mustCease licenceHeld : Prop) : Prop :=
  indigenousApplicant ∧ coveredOutgoingOutfitter ∧ mustCease ∧ licenceHeld

def naskapiReplacementOperation44_1
    (naskapiApplicant coveredOutgoingOutfitter mustCease licenceHeld : Prop) : Prop :=
  naskapiApplicant ∧ coveredOutgoingOutfitter ∧ mustCease ∧ licenceHeld

def legacyRightsRespected45
    (rightsExistedNovember111975 validFebruary141979 withinLicenceOrLeaseTerm : Prop) : Prop :=
  rightsExistedNovember111975 ∧ validFebruary141979 ∧ withinLicenceOrLeaseTerm

def northeasternLegacyRightsRespected45_1
    (northeasternRegion rightsExistedJanuary311978 validAugust151979 withinLicenceOrLeaseTerm : Prop) : Prop :=
  northeasternRegion ∧ rightsExistedJanuary311978 ∧ validAugust151979 ∧ withinLicenceOrLeaseTerm


def licenceAdverseAction32_4 (conditionBreached opportunityToPresentViews : Prop) : Prop :=
  conditionBreached ∧ opportunityToPresentViews

def section3210BylawEffective (approvedByAllCompetentBodies : Prop) : Prop :=
  approvedByAllCompetentBodies

def section3211BylawEffective (naskapiVillageApproved kativikRegionalGovernmentApproved
    inuitCommitteeRecommendation : Prop) : Prop :=
  naskapiVillageApproved ∧ kativikRegionalGovernmentApproved ∧ inuitCommitteeRecommendation

def personalUseExcludedFromQuota38 (permissionUnder38Or381 : Prop) : Prop :=
  permissionUnder38Or381

def legacyPropertyDeemedAbandoned44 (leftAtSiteAfterOperationEnded : Prop) (elapsedYears : Nat) :
    Prop :=
  leftAtSiteAfterOperationEnded ∧ 2 ≤ elapsedYears

def ministerRenewalGate45 (expiredEligibleLicenceOrLease committeeAdviceReceived : Prop) : Prop :=
  expiredEligibleLicenceOrLease ∧ committeeAdviceReceived

end QuebecLaw.JamesBayHarvestRights.Provisions038To067
