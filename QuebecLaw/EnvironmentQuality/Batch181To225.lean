namespace QuebecLaw.EnvironmentQuality.Batch181To225

-- 31.68.1–31.69
def rehabilitationDeclarationComplies (advanceDays : Nat)
    (eligible timelyMinisterFiling professionalSignedAndAttested documentsComply : Prop) : Prop :=
  eligible ∧ timelyMinisterFiling ∧ 30 ≤ advanceDays ∧ professionalSignedAndAttested ∧
    documentsComply

def rehabilitationReportComplies (daysFromCompletion : Nat)
    (sentToMinister professionalSigned confirmsMeasures confirmsCharacterization : Prop) : Prop :=
  daysFromCompletion ≤ 90 ∧ sentToMinister ∧ professionalSigned ∧ confirmsMeasures ∧
    confirmsCharacterization

def rehabilitationPlanDispensed (section31681MeasuresComply : Prop) : Prop :=
  section31681MeasuresComply

def rehabilitationDeemedUnapproved (rehabilitation violatesSection31681Regulation : Prop) :
    Prop :=
  rehabilitation ∧ violatesSection31681Regulation

def contaminatedLandActivityCategoryRegulationScope
    (categorizesActivitiesFor3151_3152_3153 : Prop) : Prop :=
  categorizesActivitiesFor3151_3152_3153

-- 31.74–31.83
def waterWithdrawalClassified (takesSurfaceOrGroundwater impoundmentOrHydropowerWork
    subdivision2Or3 : Prop) : Prop :=
  takesSurfaceOrGroundwater ∧ (impoundmentOrHydropowerWork → subdivision2Or3)

def waterWithdrawalAdditionalSubdivisionsApply (waterWithdrawal : Prop) : Prop :=
  waterWithdrawal

def withdrawalExemptFromSection22 (maximumLitresPerDay : Nat)
    (populationTrigger springOrMineralWaterUse basinExport temporaryNonrecurringEmergencyCase :
      Prop) : Prop :=
  (maximumLitresPerDay < 75000 ∧ ¬ (populationTrigger ∨ springOrMineralWaterUse ∨ basinExport)) ∨
    temporaryNonrecurringEmergencyCase

inductive AuthorizationPriority
  | publicHealthAndEssentialNeeds | aquaticEcosystems | agricultureAndAquaculture | otherActivity
  deriving DecidableEq

def withdrawalPriorityRank : AuthorizationPriority → Nat
  | .publicHealthAndEssentialNeeds => 1
  | .aquaticEcosystems => 2
  | .agricultureAndAquaculture => 3
  | .otherActivity => 4

def withdrawalRenewalSections23To27Apply (renewalUnderAct : Prop) : Prop :=
  renewalUnderAct

def publicInterestWithdrawalDecisionSafeguards (daysForObservations : Nat)
    (publicInterest governmentDecision writtenObservations ministerPrescribedPriorNotice : Prop) :
    Prop :=
  publicInterest ∧ 15 ≤ daysForObservations ∧
    (governmentDecision → writtenObservations) ∧
    (¬ governmentDecision → ministerPrescribedPriorNotice)

inductive WithdrawalConditionSubject
  | locationQuantityAndReturn | facilitiesAndWorks | endUse | damageMeasures
  | environmentalMonitoring | conservation | otherUsers | reports
  deriving DecidableEq

def withdrawalConditionParagraph : WithdrawalConditionSubject → Nat
  | .locationQuantityAndReturn => 1
  | .facilitiesAndWorks => 2
  | .endUse => 3
  | .damageMeasures => 4
  | .environmentalMonitoring => 5
  | .conservation => 6
  | .otherUsers => 7
  | .reports => 8

def ministerialWithdrawalDefaultTerm (municipalDrinkingWater publicUtilityTransportDry : Bool) :
    Option Nat :=
  if municipalDrinkingWater then none else if publicUtilityTransportDry then some 30 else some 10

def ministerialShortWithdrawalTermProcedure (termYears : Nat)
    (sectionApplies priorNoticeWithReasons opportunityToPresentObservations : Prop) : Prop :=
  sectionApplies → termYears < 10 → priorNoticeWithReasons ∧ opportunityToPresentObservations

def ceasedWaterWithdrawalCancelsAuthorization (permanentlyCeased ministerMaintains : Prop) : Prop :=
  permanentlyCeased ∧ ¬ ministerMaintains

-- 31.88–31.99
def basinInterpretiveRequirement (subdivisionOrItsRegulation consistentWithAgreement : Prop) :
    Prop :=
  subdivisionOrItsRegulation → consistentWithAgreement

def basinConsumptiveUse (withdrawnOrImpoundedFromBasin lostOrNotReturned : Prop) : Prop :=
  withdrawnOrImpoundedFromBasin ∧ lostOrNotReturned

def historicBasinTransferWithinCap (fromOutsetForTransfer authorizedBeforeCutoff
    unauthorizedButLawfullyCommencedBeforeCutoff withinHistoricalLimit
    statutoryIncreaseAuthorized : Prop) : Prop :=
  fromOutsetForTransfer ∧ (authorizedBeforeCutoff ∨ unauthorizedButLawfullyCommencedBeforeCutoff) ∧
    (withinHistoricalLimit ∨ statutoryIncreaseAuthorized)

def packagedHumanConsumptionException (containerLitres : Nat)
    (packagedWithinJurisdiction marketedForHumanConsumption : Prop) : Prop :=
  containerLitres ≤ 20 ∧ packagedWithinJurisdiction ∧ marketedForHumanConsumption

def qualifyingBasinTransferConditions (allWaterSuppliesEligibleMunicipalSystem returnedLessAllowance
    addsOutsideWater combinedSystem treatedToStandardsAndInvasiveSpeciesProtection
    maximizesBasinPortion : Prop) : Prop :=
  allWaterSuppliesEligibleMunicipalSystem ∧ returnedLessAllowance ∧
    (addsOutsideWater → combinedSystem ∧ treatedToStandardsAndInvasiveSpeciesProtection ∧
      maximizesBasinPortion)

def basinReviewOnPartyApplication (coveredProposal partyApplication regionalImportance
    potentiallyPrecedential : Prop) : Prop :=
  coveredProposal ∧ partyApplication ∧ (regionalImportance ∨ potentiallyPrecedential)

def partlyInBasinTransferMandatoryReview (averageConsumptiveUse : Nat)
    (coveredTransfer : Prop) : Prop :=
  coveredTransfer ∧ 19000000 ≤ averageConsumptiveUse

def outsideBasinMunicipalityTransferConditions (section3192SubstantiveConditions
    noReasonablyAccessibleLocalAlternative maintainsBasinIntegrity regionalReviewed : Prop) : Prop :=
  section3192SubstantiveConditions ∧ noReasonablyAccessibleLocalAlternative ∧
    maintainsBasinIntegrity ∧ regionalReviewed

def basinReviewDecisionProcedure (regionalReviewRequired declarationReceived
    declarationConsidered : Prop) : Prop :=
  regionalReviewRequired → declarationReceived ∧ declarationConsidered

def withinBasinLargeUseConsultation (averageConsumptiveUse : Nat)
    (coveredWithdrawal applicantInformed partiesNotified observationOpportunity responses : Prop) :
    Prop :=
  coveredWithdrawal → 19000000 ≤ averageConsumptiveUse →
    applicantInformed ∧ partiesNotified ∧ observationOpportunity ∧ responses

def previousBasinUseIncluded (sameWithdrawal authorizedInPrecedingTenYears : Prop) : Prop :=
  sameWithdrawal ∧ authorizedInPrecedingTenYears

def discretionaryBasinReview (coveredAndOtherwiseNotReviewable applicantConsulted
    ministerConsidersAppropriateAndRequests majorityFindsSignificanceOrPrecedent : Prop) : Prop :=
  coveredAndOtherwiseNotReviewable ∧ applicantConsulted ∧
    (ministerConsidersAppropriateAndRequests ∨ majorityFindsSignificanceOrPrecedent)

def basinDecisionNotificationComplies (regionalReviewed coveredSection3192Decision
    regionalBodyAndPartiesNotifiedByRegisteredMail partiesNotified : Prop) : Prop :=
  (regionalReviewed → regionalBodyAndPartiesNotifiedByRegisteredMail) ∧
    (coveredSection3192Decision → partiesNotified)

-- 31.100–31.108 and 32
inductive BasinDecisionForum
  | superiorCourt | administrativeTribunal
  deriving DecidableEq

def basinDecisionForum (governmentDecision : Bool) : BasinDecisionForum :=
  if governmentDecision then .superiorCourt else .administrativeTribunal

def basinDecisionContestGate (daysFromNotification : Nat)
    (party coveredDecision agreementNoncomplianceClaim : Prop) : Prop :=
  party ∧ coveredDecision ∧ agreementNoncomplianceClaim ∧ daysFromNotification ≤ 30

def conservationProgramReportYear (year : Nat) : Prop := 2027 ≤ year ∧ (year - 2027) % 5 = 0

def waterManagementReviewComplies (reviewDue programsReviewed measuresReported : Prop) : Prop :=
  reviewDue → programsReviewed ∧ measuresReported

def cumulativeBasinAssessmentRequired (additionalAverageLossLitresPerDay : Nat)
    (fiveYearReviewDue partyRequests : Prop) : Prop :=
  fiveYearReviewDue ∨ 190000000 ≤ additionalAverageLossLitresPerDay ∨ partyRequests

def quebecWaterExportProhibited (afterEffectiveDate withdrawnInQuebec transferOutsideQuebec
    statutoryException governmentDispensation : Prop) : Prop :=
  afterEffectiveDate ∧ withdrawnInQuebec ∧ transferOutsideQuebec ∧
    ¬ (statutoryException ∨ governmentDispensation)

def governmentWaterExportDispensationGate (emergency humanitarian otherPublicInterest
    reasonsStated statutoryConstraintsSatisfied : Prop) : Prop :=
  (emergency ∨ humanitarian ∨ otherPublicInterest) ∧ reasonsStated ∧ statutoryConstraintsSatisfied

def publicInterestExportConsultationComplies (noticeDays : Nat)
    (ministerGaveAppropriateNotice noticeContentsComplete : Prop) : Prop :=
  30 ≤ noticeDays ∧ ministerGaveAppropriateNotice ∧ noticeContentsComplete

def exportSubdivisionReportTablingTimely (daysFromSubmissionOrResumption : Nat) : Prop :=
  daysFromSubmissionOrResumption ≤ 15

def waterManagementFacility (waterworks sewer rainwaterManagement : Prop) : Prop :=
  waterworks ∨ sewer ∨ rainwaterManagement

end QuebecLaw.EnvironmentQuality.Batch181To225
