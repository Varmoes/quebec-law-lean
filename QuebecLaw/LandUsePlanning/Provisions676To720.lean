namespace QuebecLaw.LandUsePlanning.Provisions676To720

-- Sections 224–226.2
def commissionRecordSupplyRequired (requestedForFunctions coveredPublicRecord responsibleBodyOrMunicipality
    minister governmentInterventionAssessment : Prop) : Prop :=
  requestedForFunctions ∧ coveredPublicRecord ∧
    (responsibleBodyOrMunicipality ∨ (minister ∧ governmentInterventionAssessment))

def conformityAssessmentComplies (assessmentIssued groundsStated : Prop) : Prop :=
  assessmentIssued → groundsStated

def ministerialDocumentRegulationWithinScope (preparationForm notificationOrTransmissionTerms :
    Prop) : Prop :=
  preparationForm ∨ notificationOrTransmissionTerms

def contributionRegulationConsultationComplies (municipalitySpecificRule
    specificallyConsultedBeforeDraftPublished : Prop) : Prop :=
  municipalitySpecificRule → specificallyConsultedBeforeDraftPublished

-- Sections 227–233.1.1
def superiorCourtCessationGate (eligibleApplicant listedPlanningIncompatibility
    section150Violation approvedRehabilitationPlanIncompatibility : Prop) : Prop :=
  eligibleApplicant ∧ (listedPlanningIncompatibility ∨ section150Violation ∨
    approvedRehabilitationPlanIncompatibility)

def environmentalMinisterCourtOrderGate (ministerApplied protectedWetlandOrWaterBylawConflict
    approvedRehabilitationPlanConflict : Prop) : Prop :=
  ministerApplied ∧ (protectedWetlandOrWaterBylawConflict ∨ approvedRehabilitationPlanConflict)

def nonconformingSubdivisionAnnulmentGate (eligibleApplicant listedNonconformity
    effectsConfirmedByQualifyingCadastre : Prop) : Prop :=
  eligibleApplicant ∧ listedNonconformity ∧ ¬ effectsConfirmedByQualifyingCadastre

def section162CessationGate (eligibleApplicant nonconformingLandUseOrConstruction : Prop) : Prop :=
  eligibleApplicant ∧ nonconformingLandUseOrConstruction

def section162CadastralAnnulmentGate (eligibleApplicant nonconformingCadastreOrParcelling
    effectsConfirmedByQualifyingCadastre : Prop) : Prop :=
  eligibleApplicant ∧ nonconformingCadastreOrParcelling ∧ ¬ effectsConfirmedByQualifyingCadastre

def unsafeStructureRemedyGate (eligibleApplicant dangerToPersons
    lostHalfValueThroughSpecifiedCause : Prop) : Prop :=
  eligibleApplicant ∧ (dangerToPersons ∨ lostHalfValueThroughSpecifiedCause)

def substituteWorksAtOwnersExpenseAvailable (worksOrDemolitionApplication failedWithinTime :
    Prop) : Prop :=
  worksOrDemolitionApplication ∧ failedWithinTime

def remedialWorkCostsSecured (costIncurredByAuthorizedBodyUnderSection232 : Prop) : Prop :=
  costIncurredByAuthorizedBodyUnderSection232

def repeatOffenceMultiplier (subsequentOffence : Bool) : Nat := if subsequentOffence then 2 else 1

def ordinaryUnderHectareTreeFineAddonRange (treesIllegallyFelled : Nat) : Nat × Nat :=
  (min 15000 (500 * treesIllegallyFelled), min 15000 (1000 * treesIllegallyFelled))

def ordinaryTreeFineWholeHectareAddonRange : Nat × Nat := (15000, 100000)

def protectedTreeFineSmallAreaAddonRange : Nat × Nat := (100, 2500)

def protectedTreeFineHectareAddonRange (halfOrMoreCoverFelled : Bool) : Nat × Nat :=
  (5000, if halfOrMoreCoverFelled then 30000 else 15000)

def treeFineBaseDollars : Nat := 500

def coveredPlanningProsecutionTimeGate (withinPrescriptionFromKnowledge
    noMoreThanTwoYearsFromCommission : Prop) : Prop :=
  withinPrescriptionFromKnowledge ∧ noMoreThanTwoYearsFromCommission

-- Sections 234.1–240
def identicalInForceNoticeMayReplaceCopy (copyRequiredAfterCommencement identicalAdoptedCopyReceived
    noticeStatesIdentityAndBothDates : Prop) : Prop :=
  copyRequiredAfterCommencement ∧ identicalAdoptedCopyReceived ∧ noticeStatesIdentityAndBothDates

def changedPagesMayReplaceFullCopy (replacementOfNonconformingText oldCopyAlreadyReceived
    changedPagesAndRequiredNotice : Prop) : Prop :=
  replacementOfNonconformingText ∧ oldCopyAlreadyReceived ∧ changedPagesAndRequiredNotice

def metropolitanOpinionRequestRequired (coveredOpinion countyPlanTerritoryContiguousToNamedMetro
    statutoryException : Prop) : Prop :=
  coveredOpinion ∧ countyPlanTerritoryContiguousToNamedMetro ∧ ¬ statutoryException

def capitalCommissionAssessmentRequestRequired (coveredOpinion concernsQuebecMetroOrCoveredCounty
    statutoryException : Prop) : Prop :=
  coveredOpinion ∧ concernsQuebecMetroOrCoveredCounty ∧ ¬ statutoryException

def voterQualifiedUnderPlanningAct (qualifiedUnderMunicipalElectionsAct : Prop) : Prop :=
  qualifiedUnderMunicipalElectionsAct

def planningPermitValid (secretaryOrDulyDesignatedOfficer allApplicableLawComplied : Prop) : Prop :=
  secretaryOrDulyDesignatedOfficer ∧ allApplicableLawComplied

def planningPermitProcedureBylawPower (withinIssuingJurisdiction concernsProcedureOrIssuanceFees :
    Prop) : Prop :=
  withinIssuingJurisdiction ∧ concernsProcedureOrIssuanceFees

def countyExecutiveDelegationPermitted (bylawDelegates statutoryPower adoptionOfBylawDraftOrAttachment :
    Prop) : Prop :=
  bylawDelegates ∧ statutoryPower ∧ ¬ adoptionOfBylawDraftOrAttachment

def municipalBylawConformityReviewApplies (countyScopeBylawInForce includedByCountyBylaw
    concordanceBylaw withinComplementaryDocument planningProgramRevision specifiedReplacement :
    Prop) : Prop :=
  ¬ countyScopeBylawInForce ∨ includedByCountyBylaw ∨ concordanceBylaw ∨ withinComplementaryDocument ∨
    planningProgramRevision ∨ specifiedReplacement

def largeMunicipalityExecutiveDelegationAvailable (population : Nat)
    (longueuilOrMontreal listedPower boroughPowersRespected : Prop) : Prop :=
  100000 ≤ population ∧ ¬ longueuilOrMontreal ∧ listedPower ∧ boroughPowersRespected

def ministerMayActInDefault (responsibleBodyOrMunicipality missedApplicableDeadline : Prop) :
    Prop :=
  responsibleBodyOrMunicipality ∧ missedApplicableDeadline

def ministerSubstitutionNoticeTimely (daysSinceDecision : Nat) : Prop := daysSinceDecision ≤ 15

def ministerNewDeadlineAvailable (coveredActor realOrApprehendedDefault : Prop) : Prop :=
  coveredActor ∧ realOrApprehendedDefault

def ministerOwnExtensionPermitted (totalDays : Nat) (listedProvision : Prop) : Prop :=
  listedProvision ∧ totalDays ≤ 60

def ministerMaySeekConformityAssessment (documentEligibleForCouncilRequest timelyRequest : Prop) :
    Prop :=
  documentEligibleForCouncilRequest ∧ timelyRequest

-- Sections 243–246.2
def gazetteNoticePublicationDuty (noticeRequired bodyAdoptedMeasureOrRenderedDecision : Prop) :
    Prop :=
  noticeRequired ∧ bodyAdoptedMeasureOrRenderedDecision

def planningFinancialAidAvailable (responsibleBodyMetropolitanOrCountyPlan
    municipalityOrCountyPlanningProgramOrSpecifiedBylaw : Prop) : Prop :=
  responsibleBodyMetropolitanOrCountyPlan ∨ municipalityOrCountyPlanningProgramOrSpecifiedBylaw

def ownershipInfringementDeemedJustified (protectsWetlandsOrWater protectsOtherHighValueEnvironment
    preservesQualifyingForestDevelopment necessaryForHealthOrSafety : Prop) : Prop :=
  protectsWetlandsOrWater ∨ (protectsOtherHighValueEnvironment ∧ preservesQualifyingForestDevelopment) ∨
    necessaryForHealthOrSafety

def planningActIndemnityExcluded (actWithinScope reasonableUseRemains : Prop) : Prop :=
  actWithinScope ∧ reasonableUseRemains

def ownerIndemnityProceedingGate (ownerInfringement foreclosesAllReasonableUse
    withinThreeYearPrescriptionFromCommencement : Prop) : Prop :=
  ownerInfringement ∧ foreclosesAllReasonableUse ∧ withinThreeYearPrescriptionFromCommencement

def indemnityJudgmentCessationPeriodComplies (monthsFromJudgment : Nat) : Prop :=
  9 ≤ monthsFromJudgment

def indemnityElectionNoticeComplies (monthsFromJudgment : Nat)
    (courtAndOwnerNotified choosesCessationOrAcquisition : Prop) : Prop :=
  monthsFromJudgment ≤ 4 ∧ courtAndOwnerNotified ∧ choosesCessationOrAcquisition

def protectedLandTaxCreditAvailable (ownsAffectedImmovable actFallsWithinSection245Paragraph3 :
    Prop) : Prop :=
  ownsAffectedImmovable ∧ actFallsWithinSection245Paragraph3

def regulationExemptFromReferendum (solelyEndsInfringement executesSection2453Judgment : Prop) :
    Prop :=
  solelyEndsInfringement ∧ executesSection2453Judgment

def indemnityProvisionsExtendToOtherAct (municipalOrResponsibleBodyAct regulatesLandOrStructures :
    Prop) : Prop :=
  municipalOrResponsibleBodyAct ∧ regulatesLandOrStructures

def planningInstrumentDoesNotPreventResourceActivity (qualifyingMiningOrGasStorageActivity
    privateLandOwnerSubstanceException : Prop) : Prop :=
  qualifyingMiningOrGasStorageActivity ∧ ¬ privateLandOwnerSubstanceException

def formalityFailureDoesNotInvalidate (coveredFailure seriousHarm statuteProvidesEffect : Prop) :
    Prop :=
  coveredFailure ∧ ¬ (seriousHarm ∨ statuteProvidesEffect)

def municipalRecordExchangeRequired (qualifyingMunicipalBodyPair requested
    archivalDocumentOrCommunicableInformation relatesToStatutoryPower : Prop) : Prop :=
  qualifyingMunicipalBodyPair ∧ requested ∧ archivalDocumentOrCommunicableInformation ∧
    relatesToStatutoryPower

end QuebecLaw.LandUsePlanning.Provisions676To720
