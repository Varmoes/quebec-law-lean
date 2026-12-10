namespace QuebecLaw.MunicipalPowers.Provisions071To105

-- Sections 59–65
def municipalNuisanceBylawPower (localMunicipality concernsNuisances : Prop) : Prop :=
  localMunicipality ∧ concernsNuisances

def nuisanceOffenceCrossReferenceApplies (section59BylawOffence : Prop) : Prop :=
  section59BylawOffence

def immovableNuisanceCrossReferencesApply (municipalityNotesNuisanceInOrOnImmovable : Prop) :
    Prop :=
  municipalityNotesNuisanceInOrOnImmovable

def publicObstacleRemovalAtExpenseGate (publicDomainObstacle failedToComplyWithApplicableBylaw :
    Prop) : Prop :=
  publicDomainObstacle ∧ failedToComplyWithApplicableBylaw

def municipalAnimalEnforcementDelegation (municipalAgreement concernsAnimalBylaw delegatedActor
    delegatedActorsEmployee : Prop) : Prop :=
  municipalAgreement ∧ concernsAnimalBylaw ∧ (delegatedActor ∨ delegatedActorsEmployee)

def firePreventionManagementDelegationGate (localMunicipality organizationAndManagement :
    Prop) : Prop :=
  localMunicipality ∧ organizationAndManagement

def alarmInterruptionEntryGate (peaceOfficerAuthorized entryToInterruptAlarm nonmunicipalImmovable
    noOnePresent : Prop) : Prop :=
  peaceOfficerAuthorized ∧ entryToInterruptAlarm ∧ nonmunicipalImmovable ∧ noOnePresent

def alarmFeeGate (amountSetBySection62Bylaw defectiveMalfunctioningOrInvalidActivation : Prop) :
    Prop :=
  amountSetBySection62Bylaw ∧ defectiveMalfunctioningOrInvalidActivation

-- Sections 66–78
def municipalPublicRoadJurisdiction (publicRoad federalOrProvincialAuthority : Prop) : Prop :=
  publicRoad ∧ ¬ federalOrProvincialAuthority

def externalPublicRoadMaintenanceAgreement (roadInTerritory notInMunicipalJurisdiction
    agreementWithManagingDepartmentOrBody : Prop) : Prop :=
  roadInTerritory ∧ notInMunicipalJurisdiction ∧ agreementWithManagingDepartmentOrBody

inductive MunicipalRoadBylawSubject
  | useOutsideHighwaySafetyCodePowers | encroachment | excavation | worksOverOrUnderRoad
  | numberingImmovables
  deriving DecidableEq

def roadBylawSubjectParagraph : MunicipalRoadBylawSubject → Nat
  | .useOutsideHighwaySafetyCodePowers => 1
  | .encroachment => 2
  | .excavation => 3
  | .worksOverOrUnderRoad => 4
  | .numberingImmovables => 5

def publicRoadAccessRuleComplies (landlocked onlyAccessInOtherMunicipality
    impairsMinisterialNoAccessServitude transportMinisterAuthorized : Prop) : Prop :=
  (landlocked ∨ onlyAccessInOtherMunicipality ∨ impairsMinisterialNoAccessServitude) →
    transportMinisterAuthorized

def publicRoadSnowPlacementAuthority (snowCoversPublicRoad ontoAdjoiningPrivateLand : Prop) :
    Prop :=
  snowCoversPublicRoad ∧ ontoAdjoiningPrivateLand

def privateRoadMaintenanceGate (abutters requesting : Nat)
    (privateRoadOpenToPublicWithPermission : Prop) : Prop :=
  privateRoadOpenToPublicWithPermission ∧ requesting ≤ abutters ∧ abutters < 2 * requesting

def municipalLightingFinancingTermAvailable (contractCoversConversionManagementAndMaintenance
    financingAndInstallmentTermsSpecified : Prop) : Prop :=
  contractCoversConversionManagementAndMaintenance ∧ financingAndInstallmentTermsSpecified

def secondRoadNoticeTiming (daysAfterFirst : Nat) : Prop := 60 < daysAfterFirst ∧ daysAfterFirst ≤ 90

def publicTrafficRoadAcquisitionGate (yearsOpen daysBetweenPublications : Nat)
    (noMunicipalTaxInPrecedingTenYears resolutionIdentifiesRoad requiredCertifiedDescriptionFiled
      noticesComply : Prop) : Prop :=
  10 ≤ yearsOpen ∧ noMunicipalTaxInPrecedingTenYears ∧ resolutionIdentifiesRoad ∧
    requiredCertifiedDescriptionFiled ∧ noticesComply ∧ secondRoadNoticeTiming daysBetweenPublications

def misalignedRoadTitleAcquisitionGate (existingPublicRoadConflictsWithTitles
    surveyorDescriptionApprovedAndFiled firstRequiredNoticePublished : Prop) : Prop :=
  existingPublicRoadConflictsWithTitles ∧ surveyorDescriptionApprovedAndFiled ∧
    firstRequiredNoticePublished

def misalignedRoadRealRightExtinguished (assertableRealRight section73FirstNoticePublished : Prop) :
    Prop :=
  assertableRealRight ∧ section73FirstNoticePublished

def misalignedRoadIndemnityGate (rightExtinguished beforeThreeYearPrescriptionFromSecondNotice :
    Prop) : Prop :=
  rightExtinguished ∧ beforeThreeYearPrescriptionFromSecondNotice

def crossBoundaryRoadAgreementRequired (boundaryDividesPublicRoad oneManagerNecessary : Prop) :
    Prop :=
  boundaryDividesPublicRoad ∧ oneManagerNecessary

def roadCommissionReferralAvailable (concernedMunicipality failedToAgreeUnderSection75 : Prop) :
    Prop :=
  concernedMunicipality ∧ failedToAgreeUnderSection75

def commissionRoadDecisionCeases (section75AgreementReached : Prop) : Prop :=
  section75AgreementReached

def alongBoundaryRoadAdaptationApplies (publicRoadAlongBoundaryOfTwoLocalMunicipalities : Prop) :
    Prop :=
  publicRoadAlongBoundaryOfTwoLocalMunicipalities

def sidewalkWorkAccessComplies (constructionOrReconstruction facilitatesAccessibility : Prop) :
    Prop :=
  constructionOrReconstruction → facilitatesAccessibility

-- Sections 78.1–78.15
def quarryRoadFundRequired (siteWithinLocalTerritory section1101Exception : Prop) : Prop :=
  siteWithinLocalTerritory ∧ ¬ section1101Exception

def quarryRoadFundUsePermitted (administration eligibleRoadMaintenance compensatoryWorks : Prop) :
    Prop :=
  administration ∨ eligibleRoadMaintenance ∨ compensatoryWorks

def quarryDutyApplies (operatorOfCoveredSite listedSubstanceTransportedOutside
    someSubstancesLikelyOnMunicipalRoads peat excludedManufacturingProcessing declaredAlreadySubject :
    Prop) : Prop :=
  operatorOfCoveredSite ∧ listedSubstanceTransportedOutside ∧ someSubstancesLikelyOnMunicipalRoads ∧
    ¬ (peat ∨ excludedManufacturingProcessing ∨ declaredAlreadySubject)

/-- Section 78.3. The two CPIs must use a common positive index scale.
    The result is in cents, rounded to the nearest cent with ties upward. -/
def indexedTonneDutyCents (priorCents thirdDecemberIndex secondDecemberIndex : Nat) : Option Nat :=
  if thirdDecemberIndex = 0 then none
  else some ((2 * priorCents * max thirdDecemberIndex secondDecemberIndex + thirdDecemberIndex) /
    (2 * thirdDecemberIndex))

def cubicMetreDutyCents (tonneCents : Nat) (dimensionStone : Bool) : Nat :=
  (tonneCents * (if dimensionStone then 27 else 19) + 5) / 10

def quarryOperatorDeclarationComplies (submittedAsPrescribed roadLikelihoodDeclared
    transportedQuantityDeclared : Prop) : Prop :=
  submittedAsPrescribed ∧ roadLikelihoodDeclared ∧ transportedQuantityDeclared

def noMunicipalRoadExemptionGate (declaresNoLikelyRoadTransport sworn reasonsIncluded
    disqualifyingIndirectTransport : Prop) : Prop :=
  declaresNoLikelyRoadTransport ∧ sworn ∧ reasonsIncluded ∧ ¬ disqualifyingIndirectTransport

def municipalDeclarationVerificationPower (bylaw checksCoveredDeclarationsOrAdministersScheme :
    Prop) : Prop :=
  bylaw ∧ checksCoveredDeclarationsOrAdministersScheme

inductive QuarryTransportPeriod
  | januaryThroughMay | juneThroughSeptember | octoberThroughDecember
  deriving DecidableEq

/-- Offset in fiscal years, and the first month in which amounts can be due. -/
def earliestQuarryDutyMonth : QuarryTransportPeriod → Nat × Nat
  | .januaryThroughMay => (0, 8)
  | .juneThroughSeptember => (0, 12)
  | .octoberThroughDecember => (1, 3)

def quarryDutiesDue (daysSinceAccountSent : Nat) (statutoryEarliestDateReached : Prop) : Prop :=
  30 ≤ daysSinceAccountSent ∧ statutoryEarliestDateReached

def quarryDutyClaimSecuredOnMovables (unpaidCoveredDuty : Prop) : Prop := unpaidCoveredDuty

def quarryDutyClaimPrescribed (threeYearPeriodFromDeclarationExpired
    unpaidAmountFromFraudOrEquivalent : Prop) : Prop :=
  threeYearPeriodFromDeclarationExpired ∧ ¬ unpaidAmountFromFraudOrEquivalent

def officerCorrectedQuarryAccountControls (officerUsesStatutoryVerificationMechanism
    falseExemptionOrQuantityDiscrepancy correctionsInAccount finalJudgmentOverrides : Prop) : Prop :=
  officerUsesStatutoryVerificationMechanism ∧ falseExemptionOrQuantityDiscrepancy ∧
    correctionsInAccount ∧ ¬ finalJudgmentOverrides

def quarryDutyRecoveryProceedingsAvailable (dutiesDue : Prop) : Prop := dutiesDue

def quarryDutyMovableSeizureTiming (daysAfterDutiesDue : Nat) : Prop := 30 ≤ daysAfterDutiesDue

def quarryInformationDisclosureBarred (obtainedUnderSection785 legallyPublic recipientLegallyEntitled
    recipientDesignatedByAuthorizedWrittenConsent : Prop) : Prop :=
  obtainedUnderSection785 ∧ ¬ (legallyPublic ∨ recipientLegallyEntitled ∨
    recipientDesignatedByAuthorizedWrittenConsent)

def quarryFundAllocationReferralAvailable (roadJurisdiction actualOrPotentialCoveredTransport
    fundMunicipalityRefused eligibleRegionalConnection : Prop) : Prop :=
  roadJurisdiction ∧ actualOrPotentialCoveredTransport ∧ fundMunicipalityRefused ∧
    eligibleRegionalConnection

def multiMunicipalitySiteSingleDutyRule (siteStraddlesMunicipalities : Prop) : Prop :=
  siteStraddlesMunicipalities

def multiMunicipalityDutyCollectionGate (siteStraddlesMunicipalities agreementReached dutiesDue :
    Prop) : Prop :=
  siteStraddlesMunicipalities ∧ agreementReached ∧ dutiesDue

def quarryDutyDivisionBinds (stateOrStateMandatary : Prop) : Prop := stateOrStateMandatary

end QuebecLaw.MunicipalPowers.Provisions071To105
