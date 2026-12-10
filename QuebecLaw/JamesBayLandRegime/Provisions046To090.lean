namespace QuebecLaw.JamesBayLandRegime.Provisions046To090

/-- Section 43. Monetary fallback when replacement land selection remains unresolved at deadline. -/
def CategoryOneReplacementDefaultsToMoney
    (selectionAgreementReached : Prop) (daysSinceProcedureStarted : Nat) : Prop :=
  ¬ selectionAgreementReached ∧ 120 ≤ daysSinceProcedureStarted

/-- Section 44. Covered service projects may proceed after the sixty-day waiting period. -/
def CategoryOnePublicServiceWorkTimingSatisfied
    (coveredServitudeOrTaking : Prop) (daysSinceProcedureStarted : Nat) : Prop :=
  coveredServitudeOrTaking ∧ 60 ≤ daysSinceProcedureStarted

/-- Section 45. Tribunal decides specified disputes absent a binding arbitration agreement. -/
def CompensationDisputeTribunalRouteApplies
    (disputedDirectBenefitOrSuitableMoneyCompensation bindingArbitrationAgreement : Prop) : Prop :=
  disputedDirectBenefitOrSuitableMoneyCompensation ∧ ¬ bindingArbitrationAgreement

/-- Section 46. Special Category IB additional service powers. -/
def SpecialCategoryIBServicePowerApplies
    (specialCategoryIB authorizedPublicActor coveredAdditionalService : Prop) : Prop :=
  specialCategoryIB ∧ authorizedPublicActor ∧ coveredAdditionalService

/-- Section 47. Section 43 replacement land becomes Category I. -/
def SelectedReplacementBecomesCategoryOne
    (landSelectedUnder43 : Prop) : Prop :=
  landSelectedUnder43

/-- Section 48. Option to reclassify former expropriated land under conditions. -/
def ReclassificationElectionAvailable
    (localGovernment expropriatedLandNoLongerRequired landCompensationOrDirectBenefit : Prop) : Prop :=
  localGovernment ∧ expropriatedLandNoLongerRequired ∧ landCompensationOrDirectBenefit

/-- Section 49. State retains title to historic public service facilities. -/
def HistoricPublicInfrastructureRemainsStateProperty
    (publicServiceBuildingsOrInstallations belongedToStateOnNovember11_1975 : Prop) : Prop :=
  publicServiceBuildingsOrInstallations ∧ belongedToStateOnNovember11_1975

/-- Section 50. Covered historical occupation continues for original purpose. -/
def HistoricCategoryOneOccupationMayContinue
    (coveredPreNovember11_1975Grant categoryOneLand samePurpose : Prop) : Prop :=
  coveredPreNovember11_1975Grant ∧ categoryOneLand ∧ samePurpose

/-- Section 51. Historical permit scope for named Société. -/
def HistoricCategoryOneExplorationAuthorityApplies
    (societeDeveloppementBaieJames approvedBeforeNovember11_1975 categoryOneLand actsWithinPermit : Prop) : Prop :=
  societeDeveloppementBaieJames ∧ approvedBeforeNovember11_1975 ∧ categoryOneLand ∧ actsWithinPermit

/-- Section 52. Historical mining title gate. -/
def HistoricCategoryOneMiningTitleRecognized
    (coveredMiningRightGrantedBeforeNovember11_1975 categoryOneLand : Prop) : Prop :=
  coveredMiningRightGrantedBeforeNovember11_1975 ∧ categoryOneLand

/-- Section 53. Local consent and agreed compensation for covered rights exercise, accounting for consent exceptions. -/
def CategoryOneMineralRightsRequirementsSatisfied
    (coveredCategoryOneMineralOrSubsurfaceExercise localConsent obtainedAgreedCompensationPayment statutoryConsentException : Prop) : Prop :=
  coveredCategoryOneMineralOrSubsurfaceExercise → (localConsent ∨ statutoryConsentException) ∧ obtainedAgreedCompensationPayment

/-- Section 54. Consent exception for covered extension near legacy mining rights. -/
def ExistingMiningRightConsentExceptionApplies
    (rightsHolderUnder51Or52 extensionOfMineralizationNearCoveredLand : Prop) : Prop :=
  rightsHolderUnder51Or52 ∧ extensionOfMineralizationNearCoveredLand

/-- Section 55. Local government receives full ownership of specified deposits. -/
def CategoryOneTraditionalMaterialOwnedByLocalGovernment
    (categoryOneLand depositForCoveredTraditionalArtsAndCrafts : Prop) : Prop :=
  categoryOneLand ∧ depositForCoveredTraditionalArtsAndCrafts

/-- Section 56. Requires Ministerial permit for covered use. -/
def LocalGovernmentEarthworksPermitRequired
    (interestedLocalGovernment coveredMaterialForPersonalOrCommunityUse : Prop) : Prop :=
  interestedLocalGovernment ∧ coveredMaterialForPersonalOrCommunityUse

/-- Section 57. Beneficiaries may use Category I forest for specified purposes. -/
def PersonalOrCommunityForestUseEntitlement
    (creeBeneficiary categoryOneForestUse personalNeedOrCommunityPurpose : Prop) : Prop :=
  creeBeneficiary ∧ categoryOneForestUse ∧ personalNeedOrCommunityPurpose

/-- Section 58. Exclusive commercial right exercised directly or through authorized persons. -/
def CategoryOneCommercialForestExerciseAuthorized
    (categoryOneCommercialForestUse localGovernmentOrItsAuthorizedPerson : Prop) : Prop :=
  categoryOneCommercialForestUse ∧ localGovernmentOrItsAuthorizedPerson

/-- Section 59. Forest use subject to applicable general rules, read with §§57–58. -/
def CategoryOneForestComplianceSatisfied
    (coveredForestExploitation generalLawsAndStandardsMet : Prop) : Prop :=
  coveredForestExploitation → generalLawsAndStandardsMet

/-- Section 60. Historic resident may remain through occupancy right expiry. -/
def HistoricNonbeneficiaryMayRemain
    (nonbeneficiary residentOnCategoryOneLandOnNovember11_1975 occupancyRightUnexpired : Prop) : Prop :=
  nonbeneficiary ∧ residentOnCategoryOneLandOnNovember11_1975 ∧ occupancyRightUnexpired

/-- Section 61. Mandatory authorization by applicable by-law for specified duties or studies. -/
def NonbeneficiaryResidenceBylawMustAuthorize
    (localGovernmentApproves qualifyingDutiesOrStudies noSignificantDemographicChange : Prop) : Prop :=
  localGovernmentApproves ∧ qualifyingDutiesOrStudies ∧ noSignificantDemographicChange

/-- Section 62. Residence right for covered spouses and first-degree family. -/
def BeneficiaryFamilyResidenceAuthorized
    (marriedToCreeBeneficiary firstDegreeFamilyMemberCoveredBySection : Prop) : Prop :=
  marriedToCreeBeneficiary ∨ firstDegreeFamilyMemberCoveredBySection

/-- Section 63. Public access to covered facilities and places. -/
def PublicAccessEntitlement
    (coveredPublicInfrastructureOrLand : Prop) : Prop :=
  coveredPublicInfrastructureOrLand

/-- Section 64. Four additional access routes. -/
def AdditionalCategoryOneAccessAvailable
    (authorizedResident qualifyingPublicFunctionOrWork miningRightsOrRelatedActivities directlyAuthorizedByBandOrVillage : Prop) : Prop :=
  authorizedResident ∨ qualifyingPublicFunctionOrWork ∨ miningRightsOrRelatedActivities ∨ directlyAuthorizedByBandOrVillage

/-- Section 65. Default restriction on access with statutory exceptions. -/
def CategoryOneAccessRestricted
    (categoryOneLand creeBeneficiary exceptionUnder63Or64 : Prop) : Prop :=
  categoryOneLand ∧ ¬ creeBeneficiary ∧ ¬ exceptionUnder63Or64

/-- Section 66. Total Category II area in tenths of square kilometres. -/
def CategoryTwoLandAreaTenthsOfSquareKilometre
    (area : Nat) : Prop :=
  area = 699952

/-- Section 67. Nonexhaustive classes of Category II territory. -/
def CategoryTwoCoverageSatisfied
    (designatedRoadStrip designatedWaterbedOrShoreStrip coveredIntertidalZone : Prop) : Prop :=
  designatedRoadStrip ∨ designatedWaterbedOrShoreStrip ∨ coveredIntertidalZone

/-- Section 68. Beneficiaries or Cree village authorizees can operate in covered road strips. -/
def CommercialRoadStripFacilityAuthorized
    (coveredRoadStrip creeBeneficiary authorizedByCreeVillage : Prop) : Prop :=
  coveredRoadStrip ∧ (creeBeneficiary ∨ authorizedByCreeVillage)

/-- Section 69. Beneficiaries or Cree village authorizees can operate in covered shore strips. -/
def CommercialShoreStripFacilityAuthorized
    (coveredShoreStrip creeBeneficiary authorizedByCreeVillage : Prop) : Prop :=
  coveredShoreStrip ∧ (creeBeneficiary ∨ authorizedByCreeVillage)

/-- Section 70. Development right for named bodies and duly authorized persons subject to law. -/
def CategoryTwoDevelopmentRightAvailable
    (coveredAuthorizedActor applicableLawsAndRegulationsSatisfied : Prop) : Prop :=
  coveredAuthorizedActor ∧ applicableLawsAndRegulationsSatisfied

/-- Section 71. Development classification excludes pre-development. -/
def CategoryTwoActivityCountsAsDevelopment
    (preventsBeneficiaryHarvestActivity qualifiesAsPredevelopment : Prop) : Prop :=
  preventsBeneficiaryHarvestActivity ∧ ¬ qualifiesAsPredevelopment

/-- Section 72. Government regulatory and enforcement authority subject to pre-development exception. -/
def NonbeneficiaryRightsRegulationAvailable
    (concernsNonbeneficiaryRights directlyRelatesToPredevelopment : Prop) : Prop :=
  concernsNonbeneficiaryRights ∧ ¬ directlyRelatesToPredevelopment

/-- Section 73. Village notice including text of replacement procedure. -/
def CategoryTwoDevelopmentNoticeSatisfied
    (governmentDecidedDevelopment villageNotified noticeReproducesSection74 : Prop) : Prop :=
  governmentDecidedDevelopment → villageNotified ∧ noticeReproducesSection74

/-- Section 74. Government selection from proposed lands if village misses deadline absent arbitration agreement. -/
def CategoryTwoReplacementChosenByGovernment
    (villageExercisedSelectionInTime finalBindingArbitrationAgreed : Prop) (daysSinceCommunication : Nat) : Prop :=
  ¬ villageExercisedSelectionInTime ∧ ¬ finalBindingArbitrationAgreed ∧ 120 ≤ daysSinceCommunication

/-- Section 75. Right of covered bodies to modify or regulate river flow subject to general rules. -/
def RiverFlowRegulationRightAvailable
    (authorizedPublicActor generalLawsAndRegulationsSatisfied : Prop) : Prop :=
  authorizedPublicActor ∧ generalLawsAndRegulationsSatisfied

/-- Section 76. Highest-recorded level restriction and exception for directly beneficial services. -/
def CategoryOneWaterLevelIncreaseAllowed
    (aboveHighestRecorded directBenefitCoveredService : Prop) : Prop :=
  ¬ aboveHighestRecorded ∨ directBenefitCoveredService

/-- Section 77. Agreement provisions take precedence over §§75–76 for covered projects. -/
def AgreementHydroelectricProvisionsPrevail
    (specifiedAgreementProvision qualifyingProject : Prop) : Prop :=
  specifiedAgreementProvision ∧ qualifyingProject

/-- Section 78. Covered flow work need not obtain consent or expropriate under this Act. -/
def RiverFlowActTakingRequirementsDispensedWith
    (coveredSection75FlowModificationOrRegularization : Prop) : Prop :=
  coveredSection75FlowModificationOrRegularization

/-- Section 79. Specified public rights qualify harvesting guarantees. -/
def HarvestingGuaranteesSubjectToPublicRights
    (beneficiaryRightUnderD131 conflictingCoveredPublicRight : Prop) : Prop :=
  beneficiaryRightUnderD131 ∧ conflictingCoveredPublicRight

/-- Section 80. Covered servitudes may be established without compensation. -/
def CategoryTwoServiceServitudeNoCompensation
    (categoryTwoLand coveredServiceUnder35Or46 : Prop) : Prop :=
  categoryTwoLand ∧ coveredServiceUnder35Or46

/-- Section 81. Historical exploration permits on Category II lands retain covered scope. -/
def HistoricCategoryTwoExplorationAuthorityApplies
    (societeDeveloppementBaieJames approvedBeforeNovember11_1975 categoryTwoLand actsWithinPermit : Prop) : Prop :=
  societeDeveloppementBaieJames ∧ approvedBeforeNovember11_1975 ∧ categoryTwoLand ∧ actsWithinPermit

/-- Section 82. Excluded from development and corresponding compensation, subject to avoiding unreasonable harvesting conflicts. -/
def CategoryTwoExplorationSurveyDevelopmentExclusion
    (coveredMineralExplorationOrTechnicalSurvey categoryTwoLand : Prop) : Prop :=
  coveredMineralExplorationOrTechnicalSurvey ∧ categoryTwoLand

/-- Section 83. Eligibility for no-fee permit that Minister must not unduly refuse. -/
def TraditionalSoapstonePermitEligible
    (creeBeneficiary traditionalArtsAndCraftsUse : Prop) : Prop :=
  creeBeneficiary ∧ traditionalArtsAndCraftsUse

/-- Section 84. Issuance according to Government regulations and conditions. -/
def TraditionalSoapstonePermitConditionsSatisfied
    (conditionsAndRegulationsEstablishedByGovernmentMet : Prop) : Prop :=
  conditionsAndRegulationsEstablishedByGovernmentMet

/-- Section 85. Shape, four-hundred-metre cap and prescribed marking. -/
def TraditionalSoapstonePermitLandDimensionsSatisfied
    (squareOrRectangle markingComplianceVerified : Prop) (longestSideMetres : Nat) : Prop :=
  squareOrRectangle ∧ markingComplianceVerified ∧ longestSideMetres ≤ 400

/-- Section 86. Written application with identity and satisfactory sketch. -/
def TraditionalSoapstonePermitFilingSatisfied
    (writtenApplicationToMinister applicantNameAndResidence includedSatisfactorySketch : Prop) : Prop :=
  writtenApplicationToMinister ∧ applicantNameAndResidence ∧ includedSatisfactorySketch

/-- Section 87. One-year permit term. -/
def TraditionalSoapstonePermitTerm
    (years : Nat) : Prop :=
  years = 1

end QuebecLaw.JamesBayLandRegime.Provisions046To090
