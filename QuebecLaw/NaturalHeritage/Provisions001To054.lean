namespace QuebecLaw.NaturalHeritage.Provisions001To054

/-- Sections 1–4. Selected objects, definitions and rules of application. -/
inductive ConservationObject where
  | naturalHeritage | associatedValues
  deriving DecidableEq

def conservationObjects : List ConservationObject := [.naturalHeritage, .associatedValues]

def deemedLegalPerson (partnership associationWithoutLegalPersonality : Prop) : Prop :=
  partnership ∨ associationWithoutLegalPersonality

def statutoryConstructionComplies (consistentWithSustainableDevelopmentPrinciples
    promotesConcertedApproachAndParticipation : Prop) : Prop :=
  consistentWithSustainableDevelopmentPrinciples ∧ promotesConcertedApproachAndParticipation

def otherProvisionContinuesToApply (withinCoveredAreaOrSetting
    notInconsistentWithActOrRegulations : Prop) : Prop :=
  withinCoveredAreaOrSetting ∧ notInconsistentWithActOrRegulations

def governmentEntityBound (government department stateMandataryBody : Prop) : Prop :=
  government ∨ department ∨ stateMandataryBody

def responsibleMinister : String := "Minister of Sustainable Development, Environment and Parks"

/-- Sections 4.2–4.8. Indigenous consultation, proposals and participation. -/
def separateIndigenousConsultationRequired (circumstancesWarrant : Prop) : Prop :=
  circumstancesWarrant

def indigenousProtectedAreaProposalEligible (indigenousCommunityOrNation stateDomainLand
    biodiversityAndAssociatedCulturalValuesOfInterest : Prop) : Prop :=
  indigenousCommunityOrNation ∧ stateDomainLand ∧ biodiversityAndAssociatedCulturalValuesOfInterest

def protectedAreaProposalComplies (sentInWritingToMinister containsAreaMap
    containsSuggestedConservationAndDevelopmentObjectives : Prop) : Prop :=
  sentInWritingToMinister ∧ containsAreaMap ∧ containsSuggestedConservationAndDevelopmentObjectives

def protectedAreaProposalConsultationsComply (ministersAndBodiesConsulted
    otherCommunitiesOrMunicipalitiesApplicable otherCommunitiesAndMunicipalitiesConsulted :
    Prop) : Prop :=
  ministersAndBodiesConsulted ∧
    (otherCommunitiesOrMunicipalitiesApplicable → otherCommunitiesAndMunicipalitiesConsulted)

def indigenousDesignationRouteAvailable (allOrPartOfProposedArea statutoryProcessFollowed :
    Prop) : Prop :=
  allOrPartOfProposedArea ∧ statutoryProcessFollowed

def indigenousParticipationDutyApplies (indigenousLedProtectedArea communityOrNationConcerned :
    Prop) : Prop :=
  indigenousLedProtectedArea ∧ communityOrNationConcerned

def indigenousProtectedAreaGuideComplies (guidePreparedAndPublic
    preparedAndUpdatedCollaboratively : Prop) : Prop :=
  guidePreparedAndPublic ∧ preparedAndUpdatedCollaboratively

/-- Sections 5–9. Registers, notice, assistance and stewardship. -/
def protectedAreaRegisterEntryComplies (nameAreaAndLocation managerIdentity includesPrivateLands
    ownerIdentity iucnClassification : Prop) : Prop :=
  nameAreaAndLocation ∧ managerIdentity ∧ (includesPrivateLands → ownerIdentity) ∧ iucnClassification

def priorTransactionNoticeRequired (registeredProtectedArea stateDomainLand
    reassignmentSaleExchangeOrOtherTransactionAffectingProtection : Prop) : Prop :=
  registeredProtectedArea ∧ stateDomainLand ∧ reassignmentSaleExchangeOrOtherTransactionAffectingProtection

def effectiveConservationRegisterComplies (keptByMinister publiclyAccessible : Prop) : Prop :=
  keptByMinister ∧ publiclyAccessible

def biodiversityAssistanceRequired (departmentOrGovernmentBody solicitedByMinister
    withinCompetenceForBiodiversityConservation : Prop) : Prop :=
  departmentOrGovernmentBody ∧ solicitedByMinister ∧ withinCompetenceForBiodiversityConservation

def expropriationRouteAvailable (governmentAuthorized governmentConditionsMet
    expropriationActFollowed : Prop) : Prop :=
  governmentAuthorized ∧ governmentConditionsMet ∧ expropriationActFollowed

def ecologicalReserveLandUnderMinister (stateDomainLand inSection27EcologicalReserve : Prop) :
    Prop :=
  stateDomainLand ∧ inSection27EcologicalReserve

/-- Sections 12–12.2. Delegation powers, publication and effect on the State. -/
def delegationMayBeMade (agreement eligibleDelegate section97Satisfied statutoryPower
    managementPowerForCoveredAreaUnderMinister : Prop) : Prop :=
  agreement ∧ eligibleDelegate ∧ section97Satisfied ∧
    (statutoryPower ∨ managementPowerForCoveredAreaUnderMinister)

def delegationAgreementComplies (madePublic specifiesPowersAndObligations specifiesReporting
    specifiesTermRenewalAndTermination : Prop) : Prop :=
  madePublic ∧ specifiesPowersAndObligations ∧ specifiesReporting ∧
    specifiesTermRenewalAndTermination

def delegatedActDoesNotBindState (actorCoveredBySection12_2 exercisingSection12DelegatedPowers :
    Prop) : Prop :=
  actorCoveredBySection12_2 ∧ exercisingSection12DelegatedPowers

/-- Sections 12.3–12.6. Protected-area set-aside order and the temporary restriction. -/
inductive CoveredSetAsideActivity where
  | commercialForestry | mineralActivities | gasStorage | oilOrGasPipelineConstruction
  | commercialElectricity | wildlifeHarvestingOrAgriculture | infrastructureRequiringStateLandsApproval
  deriving DecidableEq

def setAsideGrantProhibited (_ : CoveredSetAsideActivity) (stateLandSetAsideByOrder
    newRightLeasePermitLicenceOrAuthorization activityCoveredByOrder : Prop) : Prop :=
  stateLandSetAsideByOrder ∧ newRightLeasePermitLicenceOrAuthorization ∧ activityCoveredByOrder

def setAsideDecisionComplies (statesReasons statesCoveredActivities includesMap : Prop) : Prop :=
  statesReasons ∧ statesCoveredActivities ∧ includesMap

def setAsideEffectiveDate (gazettePublicationDate : Nat) : Nat := gazettePublicationDate

def setAsideCeases (areaDesignatedProtectedUnderAnAct orderRepealedByGovernment : Prop) : Prop :=
  areaDesignatedProtectedUnderAnAct ∨ orderRepealedByGovernment

/-- Sections 13–13.2. Designations and regulation, agreement or public-interest exceptions. -/
def naturalSettingDesignationRouteAvailable (boundariesEstablishedOnPlan
    seeksToMaintainBiodiversityAndAssociatedFunctions : Prop) : Prop :=
  boundariesEstablishedOnPlan ∧ seeksToMaintainBiodiversityAndAssociatedFunctions

def section13_1Applies (inDesignatedSetting underWaterActSection15_11FirstParagraphAgreement
    publicInterestExemptionGrantedAndSatisfied : Prop) : Prop :=
  inDesignatedSetting ∧ ¬ underWaterActSection15_11FirstParagraphAgreement ∧
    ¬ publicInterestExemptionGrantedAndSatisfied

def designatedActivityComplies (section13_1Applicable prohibitedByRegulation
    exemptedByRegulation ministerAuthorized : Prop) : Prop :=
  section13_1Applicable → ¬ prohibitedByRegulation ∧ (exemptedByRegulation ∨ ministerAuthorized)

def publicInterestExemptionMayBeGranted (publicInterestJustifies : Prop) : Prop :=
  publicInterestJustifies

/-- Sections 14–15.1. Consultation, proposal publication and the replacement exception. -/
def designationConsultationsComply (concernedMinisters municipalities indigenousCommunities
    environmentalCouncils wetlandOrWaterBody watershedBodiesAndPanels privateLand ownerConsulted :
    Prop) : Prop :=
  concernedMinisters ∧ municipalities ∧ indigenousCommunities ∧ environmentalCouncils ∧
    (wetlandOrWaterBody → watershedBodiesAndPanels) ∧ (privateLand → ownerConsulted)

def designationProposalNoticeComplies (gazetteAndOtherPublication summaryPlan
    planAccessAndCopyProcedure mentionsThirtyDayWaitAndComments privateLand sentToOwner : Prop) :
    Prop :=
  gazetteAndOtherPublication ∧ summaryPlan ∧ planAccessAndCopyProcedure ∧
    mentionsThirtyDayWaitAndComments ∧ (privateLand → sentToOwner)

def designationMayFollowNotice (daysElapsedSinceGazetteNotice : Nat) : Prop :=
  30 ≤ daysElapsedSinceGazetteNotice

def designationConsultationAndProposalNoticeExempt
    (wetlandOrWaterBodyRestorationOrCreationReplacesContributionUnderQ2 : Prop) : Prop :=
  wetlandOrWaterBodyRestorationOrCreationReplacesContributionUnderQ2

/-- Sections 16–18.1. Final notice, effective date and changes to a designation. -/
def finalDesignationPublicationComplies (definitivePlanPublishedInGazette sentToCoveredPublicBodies
    privateLand sentToOwnerAndRegistry : Prop) : Prop :=
  definitivePlanPublishedInGazette ∧ sentToCoveredPublicBodies ∧
    (privateLand → sentToOwnerAndRegistry)

def designationOpposableOnPrivateLand (registeredInLandRegister : Prop) : Prop :=
  registeredInLandRegister

def designationEffectiveDate (gazettePlanPublicationDate : Nat) : Nat := gazettePlanPublicationDate

def designationMayBeRevisedOrTerminated (revisionNeededForEcologicalFunctions publicInterest
    designationReasonsNoLongerExist : Prop) : Prop :=
  revisionNeededForEcologicalFunctions ∨ publicInterest ∨ designationReasonsNoLongerExist

def replacementConservationMeasuresRequired (decreasesTotalDesignatedArea : Prop) : Prop :=
  decreasesTotalDesignatedArea

def designationChangeSubjectToNoticeAndPublication (boundaryAmended designationTerminated : Prop) :
    Prop :=
  boundaryAmended ∨ designationTerminated

/-- Sections 19–21. Authorization gate outside designated areas and examination powers. -/
def undesignatedActivityMayBeSubjectedToAuthorization (outsideDesignatedZone
    seriousCauseToBelieveSevereDegradation remarkableBiophysicalFeature : Prop) : Prop :=
  outsideDesignatedZone ∧ seriousCauseToBelieveSevereDegradation ∧ remarkableBiophysicalFeature

def authorizationRequirementNoticeComplies (proofOfReceipt proofOfExactReceiptTime
    informsOfAppealRight : Prop) : Prop :=
  proofOfReceipt ∧ proofOfExactReceiptTime ∧ informsOfAppealRight

def applicationInformationMayBeRequired (consideredNecessaryToExamineOrSetConditions : Prop) :
    Prop :=
  consideredNecessaryToExamineOrSetConditions

/-- Section 22. Factors explicitly listed for ministerial consideration. -/
inductive AuthorizationFactor where
  | natureAndEffects | ecologicalCharacteristicsAndPressure | cumulativeWatershedImpacts
  | alternativeConservation | quebecBiodiversity | alternativeSites | modificationPotential
  | alternativeLandUses | consequencesOfRefusal | markedDisproportion | ministryComments
  deriving DecidableEq

def listedAuthorizationFactorsConsidered (considered : AuthorizationFactor → Prop) : Prop :=
  ∀ factor, considered factor

/-- Sections 22.0.1–22.1. Presumption and discretionary powers. -/
def naturalStateIncompatibilityPresumed (wetlandOrWaterBody
    classifiedAsPresumptivelyIncompatibleActivity : Prop) : Prop :=
  wetlandOrWaterBody ∧ classifiedAsPresumptivelyIncompatibleActivity

def authorizationMayAttachDeterminedConditions (issuingAuthorization : Prop) : Prop :=
  issuingAuthorization

def authorizationMayBeRefused (projectInDesignatedSetting incompatibleWithNaturalState
    mitigationInsufficient adverseEffectsOnFunctionsAndBiodiversity coveredSpeciesHabitat
    requiredMaterialMissingAfterDeadline : Prop) : Prop :=
  projectInDesignatedSetting ∧ (incompatibleWithNaturalState ∨ mitigationInsufficient ∨
    adverseEffectsOnFunctionsAndBiodiversity ∨ coveredSpeciesHabitat ∨
    requiredMaterialMissingAfterDeadline)

/-- Sections 23–24. Pre-decision submissions and Tribunal contestation. -/
def preDecisionNoticeComplies (writtenNoticeAsPrescribedByAdministrativeJusticeAct : Prop)
    (daysAllowedForObservations : Nat) : Prop :=
  writtenNoticeAsPrescribedByAdministrativeJusticeAct ∧ 15 ≤ daysAllowedForObservations

inductive ContestableDecision where
  | authorizationRequirement | conditions | refusal
  deriving DecidableEq

def tribunalContestationTimely (_ : ContestableDecision) (daysAfterDecision : Nat) : Prop :=
  daysAfterDecision ≤ 30

def suspendsDecisionPendingContestation (tribunalOrderedOnMotion
    urgencyOrRiskOfSeriousAndIrreparableHarm : Prop) : Prop :=
  tribunalOrderedOnMotion ∧ urgencyOrRiskOfSeriousAndIrreparableHarm

/-- Section 24.1. Minimum public natural-setting register fields. -/
def naturalSettingRegisterEntryComplies (areaLocationAndApplicableStateLandStatus
    wetlandOrWaterBody identifiesWatersheds effectiveDesignationDate : Prop) : Prop :=
  areaLocationAndApplicableStateLandStatus ∧ (wetlandOrWaterBody → identifiesWatersheds) ∧
    effectiveDesignationDate

/-- Sections 25–26.1. Plan Nord-area coverage, proposal and public consultation. -/
def planNordDivisionApplies (areaReferredToInSocieteDuPlanNordActSection4 : Prop) : Prop :=
  areaReferredToInSocieteDuPlanNordActSection4

def planNordMechanismsProposalComplies (cooperatedWithResponsibleMinister
    proposedMechanismsForStatutoryObjectivesToGovernment : Prop) : Prop :=
  cooperatedWithResponsibleMinister ∧ proposedMechanismsForStatutoryObjectivesToGovernment

def proposedMechanismApprovalComplies (approvedByGovernment afterPublicConsultation : Prop) :
    Prop :=
  approvedByGovernment ∧ afterPublicConsultation

end QuebecLaw.NaturalHeritage.Provisions001To054
