namespace QuebecLaw.JamesBayLandRegime.Provisions136To180

def noCompensationForDirectBenefit130
    (qualifyingSection123ServitudeOrSection124Taking coveredService benefitsCategoryILands benefitsInuitCommunityOrVillage : Prop) : Prop :=
  qualifyingSection123ServitudeOrSection124Taking ∧ coveredService ∧ (benefitsCategoryILands ∨ benefitsInuitCommunityOrVillage)

def nonLocalServiceBar131
    (onCategoryI nonLocalService reasonablyEconomicalAlternativeOnIIOrIII : Prop) : Prop :=
  onCategoryI ∧ nonLocalService ∧ reasonablyEconomicalAlternativeOnIIOrIII

def directBenefitFactors132
    (potentialCommunityUse futureCommunityAdvantages benefitToCategoryILands : Prop) : Prop :=
  potentialCommunityUse ∨ futureCommunityAdvantages ∨ benefitToCategoryILands

def deemedDirectBenefit133
    (requestedByInterestedCorporation publicService essentialCommunityService usedByBeneficiaries : Prop) : Prop :=
  (requestedByInterestedCorporation ∧ publicService) ∨ (essentialCommunityService ∧ usedByBeneficiaries)

def noticeRequiredStatement134
    (expropriationNotice statesWhetherDirectBenefit : Prop) : Prop :=
  expropriationNotice → statesWhetherDirectBenefit

def replacementLandProposal135
    (disagreement considersPreference similarSoFarAsPossible contiguousToCategoryI : Prop) (proposedArea takenArea : Nat) : Prop :=
  disagreement ∧ considersPreference ∧ similarSoFarAsPossible ∧ contiguousToCategoryI ∧ proposedArea = 2 * takenArea

def mayProceedAfterLandProcedure136
    (coveredServitudeTakingOrAssociatedWork procedureStarted : Prop) (elapsedDays : Nat) : Prop :=
  coveredServitudeTakingOrAssociatedWork ∧ procedureStarted ∧ 60 ≤ elapsedDays

def adjudicationNeeded137
    (benefitDisputed moneyCompensation amountDisputed : Prop) : Prop :=
  benefitDisputed ∨ (moneyCompensation ∧ amountDisputed)

def specialCategoryPublicService138
    (specialCategoryI authorizedGovernmentActor publicPurpose : Prop) (permanentStaff : Nat) : Prop :=
  specialCategoryI ∧ authorizedGovernmentActor ∧ publicPurpose ∧ permanentStaff ≤ 10

def replacementFromCategoryII139
    (selectedUnderSection135 replacementLandOriginCategoryII : Prop) : Prop :=
  selectedUnderSection135 ∧ replacementLandOriginCategoryII

def mayElectReclassification140
    (interestedCorporation expropriatedLandNoLongerRequired landCompensation serviceDeclaredOfDirectBenefit : Prop) : Prop :=
  interestedCorporation ∧ expropriatedLandNoLongerRequired ∧ (landCompensation ∨ serviceDeclaredOfDirectBenefit)

def statePublicInstallationRetained141
    (stateOwnedOnNovember111975 usedForPublicService : Prop) : Prop :=
  stateOwnedOnNovember111975 ∧ usedForPublicService

def legacyOccupancyContinues142
    (governmentGrantBeforeNovember111975 categoryILand samePurpose unexpired renewed : Prop) : Prop :=
  governmentGrantBeforeNovember111975 ∧ categoryILand ∧ samePurpose ∧ (unexpired ∨ renewed)

def legacyMiningUse143
    (coveredRightBeforeNovember111975 titleLandSurroundedOrAdjacent categoryIUseNecessary miningActConditions temporaryServitude : Prop) : Prop :=
  coveredRightBeforeNovember111975 ∧ titleLandSurroundedOrAdjacent ∧ categoryIUseNecessary ∧ miningActConditions ∧ temporaryServitude

def stateRetainsMineralRights144
    (categoryILand : Prop) : Prop :=
  categoryILand

def mineralExerciseGate145
    (coveredCategoryIRights agreesAndPaidCompensation interestedCorporationConsents consentExceptionUnder146 : Prop) : Prop :=
  coveredCategoryIRights ∧ agreesAndPaidCompensation ∧ (interestedCorporationConsents ∨ consentExceptionUnder146)

def consentException146
    (holderOfSection143Right extensionMineralizationOnSurroundingCategoryI : Prop) : Prop :=
  holderOfSection143Right ∧ extensionMineralizationOnSurroundingCategoryI

def traditionalMaterialOwnership147
    (depositOnCategoryILand coveredMaterialForTraditionalInuitArtsOrCrafts : Prop) : Prop :=
  depositOnCategoryILand ∧ coveredMaterialForTraditionalInuitArtsOrCrafts

def gravelPermitIssue148
    (interestedLandholdingCorporation coveredPersonalOrCommunityUse permitRequested regulationsMet : Prop) : Prop :=
  interestedLandholdingCorporation ∧ coveredPersonalOrCommunityUse ∧ permitRequested ∧ regulationsMet

def categoryIAccess149
    (divisionAndGeneralLawPermit publicFacilities includedPublicUtilityOrAdministrationActivity eligibleMiningActivity extentNecessary authorizedByCorporation : Prop) : Prop :=
  divisionAndGeneralLawPermit ∧ (publicFacilities ∨ ((includedPublicUtilityOrAdministrationActivity ∨ eligibleMiningActivity) ∧ extentNecessary) ∨ authorizedByCorporation)

def legacyResidence150
    (nonBeneficiary categoryIResidentNovember111975 occupancyOrResidenceRightsUnexpired : Prop) : Prop :=
  nonBeneficiary ∧ categoryIResidentNovember111975 ∧ occupancyOrResidenceRightsUnexpired

def villageLandExchange151
    (withinEightKilometres priorNonSelectionReasonEnded interestedCorporationElects ministerAgrees replacementCategoryILandOutsideRadius : Prop) (incomingArea outgoingArea : Nat) : Prop :=
  withinEightKilometres ∧ priorNonSelectionReasonEnded ∧ interestedCorporationElects ∧ ministerAgrees ∧ replacementCategoryILandOutsideRadius ∧ incomingArea = outgoingArea

def categoryIIDescriptionDuty152
    (governmentOrderDescribesCategoryIILand updatedFollowingRegime : Prop) : Prop :=
  governmentOrderDescribesCategoryIILand ∧ updatedFollowingRegime

def categoryIIRiverAndStrip153
    (withinCategoryIPerimeter namedRiverBed qualifyingShoreStrip outsideVillageException : Prop) : Prop :=
  withinCategoryIPerimeter ∧ (namedRiverBed ∨ (qualifyingShoreStrip ∧ outsideVillageException))

def shoreStripAccess154
    (coveredStrip navigatingNamedRiverOrCoast crossingStrip : Prop) : Prop :=
  coveredStrip ∧ (navigatingNamedRiverOrCoast ∨ crossingStrip)

def categoryIIDevelopment155
    (authorizedDeveloper meetsApplicableLaws : Prop) : Prop :=
  authorizedDeveloper ∧ meetsApplicableLaws

def developmentClassification156
    (categoryIILand preventsBeneficiaryHarvestRights limitedPreDevelopmentResearch : Prop) : Prop :=
  categoryIILand ∧ preventsBeneficiaryHarvestRights ∧ ¬ limitedPreDevelopmentResearch

def nonBeneficiaryRegulation157
    (activityNotDirectlyPreDevelopment authorizedNonBeneficiaryActivity interferenceOrReasonableExpectation : Prop) : Prop :=
  activityNotDirectlyPreDevelopment ∧ authorizedNonBeneficiaryActivity ∧ interferenceOrReasonableExpectation

def developmentNotice158
    (governmentDecisionInCategoryII noticeToInterestedCorporation reproducesSection159 : Prop) : Prop :=
  governmentDecisionInCategoryII → noticeToInterestedCorporation ∧ reproducesSection159

def categoryIIReplacementProcedure159
    (proposedLandSimilarSoFarAsPossible contiguousToCategoryII considersCorporationPreference : Prop) (proposedArea takenArea : Nat) : Prop :=
  proposedLandSimilarSoFarAsPossible ∧ contiguousToCategoryII ∧ considersCorporationPreference ∧ proposedArea = 2 * takenArea

def categoryIIFlowAuthority160
    (eligibleAuthority categoryIIRiver conformsGeneralLaw : Prop) : Prop :=
  eligibleAuthority ∧ categoryIIRiver ∧ conformsGeneralLaw

def categoryIFlowRestriction161
    (exceedsPriorHighestRecordedLevel coveredDirectBenefitService : Prop) : Prop :=
  (¬ exceedsPriorHighestRecordedLevel ∨ coveredDirectBenefitService)

def agreementPriority162
    (coveredAgreementProject coveredSection8Provision : Prop) : Prop :=
  coveredAgreementProject ∧ coveredSection8Provision

def noSeparateLandConsentOrExpropriation163
    (coveredSection160FlowChange : Prop) : Prop :=
  coveredSection160FlowChange

def beneficiaryRightsSubjectToDevelopment164
    (categoryII dulyAuthorizedDevelopment meetsApplicableLaw : Prop) : Prop :=
  categoryII ∧ dulyAuthorizedDevelopment ∧ meetsApplicableLaw

def categoryIIServitudeNoCompensation165
    (categoryII serviceUnder126Or138 servitudeForService : Prop) : Prop :=
  categoryII ∧ serviceUnder126Or138 ∧ servitudeForService

def explorationNonDevelopment166
    (categoryII enumeratedExplorationOrSurveyActivity : Prop) : Prop :=
  categoryII ∧ enumeratedExplorationOrSurveyActivity

def soapstonePermitEligibility167
    (inuitBeneficiary interestedInuitLandholdingCorporation interestedLocalInuitCooperative traditionalInuitArtsAndCrafts : Prop) : Prop :=
  (inuitBeneficiary ∨ interestedInuitLandholdingCorporation ∨ interestedLocalInuitCooperative) ∧ traditionalInuitArtsAndCrafts

def soapstonePermitGrant168
    (ministerGranted compliesWithConditionsAndRegulations : Prop) : Prop :=
  ministerGranted ∧ compliesWithConditionsAndRegulations

def soapstoneClaimGeometry169
    (squareOrRectangle meetsPrescribedGroundMarking : Prop) (longestSideMetres : Nat) : Prop :=
  squareOrRectangle ∧ meetsPrescribedGroundMarking ∧ longestSideMetres ≤ 400

def soapstonePermitApplication170
    (writtenToMinister includesNameAndResidence acceptableSketchIncludesLocationShapeAreaAndDimensions : Prop) : Prop :=
  writtenToMinister ∧ includesNameAndResidence ∧ acceptableSketchIncludesLocationShapeAreaAndDimensions

def soapstonePermitTerm171
    (qualifyingPermit : Prop) (durationYears : Nat) : Prop :=
  qualifyingPermit ∧ durationYears = 1

def soapstonePermitZone172
    (outcrop easilyAccessibleToBeneficiaries : Prop) : Prop :=
  outcrop ∧ easilyAccessibleToBeneficiaries

def soapstoneCancellation173
    (coveredPermit otherMiningTitleRegistered holderNotified : Prop) (daysNotice : Nat) : Prop :=
  coveredPermit ∧ otherMiningTitleRegistered ∧ holderNotified ∧ 30 ≤ daysNotice

def commercialCuttingProgram174
    (categoryII programBasedOnDepartmentPlan considersBeneficiaryHarvestActivities : Prop) : Prop :=
  categoryII ∧ programBasedOnDepartmentPlan ∧ considersBeneficiaryHarvestActivities


def expropriatorMustProveBenefit133 (deemedDirectBenefit : Prop) : Prop :=
  ¬ deemedDirectBenefit

def replacementChoiceArea135 (chosenArea takenArea : Nat) : Prop := chosenArea = takenArea

def landProcedureLimitDays135 : Nat := 120

def moneyCompensationFallback135 (noAgreementOnReplacement : Prop) (daysSinceStart : Nat) :
    Prop :=
  noAgreementOnReplacement ∧ 120 ≤ daysSinceStart

inductive DisputeForum137
  | tribunal | agreedFinalArbitration
  deriving DecidableEq

def disputeForum137 (agreedFinalBindingArbitration : Bool) : DisputeForum137 :=
  if agreedFinalBindingArbitration then .agreedFinalArbitration else .tribunal

def categoryIIAreaTenthsOfSquareKm152 : Nat := 815968

def shoreStripWidthCentimetres153 : Nat := 6096

def villageCarveoutDistanceMetres153 : Nat := 1600

def replacementChoice159 (contiguousToCategoryII : Prop) (chosenArea takenArea : Nat) : Prop :=
  contiguousToCategoryII ∧ chosenArea = takenArea

def categoryIIDevelopmentMayProceed159 (procedureStarted : Prop) (elapsedDays : Nat) : Prop :=
  procedureStarted ∧ 60 ≤ elapsedDays

def governmentChoiceFallback159 (corporationDidNotChoose agreesToBindingArbitration : Prop)
    (elapsedDays : Nat) : Prop :=
  corporationDidNotChoose ∧ ¬ agreesToBindingArbitration ∧ 120 ≤ elapsedDays

def damageLiability161 (shoreFacilitiesInstallationsOrRelatedRightsAffectedByLevelChange : Prop) :
    Prop := shoreFacilitiesInstallationsOrRelatedRightsAffectedByLevelChange

def unreasonableHarvestConflictBar166 (enumeratedActivity unreasonableConflictWithBeneficiaryHarvest :
    Prop) : Prop :=
  enumeratedActivity ∧ unreasonableConflictWithBeneficiaryHarvest

end QuebecLaw.JamesBayLandRegime.Provisions136To180
