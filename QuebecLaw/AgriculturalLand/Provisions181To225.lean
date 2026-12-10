namespace QuebecLaw.AgriculturalLand.Provisions181To225

-- Sections 79.0.12–79.2.7
def farmAcquisitionDeclarationOverride (declaredInclusionWithinFollowingYear
    operationRegisteredInApplicantsNameUnderM14 : Prop) : Prop :=
  declaredInclusionWithinFollowingYear ∧ operationRegisteredInApplicantsNameUnderM14

def acquisitionDecisionComplies (reasoned deliveredToApplicant deliveredToOwner
    deliveredToOtherInterestedPersons : Prop) : Prop :=
  reasoned ∧ deliveredToApplicant ∧ deliveredToOwner ∧ deliveredToOtherInterestedPersons

def agriculturalPriorityDeemedConsistent (listedPlanningInstrument inForce
    affectsAgriculturalZone : Prop) : Prop :=
  listedPlanningInstrument ∧ inForce ∧ affectsAgriculturalZone

def withinBreedingUnitDistance (metres : Nat) : Prop := metres < 150

def nonAgriculturalBuildingSitingProhibited (inAgriculturalZone nonAgriculturalBuilding
    erectedOrEnlarged facingMostRestrictiveBreedingUnit : Prop) : Prop :=
  inAgriculturalZone ∧ nonAgriculturalBuilding ∧ erectedOrEnlarged ∧ facingMostRestrictiveBreedingUnit

def municipalityMayNotRefuseSolelyForSiting (onlyReasonNoncomplianceWithSection7921 : Prop) : Prop :=
  onlyReasonNoncomplianceWithSection7921

def neighbouringBreedingStandardsIgnoreSiting (coveredSection7921Building
    postCutoffResidenceWithoutAuthorizationUnderSection40 section62AuthorizedResidenceForListedPerson : Prop) : Prop :=
  coveredSection7921Building ∧ (postCutoffResidenceWithoutAuthorizationUnderSection40 ∨ section62AuthorizedResidenceForListedPerson)

def mitigationWorksSeparationException (qualifyingWorks unavoidableEncroachment
    facesMostRestrictiveNonAgriculturalBuilding : Prop) : Prop :=
  qualifyingWorks ∧ unavoidableEncroachment ∧ ¬ facesMostRestrictiveNonAgriculturalBuilding

def animalWelfareEnlargementException (enlargementUnavoidablyEncroachesOrDepartsFromListedStandard
    necessaryForAnimalWelfareCodeOrCertification livestockUnitsUnchanged
    facesMostRestrictiveNonAgriculturalBuilding : Prop) : Prop :=
  enlargementUnavoidablyEncroachesOrDepartsFromListedStandard ∧
    necessaryForAnimalWelfareCodeOrCertification ∧ livestockUnitsUnchanged ∧
    ¬ facesMostRestrictiveNonAgriculturalBuilding

def breedingExpansionSubdivisionApplies (registeredOperation hadLivestockUnitAtCutoff
    sameOperatorForFacilitiesAtCutoff : Prop) : Prop :=
  registeredOperation ∧ hadLivestockUnitAtCutoff ∧ sameOperatorForFacilitiesAtCutoff

def protectedBreedingExpansionGate (increase resultingUnits : Nat)
    (reportedOrHistoricalOperationDemonstrated allRequiredWorksWithinDistance
    odourCoefficientComplies otherApplicableStandards additionalConditionsComply : Prop) : Prop :=
  reportedOrHistoricalOperationDemonstrated ∧ allRequiredWorksWithinDistance ∧
    increase ≤ 75 ∧ resultingUnits ≤ 225 ∧ odourCoefficientComplies ∧
    otherApplicableStandards ∧ additionalConditionsComply

/-- Date encoded as YYYYMMDD. The statute requires filing before June 21, 2002. -/
def breedingUnitAffidavitComplies (filedDate : Nat)
    (operatorFiledWithClerkTreasurer completeContents : Prop) : Prop :=
  filedDate < 20020621 ∧ operatorFiledWithClerkTreasurer ∧ completeContents

def breedingExpansionRegulationMaySetOdourConditions (relatesToPermittedExpansion
    reducesAgriculturalOdourInconvenience : Prop) : Prop :=
  relatesToPermittedExpansion ∧ reducesAgriculturalOdourInconvenience

-- Sections 79.3–79.16
def agriculturalMediationApplicationAvailable (injury activityInAgriculturalZone
    bylawRestrictsOrPreventsExistingOrProjectedActivity : Prop) : Prop :=
  injury ∧ activityInAgriculturalZone ∧ bylawRestrictsOrPreventsExistingOrProjectedActivity

def mediatorMayGiveOpinion (disputeSubsists : Prop) : Prop := disputeSubsists

def mediatorGoodFaithImmunity (actOrOmissionInDuties goodFaith : Prop) : Prop :=
  actOrOmissionInDuties ∧ goodFaith

def mediationApplicationComplies (writtenToCounty localMunicipalityCopied reasonsFactsAndInjury
    relevantDocuments : Prop) : Prop :=
  writtenToCounty ∧ localMunicipalityCopied ∧ reasonsFactsAndInjury ∧ relevantDocuments

def wardenMediatorDesignationComplies (daysAfterReceipt : Nat)
    (mediatorAcceptableToParties : Prop) : Prop :=
  daysAfterReceipt ≤ 15 ∧ mediatorAcceptableToParties

def directorMediatorFallbackAvailable (noCompliantDesignation : Prop) : Prop :=
  noCompliantDesignation

def mediationInformationRequired (party requestedForExamination : Prop) : Prop :=
  party ∧ requestedForExamination

def mediationAssessmentComplies (acceptedStandardsConsidered impactsOnApplicantConsidered
    impactsOnOtherProducersConsidered : Prop) : Prop :=
  acceptedStandardsConsidered ∧ impactsOnApplicantConsidered ∧ impactsOnOtherProducersConsidered

def mediatorMayRequestExpertOpinion (designatedMemberOfListedDepartment forApplicationExamination :
    Prop) : Prop :=
  designatedMemberOfListedDepartment ∧ forApplicationExamination

def mediatorMayConvenePerson (toObtainPersonsViews : Prop) : Prop := toObtainPersonsViews

def mediatorDiscretionaryRefusalGround (frivolousBadFaithOrPurposeless requiredMaterialNotSupplied
    bylawPreviouslyFoundConforming : Prop) : Prop :=
  frivolousBadFaithOrPurposeless ∨ requiredMaterialNotSupplied ∨ bylawPreviouslyFoundConforming

def mediatorMustRefuseOrCease (similarFacts sameBylaw pendingProceedingOrFinalDecision : Prop) :
    Prop :=
  similarFacts ∧ sameBylaw ∧ pendingProceedingOrFinalDecision

def mediatorRefusalNoticeComplies (refusesOrCeases reasonsWritten allRequiredRecipientsNotified :
    Prop) : Prop :=
  refusesOrCeases → reasonsWritten ∧ allRequiredRecipientsNotified

def mediatorReportRequired (interventionConsideredAdvisable : Prop) : Prop :=
  interventionConsideredAdvisable

def municipalMediationResponseComplies (daysAfterReportReceived : Nat)
    (writtenToMediatorAndApplicant intendedActionStated takesNoAction reasonsStated : Prop) : Prop :=
  daysAfterReportReceived ≤ 60 ∧ writtenToMediatorAndApplicant ∧ intendedActionStated ∧
    (takesNoAction → reasonsStated)

-- Sections 79.17–79.22
def agriculturalNuisanceComplianceGate (agriculturalActivityInZone statutorySection100Qualified
    applicableOdourStandardsComplied otherRegulatoryStandardsComplied
    environmentalActForUnregulatedMattersComplied : Prop) : Prop :=
  agriculturalActivityInZone ∧ statutorySection100Qualified ∧ applicableOdourStandardsComplied ∧
    otherRegulatoryStandardsComplied ∧ environmentalActForUnregulatedMattersComplied

def thirdPartyNuisanceProtectionApplies (nuisanceCompliance coveredAgriculturalEffects
    grossOrIntentionalFault : Prop) : Prop :=
  nuisanceCompliance ∧ coveredAgriculturalEffects ∧ ¬ grossOrIntentionalFault

def agriculturalNuisancePlaintiffProofRequired (agriculturalActivityInZone
    listedEffectsDamagesOrInjunctionToPreventOrModify : Prop) : Prop :=
  agriculturalActivityInZone ∧ listedEffectsDamagesOrInjunctionToPreventOrModify

def agriculturalEffectsWithinNeighbourTolerance (nuisanceCompliance listedEffects : Prop) : Prop :=
  nuisanceCompliance ∧ listedEffects

def agriculturalDivisionDoesNotShieldFault (grossFault intentionalFault : Prop) : Prop :=
  grossFault ∨ intentionalFault

def breedingActivityDeemedOdourCompliant (compliesWithBothBreedingSubdivisions : Prop) : Prop :=
  compliesWithBothBreedingSubdivisions

def responsibleMinisterForDirectorSections (designatedByGovernment : Prop) : Prop :=
  designatedByGovernment

def ministerDirectorDutyComplies (designatedDirectorForMediation : Prop) : Prop :=
  designatedDirectorForMediation

def mediationDirectorFunctions (receivesFiledApplications designatesMediators : Prop) : Prop :=
  receivesFiledApplications ∧ designatesMediators

-- Sections 80–86
def exemptUseRegulationMinimumImpactRequirement (secondParagraphUseRegulation
    minimizesImpactsOnAgriculturalActivityDevelopmentAndPotentialNeighbourUses : Prop) : Prop :=
  secondParagraphUseRegulation → minimizesImpactsOnAgriculturalActivityDevelopmentAndPotentialNeighbourUses

def cancellationOfDeedRightsAndHypothecsAvailable (deedContravenesEnumeratedSection : Prop) : Prop :=
  deedContravenesEnumeratedSection

def nullityJudgmentAncillaryOrdersComply (deedDeclaredNull applicable
    planAmendmentAndRestorationAtPartyExpense : Prop) : Prop :=
  deedDeclaredNull → applicable → planAmendmentAndRestorationAtPartyExpense

def commissionRestorationMayProceed (judgmentNotCompliedWith restorationWorkNecessary : Prop) : Prop :=
  judgmentNotCompliedWith ∧ restorationWorkNecessary

def restorationNoticeCreatesGovernmentHypothec (coveredNoticeRegistered : Prop) : Prop :=
  coveredNoticeRegistered

def orderHomologationGate (section14OrderUncomplied eligibleApplicant
    noMoreThanThreeYearsSinceNotification : Prop) : Prop :=
  section14OrderUncomplied ∧ eligibleApplicant ∧ noMoreThanThreeYearsSinceNotification

def superiorCourtCessationApplicationGate (interestedApplicant contravention : Prop) : Prop :=
  interestedApplicant ∧ contravention

def commissionMustBeImpleaded (commissionIsApplicant : Prop) : Prop := ¬ commissionIsApplicant

def courtMayOrderWorksAtIdentifiedPersonsExpense (coveredJudgment : Prop) : Prop :=
  coveredJudgment

end QuebecLaw.AgriculturalLand.Provisions181To225
