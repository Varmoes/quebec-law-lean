namespace QuebecLaw.JamesBayLandRegime.Provisions226To279

/-- R-13.1, s. 191.23. Compensation exclusion for qualifying services of direct benefit. -/
def directServiceCompensationExcluded (qualifiedServitudeOrTaking listedService directBenefit : Prop) : Prop :=
  qualifiedServitudeOrTaking ∧ listedService ∧ directBenefit

/-- R-13.1, s. 191.24. Potential and future benefit considerations. -/
def directBenefitConsiderationsPresent (potentialCommunityUse futureCommunityAdvantage futureLandBenefit : Prop) : Prop :=
  potentialCommunityUse ∨ futureCommunityAdvantage ∨ futureLandBenefit

/-- R-13.1, s. 191.25. Two specified direct-benefit routes. -/
def serviceDirectBenefitEstablishedByListedClass (expresslyRequestedPublicService essentialServiceUsedToImproveQualityOfLife : Prop) : Prop :=
  expresslyRequestedPublicService ∨ essentialServiceUsedToImproveQualityOfLife

/-- R-13.1, s. 191.26. Notice must state whether direct benefit exists. -/
def expropriationNoticeContentsComply (statesWhetherServiceDirectlyBenefits : Prop) : Prop :=
  statesWhetherServiceDirectlyBenefits

/-- R-13.1, s. 191.27. Double-area proposal after disagreement. -/
def replacementLandAreaProposal (areaTaken : Nat) : Nat :=
  2 * areaTaken

/-- R-13.1, s. 191.28. 60-day waiting period from §191.27(d) start. -/
def serviceTakingWaitingPeriodElapsed (daysFromProcessStart : Nat) : Prop :=
  60 ≤ daysFromProcessStart

/-- R-13.1, s. 191.29. Tribunal route unless final binding arbitration agreed. -/
def compensationIssueGoesToTribunal (directBenefitDisagreement monetaryCompensationDisagreement arbitrationAgreement : Prop) : Prop :=
  (directBenefitDisagreement ∨ monetaryCompensationDisagreement) ∧ ¬ arbitrationAgreement

/-- R-13.1, s. 191.30. Taken lands become Category III and selected replacement lands become Category I-N. -/
def reclassificationForTakingAndReplacement : String × String :=
  ("Category III", "Category I-N")

/-- R-13.1, s. 191.31. Reclassification election prerequisites. -/
def naskapiReclassificationElectionAvailable (landNoLongerRequired compensatedInLand serviceDeclaredDirectBenefit : Prop) : Prop :=
  landNoLongerRequired ∧ (compensatedInLand ∨ serviceDeclaredDirectBenefit)

/-- R-13.1, s. 191.32. Retention of State property held on January 31, 1978. -/
def legacyPublicInstallationOwnershipRetained (publicServiceUse ownedByStateAtCutoff : Prop) : Prop :=
  publicServiceUse ∧ ownedByStateAtCutoff

/-- R-13.1, s. 191.33. Legacy grant continuation for same purpose. -/
def legacyOccupancyAuthorizationContinues (governmentGrantBeforeCutoff samePurpose withinTerm : Prop) : Prop :=
  governmentGrantBeforeCutoff ∧ samePurpose ∧ withinTerm

/-- R-13.1, s. 191.34. Prior-mining-title land use gate. -/
def legacyMiningLandUseAvailable (qualifyingPriorTitle adjacentOrSurrounded necessaryForExercise conformsToApplicableLaw : Prop) : Prop :=
  qualifyingPriorTitle ∧ adjacentOrSurrounded ∧ necessaryForExercise ∧ conformsToApplicableLaw

/-- R-13.1, s. 191.35. Consent and compensation gate in Category I-N. -/
def mineralRightsExerciseOrdinaryGate (localGovernmentConsent agreedCompensationPaid : Prop) : Prop :=
  localGovernmentConsent ∧ agreedCompensationPaid

/-- R-13.1, s. 191.36. Listed legacy extension exception to consent. -/
def legacyMineralConsentException (holderUnderSection19134 extensionOfMineralizationCovered : Prop) : Prop :=
  holderUnderSection19134 ∧ extensionOfMineralizationCovered

/-- R-13.1, s. 191.37. Ownership grant to Naskapi local government. -/
def traditionalDepositGranted (categoryIN qualifyingTraditionalMaterial : Prop) : Prop :=
  categoryIN ∧ qualifyingTraditionalMaterial

/-- R-13.1, s. 191.38. Compliant permit cannot be withheld. -/
def personalCommunityMaterialsPermitGate (applicableRulesMet : Prop) : Prop :=
  applicableRulesMet

/-- R-13.1, s. 191.39. Forest-use entitlement for personal or community purposes. -/
def beneficiaryForestUseEntitlement (naskapiBeneficiary categoryIN personalOrCommunityUse : Prop) : Prop :=
  naskapiBeneficiary ∧ categoryIN ∧ personalOrCommunityUse

/-- R-13.1, s. 191.40. Exclusive local-government exercise directly or by its authorized persons. -/
def commercialForestActorAuthorized (localGovernment authorizedByLocalGovernment : Prop) : Prop :=
  localGovernment ∨ authorizedByLocalGovernment

/-- R-13.1, s. 191.41. General conformance subject to §§191.39–191.40. -/
def forestUseStandardsApply (exploitationOfCategoryINForest reservedRightsAlterApplication : Prop) : Prop :=
  exploitationOfCategoryINForest ∧ ¬ reservedRightsAlterApplication

/-- R-13.1, s. 191.42. Legacy non-beneficiary residence until rights expire. -/
def legacyNonbeneficiaryResidenceContinues (residentOnCutoff occupancyOrResidenceRightUnexpired : Prop) : Prop :=
  residentOnCutoff ∧ occupancyOrResidenceRightUnexpired

/-- R-13.1, s. 191.43. Ordinary bylaw route for non-beneficiaries. -/
def ordinaryNonbeneficiaryResidencePermitted (authorizedByApplicableBylaw : Prop) : Prop :=
  authorizedByApplicableBylaw

/-- R-13.1, s. 191.44. Spouse and first-degree family residence permission. -/
def familyCategoryINResidenceAuthorized (marriedToBeneficiary familyMemberFirstDegree : Prop) : Prop :=
  marriedToBeneficiary ∨ familyMemberFirstDegree

/-- R-13.1, s. 191.45. Public access to listed public infrastructure and land. -/
def publicCategoryINAccessAvailable (listedInfrastructureOrPublicLand : Prop) : Prop :=
  listedInfrastructureOrPublicLand

/-- R-13.1, s. 191.46. Two statutory access routes. -/
def additionalCategoryINAccessFromResidenceOrPublicFunction (authorizedResident authorizedPublicFunction : Prop) : Prop :=
  authorizedResident ∨ authorizedPublicFunction

/-- R-13.1, s. 191.47. Default beneficiary access with statutory exceptions. -/
def defaultCategoryINAccessAvailable (naskapiBeneficiary statutoryAccessException : Prop) : Prop :=
  naskapiBeneficiary ∨ statutoryAccessException

/-- R-13.1, s. 191.48. Statutory starting area. -/
def categoryIINStatutorySquareKilometres : Nat :=
  4144

/-- R-13.1, s. 191.49. 152.4-metre roadside strip for qualifying roads. -/
def includedRoadsideStripWidthDecimetres : Nat :=
  1524

/-- R-13.1, s. 191.50. Beneficiary or village authorization on covered strips. -/
def roadsideCommercialEligibility (naskapiBeneficiary villageAuthorization : Prop) : Prop :=
  naskapiBeneficiary ∨ villageAuthorization

/-- R-13.1, s. 191.51. Compensation trigger. -/
def categoryIINAppropriationCompensationAvailable (appropriatedForDevelopment : Prop) : Prop :=
  appropriatedForDevelopment

/-- R-13.1, s. 191.52. Development classification, excluding statutory pre-development. -/
def categoryIINDevelopmentClass (preventsStatutoryHarvesting qualifyingPreDevelopment : Prop) : Prop :=
  preventsStatutoryHarvesting ∧ ¬ qualifyingPreDevelopment

/-- R-13.1, s. 191.53. Regulatory power for interference with beneficiary rights. -/
def nonbeneficiaryInterferenceRegulationAvailable (authorizedNonbeneficiaryActivity interferenceOrReasonableRisk preDevelopmentRelated : Prop) : Prop :=
  authorizedNonbeneficiaryActivity ∧ interferenceOrReasonableRisk ∧ ¬ preDevelopmentRelated

/-- R-13.1, s. 191.54. Notice of development decision and reproduction of §191.55. -/
def naskapiVillageDevelopmentNoticeComplies (villageNotified reproducesSection19155 : Prop) : Prop :=
  villageNotified ∧ reproducesSection19155

/-- R-13.1, s. 191.55. Double proposal and equal selected replacement area, on disagreement route. -/
def replacementDevelopmentLandSizesComply (areaTaken areaProposed areaSelected : Nat) : Prop :=
  areaProposed = 2 * areaTaken ∧ areaSelected = areaTaken

/-- R-13.1, s. 191.56. Public legal authority gate. -/
def categoryIINRiverAuthorityGate (competentActor applicableLawsComplied : Prop) : Prop :=
  competentActor ∧ applicableLawsComplied

/-- R-13.1, s. 191.57. Legal exception to the recorded-level ceiling for a qualifying service. -/
def categoryINLevelLimitGate (aboveRecordedMaximum qualifyingDirectBenefitService : Prop) : Prop :=
  aboveRecordedMaximum → qualifyingDirectBenefitService

/-- R-13.1, s. 191.58. Legal exemption from expropriation and consent for covered action. -/
def statutoryRiverConsentException (coveredFlowRegulation : Prop) : Prop :=
  coveredFlowRegulation

/-- R-13.1, s. 191.59. Covered beneficiary rights subject to authorized Category II-N development in compliance with applicable law. -/
def categoryIINDevelopmentPriorityApplies (coveredBeneficiaryRight authorizedDevelopmentInCompliance : Prop) : Prop :=
  coveredBeneficiaryRight ∧ authorizedDevelopmentInCompliance

/-- R-13.1, s. 191.60. Uncompensated servitude for §191.19 services. -/
def categoryIINServiceServitudeWithoutCompensation (categoryIIN qualifyingService : Prop) : Prop :=
  categoryIIN ∧ qualifyingService

/-- R-13.1, s. 191.61. Excluded development classes. -/
def explorationOrSurveyOutsideDevelopmentClass (categoryIIN mineralExplorationOrTechnicalSurvey : Prop) : Prop :=
  categoryIIN ∧ mineralExplorationOrTechnicalSurvey

/-- R-13.1, s. 191.62. Beneficiary application route through village for traditional use. -/
def traditionalSoapstonePermitApplicationAvailable (beneficiary traditionalArtsPurpose throughVillage : Prop) : Prop :=
  beneficiary ∧ traditionalArtsPurpose ∧ throughVillage

/-- R-13.1, s. 191.63. Competent Minister and regulatory terms. -/
def traditionalPermitIssuanceComplies (issuedByMinister governmentConditionsMet : Prop) : Prop :=
  issuedByMinister ∧ governmentConditionsMet

/-- R-13.1, s. 191.64. Parcel shape and size gate. -/
def traditionalPermitGeometryComplies (squareOrRectangle statutorySizeLimitMet : Prop) : Prop :=
  squareOrRectangle ∧ statutorySizeLimitMet

/-- R-13.1, s. 191.65. Written filing, identity, residence and required sketch. -/
def traditionalPermitApplicationContentsComply (writtenToMinister applicantIdentityAndResidence qualifyingSketch : Prop) : Prop :=
  writtenToMinister ∧ applicantIdentityAndResidence ∧ qualifyingSketch

/-- R-13.1, s. 191.66. One-year permit term. -/
def traditionalSoapstonePermitTermYears : Nat :=
  1

/-- R-13.1, s. 191.67. Accessibility gate for covered outcrops. -/
def traditionalPermitZoneEligible (outcropAccessibleToBeneficiaries : Prop) : Prop :=
  outcropAccessibleToBeneficiaries

/-- R-13.1, s. 191.68. Possible cancellation after competing title registration and 30-day notice. -/
def traditionalPermitCancellationAvailable (competingNonSoapstoneTitleRegistered noticeToHolder : Prop) (advanceNoticeDays : Nat) : Prop :=
  competingNonSoapstoneTitleRegistered ∧ noticeToHolder ∧ 30 ≤ advanceNoticeDays

/-- R-13.1, s. 191.69. Management plans must account for harvesting activities. -/
def commercialForestPlanComplies (planConsidersStatutoryHarvesting : Prop) : Prop :=
  planConsidersStatutoryHarvesting

/-- R-13.1, s. 191.70. Access based on compatible right or statutory duty, subject to beneficiary rights. -/
def categoryIINAccessForLawfulFunctions (beneficiaryRightsRespected compatibleRightOrStatutoryDuty : Prop) : Prop :=
  beneficiaryRightsRespected ∧ compatibleRightOrStatutoryDuty

/-- R-13.1, s. 191.71. Authorization gate for covered activities with statutory exception. -/
def categoryIINMinisterialAuthorizationRequired (listedActivity qualifyingNoSubstantialFieldWork : Prop) : Prop :=
  listedActivity ∧ ¬ qualifyingNoSubstantialFieldWork

/-- R-13.1, s. 192. Agreement citations as section and paragraph pairs. -/
def agreementClausesWithPriority : List (Nat × String) :=
  [(4, "4.4"), (4, "5.4"), (4, "6.1.2"), (4, "6.3.2"), (4, "7.4"), (4, "7.5"), (4, "7.6"), (4, "8.7"), (8, "8.1.3")]

/-- R-13.1, s. 193. Agreement-conditioned authority for La Grande (1975). -/
def laGrandeConstructionAuthorizationClass (authorizedHydroEntity substantiallyConformsToAgreement : Prop) : Prop :=
  authorizedHydroEntity ∧ substantiallyConformsToAgreement

/-- R-13.1, s. 194. Application to Government and its departments and agencies. -/
def actAppliesToGovernmentActor (government departmentOrAgency : Prop) : Prop :=
  government ∨ departmentOrAgency

end QuebecLaw.JamesBayLandRegime.Provisions226To279
