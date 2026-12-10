namespace QuebecLaw.EnvironmentQuality.HistoricalWaterworksApplication

/-- The archived text is applicable if independently verified for the historical case, or
via the identification note's preservation of Chapter III for an unexpired authorization. -/
structure HistoricalScope where
  verifiedHistoricalApplication : Prop
  authorizationIssuedForFiveYearPlan : Prop
  authorizationTermUnexpired : Prop

def applicable (scope : HistoricalScope) (chapterIII : Bool) : Prop :=
  scope.verifiedHistoricalApplication ∨
    (chapterIII = true ∧ scope.authorizationIssuedForFiveYearPlan ∧ scope.authorizationTermUnexpired)

/-- Use a major section number and a decimal suffix, when present in this edition. -/
def limitedNonMunicipalScope (sectionNumber : Nat) (suffix : Option Nat) : Prop :=
  (3 ≤ sectionNumber ∧ sectionNumber < 9) ∨
    (sectionNumber = 9 ∧ suffix.getD 0 ≤ 4) ∨
    (20 ≤ sectionNumber ∧ sectionNumber ≤ 24 ∧ suffix = none)

def applicationToProject1 (scope : HistoricalScope)
    (municipalityOwns otherEligibleOwner waterworksOrSewerProject : Prop) (sectionNumber : Nat) (suffix : Option Nat) : Prop :=
  applicable scope false ∧ waterworksOrSewerProject ∧
    (municipalityOwns ∨ (otherEligibleOwner ∧ limitedNonMunicipalScope sectionNumber suffix))

def agriculturalPropertyIncluded2 (scope : HistoricalScope)
    (reservedAreaOrAgriculturalZoneUnderP411 : Prop) : Prop :=
  applicable scope false ∧ (reservedAreaOrAgriculturalZoneUnderP411)

def temporaryCampApplies3 (scope : HistoricalScope)
    (workPurposeUnderOrdinaryBranch solelyPostFireTimberSalvage inListedTerritory : Prop) (occupiedMonthsInTwelve occupants : Nat) : Prop :=
  applicable scope false ∧ (occupiedMonthsInTwelve ≤ 6 ∧ inListedTerritory ∧ ((workPurposeUnderOrdinaryBranch ∧ occupants ≤ 80) ∨ solelyPostFireTimberSalvage))

def smallDrinkingWaterExemption4 (scope : HistoricalScope)
    (eligibleTreatmentOrStandaloneMainsProject : Prop) (personsServedBefore personsServedAfter : Nat) : Prop :=
  applicable scope false ∧ (eligibleTreatmentOrStandaloneMainsProject ∧ personsServedBefore ≤ 20 ∧ personsServedAfter ≤ 20)

def wastewaterOrStormWaterExemption5 (scope : HistoricalScope)
    (enumeratedWorkWithSpecificConditions likelyWastewaterDischarge likelyIncreasedCombinedOverflow : Prop) : Prop :=
  applicable scope false ∧ (enumeratedWorkWithSpecificConditions ∧ ¬ likelyWastewaterDischarge ∧ ¬ likelyIncreasedCombinedOverflow)

def campWorkExemption5_1 (scope : HistoricalScope)
    (qualifyingTemporaryCamp workEnumeratedForCamp : Prop) : Prop :=
  applicable scope false ∧ (qualifyingTemporaryCamp ∧ workEnumeratedForCamp)

def campPriorNotice5_2 (scope : HistoricalScope)
    (coordinatesOccupancyAndDates includedApplicableProfessionalCertificates : Prop) (occupants weeksBeforeWork : Nat) : Prop :=
  applicable scope false ∧ (occupants ≤ 20 ∨ (coordinatesOccupancyAndDates ∧ includedApplicableProfessionalCertificates ∧ 4 ≤ weeksBeforeWork))

def waterBodyOverride6 (scope : HistoricalScope)
    (coveredProject inWholeOrInPartInNamedSensitiveEnvironment : Prop) : Prop :=
  applicable scope false ∧ (coveredProject ∧ inWholeOrInPartInNamedSensitiveEnvironment)

def bottlingWorksExemption7 (scope : HistoricalScope)
    (qualifyingGroundwaterUseOrMarketing connectingMainsOrBottlingSystem : Prop) : Prop :=
  applicable scope false ∧ (qualifyingGroundwaterUseOrMarketing ∧ connectingMainsOrBottlingSystem)

def acceptanceStandard8 (scope : HistoricalScope)
    (coveredSection5Case replacesStormMainConnectedToCombinedSewer appliesSpecification112 : Prop) : Prop :=
  applicable scope false ∧ (coveredSection5Case ∧ replacesStormMainConnectedToCombinedSewer ∧ appliesSpecification112)

def excavationRecord9 (scope : HistoricalScope)
    (coveredExcavation activitiesReported samplingAndAccreditedAnalysisDone madeAvailableOnRequest : Prop) (retentionYears : Nat) : Prop :=
  applicable scope false ∧ (coveredExcavation ∧ activitiesReported ∧ samplingAndAccreditedAnalysisDone ∧ madeAvailableOnRequest ∧ 5 ≤ retentionYears)

def supervisionCertificate9_1 (scope : HistoricalScope)
    (qualifyingEngineerSupervises certifiesCompliance madeAvailableOnRequest : Prop) (daysAfterWork retentionYears : Nat) : Prop :=
  applicable scope false ∧ (qualifyingEngineerSupervises ∧ certifiesCompliance ∧ daysAfterWork ≤ 90 ∧ 10 ≤ retentionYears ∧ madeAvailableOnRequest)

def intakeEnvironmentalCompliance9_2 (scope : HistoricalScope)
    (coveredTemporaryCampWorks applicableEnvironmentalStandardsSatisfied : Prop) : Prop :=
  applicable scope false ∧ (coveredTemporaryCampWorks ∧ applicableEnvironmentalStandardsSatisfied)

def campClosingCompliance9_3 (scope : HistoricalScope)
    (permanentCampClosure infrastructureRemoved waterbodyBedRestored shoreStabilizedAndVegetated abandonedSystemAddressed : Prop) : Prop :=
  applicable scope false ∧ (permanentCampClosure ∧ infrastructureRemoved ∧ waterbodyBedRestored ∧ shoreStabilizedAndVegetated ∧ abandonedSystemAddressed)

def watercourseWithdrawalLimit9_4 (scope : HistoricalScope)
    (coveredWaterIntake : Prop) (instantaneousWithdrawal instantaneousStreamFlow : Nat) : Prop :=
  applicable scope false ∧ (coveredWaterIntake ∧ 100 * instantaneousWithdrawal ≤ 15 * instantaneousStreamFlow)

def municipalFiveYearPlanProject10 (scope : HistoricalScope)
    (municipalitySubmits qualifyingWork thirdPartyProject transferAfterFinalAcceptanceAgreement : Prop) : Prop :=
  applicable scope true ∧ (municipalitySubmits ∧ qualifyingWork ∧ (thirdPartyProject → transferAfterFinalAcceptanceAgreement))

def planInformation11 (scope : HistoricalScope)
    (coreInformationAndDocuments wastewaterOrStormWaterProject additionalInformationAndDocuments : Prop) : Prop :=
  applicable scope true ∧ (coreInformationAndDocuments ∧ (wastewaterOrStormWaterProject → additionalInformationAndDocuments))

def preliminaryCharacterization12 (scope : HistoricalScope)
    (priorListedActivityAtAffectedSite reportAttachedUnder3167 : Prop) : Prop :=
  applicable scope true ∧ (priorListedActivityAtAffectedSite → reportAttachedUnder3167)

def planSignature13 (scope : HistoricalScope)
    (qualifyingEngineerOrOtherLegallyAuthorizedSigner : Prop) : Prop :=
  applicable scope true ∧ (qualifyingEngineerOrOtherLegallyAuthorizedSigner)

def planResolution14 (scope : HistoricalScope)
    (certifiedResolution competentMunicipalityOrBorough identifiesAuthorizedFiler certifiesPlanningCompliance : Prop) : Prop :=
  applicable scope true ∧ (certifiedResolution ∧ competentMunicipalityOrBorough ∧ identifiesAuthorizedFiler ∧ certifiesPlanningCompliance)

def authorizationTerm15 (scope : HistoricalScope)
    (ministerIssuedUnderChapterIII : Prop) (durationYears : Nat) : Prop :=
  applicable scope true ∧ (ministerIssuedUnderChapterIII ∧ durationYears = 5)

def preWorkCertificate16 (scope : HistoricalScope)
    (obtainedBeforeWork qualifyingEngineer certifiesDrawingsAndSpecificationsConform applicableMunicipalRecipient receivedBeforeWork : Prop) : Prop :=
  applicable scope true ∧ (obtainedBeforeWork ∧ qualifyingEngineer ∧ certifiesDrawingsAndSpecificationsConform ∧ (applicableMunicipalRecipient → receivedBeforeWork))


def changedCampNotice5_2 (scope : HistoricalScope) (largerOccupancyOrLongerUse
    newNoticeAndCertificateSent : Prop) (weeksBeforeChange : Nat) : Prop :=
  applicable scope false ∧ largerOccupancyOrLongerUse ∧ newNoticeAndCertificateSent ∧
    4 ≤ weeksBeforeChange

/-- The section 9.4 lake metric is a change in level stated in centimetres. -/
def lakeWithdrawalLimit9_4 (scope : HistoricalScope) (coveredWaterIntake : Prop)
    (lakeLevelDropCm : Nat) : Prop :=
  applicable scope false ∧ coveredWaterIntake ∧ lakeLevelDropCm ≤ 15

def adjoiningActivityDisclosure12 (scope : HistoricalScope) (noChangeOfUse outsideDivisionIV21
    applicableAdjoiningActivityDisclosed : Prop) : Prop :=
  applicable scope true ∧ (noChangeOfUse ∧ outsideDivisionIV21 → applicableAdjoiningActivityDisclosed)

end QuebecLaw.EnvironmentQuality.HistoricalWaterworksApplication
