namespace QuebecLaw.LandUsePlanning.Provisions496To540

def regularizationNotice145_41_2
    (ascertainedWorkComplete councilRequiresRegistration carriesOriginalInformation registrationNumberAndCompletionStated : Prop) (elapsedDays : Nat) : Prop :=
  ascertainedWorkComplete ∧ councilRequiresRegistration ∧ carriesOriginalInformation ∧ registrationNumberAndCompletionStated ∧ elapsedDays ≤ 60

def registrationNotification145_41_3
    (registeredCoveredNotice notifiedOwner notifiedEveryRegisteredRightHolder : Prop) (elapsedDays : Nat) : Prop :=
  registeredCoveredNotice ∧ notifiedOwner ∧ notifiedEveryRegisteredRightHolder ∧ elapsedDays ≤ 20

def deteriorationList145_41_4
    (keepsList allNoticeInformation publishedOnMunicipalSite municipalSiteExists publishedOnRCMSite removedRegularizedEntries : Prop) : Prop :=
  keepsList ∧ allNoticeInformation ∧ (municipalSiteExists → publishedOnMunicipalSite) ∧ (¬ municipalSiteExists → publishedOnRCMSite) ∧ removedRegularizedEntries

def acquisitionGate145_41_5
    (registeredDeteriorationNotice workIncomplete vacancyBylawMet healthOrSafetyRisk coveredHeritageImmovable : Prop) (daysSinceRegistration vacancyBylawMinimumYears : Nat) : Prop :=
  registeredDeteriorationNotice ∧ workIncomplete ∧ 60 ≤ daysSinceRegistration ∧ ((vacancyBylawMet ∧ 1 ≤ vacancyBylawMinimumYears) ∨ healthOrSafetyRisk ∨ coveredHeritageImmovable)

def bylawFineBounds145_41_6
    (hasOccupancyMaintenanceBylaw : Prop) (minimum maximum : Nat) : Prop :=
  hasOccupancyMaintenanceBylaw ∧ minimum ≤ maximum ∧ maximum ≤ 250000

def minimumFineReasons145_41_7
    (aggravatingFactor minimumFine reasonsGiven : Prop) : Prop :=
  (aggravatingFactor ∧ minimumFine) → reasonsGiven

def expertAssessmentGate145_42
    (hasPlanningCommittee municipalBylaw applicableDividedTerritory expertAssessmentProduced committeeOpinionReceived : Prop) : Prop :=
  hasPlanningCommittee ∧ municipalBylaw ∧ applicableDividedTerritory ∧ expertAssessmentProduced ∧ committeeOpinionReceived

def permitIssuance145_43
    (certifiedAuthorizingResolution ordinaryStatutoryConditionsMet resolutionIssueConditionsMet : Prop) : Prop :=
  certifiedAuthorizingResolution ∧ ordinaryStatutoryConditionsMet ∧ resolutionIssueConditionsMet

def suspensionRequired145_44
    (seriousPublicSafetyReasons : Prop) : Prop :=
  seriousPublicSafetyReasons

def housingProjectAuthorization145_45
    (departsPlanningBylaw withinUrbanizationPerimeter prohibitedDepartureForRoadOrRail otherSpecialRestriction residentialUseAllowed planningProgramConformityEstablished : Prop) (dwellings residentialFloorArea otherFloorArea : Nat) : Prop :=
  departsPlanningBylaw ∧ 3 ≤ dwellings ∧ otherFloorArea < residentialFloorArea ∧ withinUrbanizationPerimeter ∧ ¬ prohibitedDepartureForRoadOrRail ∧ ¬ otherSpecialRestriction ∧ (residentialUseAllowed ∨ planningProgramConformityEstablished)

def associatedDemolition145_46
    (onProjectSite containsDwelling heritageImmovable : Prop) : Prop :=
  onProjectSite ∧ ¬ containsDwelling ∧ ¬ heritageImmovable

def projectConditions145_47
    (resolutionSetsEveryCondition requiresAgreement agreementMade : Prop) : Prop :=
  resolutionSetsEveryCondition ∧ (requiresAgreement → agreementMade)

def conformityDeemed145_48
    (coveredAuthorizationOrAmendment noOpinionWithin30Days : Prop) : Prop :=
  coveredAuthorizationOrAmendment ∧ noOpinionWithin30Days

def housingResolutionOffence145_49
    (contravenesAuthorizationCondition : Prop) : Prop :=
  contravenesAuthorizationCondition

def municipalCommitteeComposition146
    (establishedByMunicipalBylaw applicableLocalResidentsChosen : Prop) (councillors : Nat) : Prop :=
  establishedByMunicipalBylaw ∧ applicableLocalResidentsChosen ∧ 1 ≤ councillors

def municipalAppointments147
    (appointedByCouncilResolution : Prop) : Prop :=
  appointedByCouncilResolution

def municipalMemberTraining147_1
    (alreadyTrained completedTraining : Prop) (monthsFromStart : Nat) : Prop :=
  alreadyTrained ∨ (completedTraining ∧ monthsFromStart ≤ 3)

def municipalCommitteeFunding148
    (amountNeededForFunctions votedByCouncil : Prop) : Prop :=
  amountNeededForFunctions ∧ votedByCouncil

def regionalCommitteeComposition148_0_0_1
    (establishedByRCMBylaw distinctMunicipalCouncilMembers residentMembersRecruitedPublicly : Prop) (residentSeats totalSeats : Nat) : Prop :=
  establishedByRCMBylaw ∧ distinctMunicipalCouncilMembers ∧ residentMembersRecruitedPublicly ∧ residentSeats ≤ totalSeats ∧ totalSeats < 2 * residentSeats

def regionalCommitteePowers148_0_0_2
    (assignsPowerByBylaw powerInEnumeratedClass : Prop) : Prop :=
  assignsPowerByBylaw ∧ powerInEnumeratedClass

def regionalAppointments148_0_0_3
    (appointedByRCMCouncilResolution : Prop) : Prop :=
  appointedByRCMCouncilResolution

def regionalMemberTraining148_0_0_3_1
    (alreadyTrained completedTraining : Prop) (monthsFromStart : Nat) : Prop :=
  alreadyTrained ∨ (completedTraining ∧ monthsFromStart ≤ 3)

def regionalCommitteeFunding148_0_0_4
    (amountNeededForFunctions votedByCouncil : Prop) : Prop :=
  amountNeededForFunctions ∧ votedByCouncil

def municipalityHasEquivalentPowersAndDuties148_0_0_5
    (sharedCommitteeHasPlanningFunctions municipalityWithinRCM : Prop) : Prop :=
  sharedCommitteeHasPlanningFunctions ∧ municipalityWithinRCM

def municipalObservationOpportunity148_0_0_6
    (coveredOpinionOrRecommendation opportunityBeforeDecision : Prop) : Prop :=
  coveredOpinionOrRecommendation → opportunityBeforeDecision

def withdrawalNotice148_0_0_7
    (resolutionStatesIntention promptlySentToEveryCoveredMunicipality : Prop) (daysBeforeBylaw : Nat) : Prop :=
  resolutionStatesIntention ∧ promptlySentToEveryCoveredMunicipality ∧ 60 ≤ daysBeforeBylaw

def heritageImmovable148_0_1
    (recognizedImmovable locatedOnRecognizedSite inventoriedUnderSection120 : Prop) : Prop :=
  recognizedImmovable ∨ locatedOnRecognizedSite ∨ inventoriedUnderSection120

def demolitionBylawContents148_0_2
    (maintainedInForce authorizationRequired applicationProcedure generalCriteria heritageSpecificCriteria : Prop) : Prop :=
  maintainedInForce ∧ authorizationRequired ∧ applicationProcedure ∧ generalCriteria ∧ heritageSpecificCriteria

def publicNoticeWaiver148_0_2_1
    (bylawWaivesPublicNotice nonHeritageApplication : Prop) : Prop :=
  bylawWaivesPublicNotice ∧ nonHeritageApplication

def demolitionCommittee148_0_3
    (appointedCouncilMembers councilDesignated termOneYear : Prop) (councilSeats : Nat) : Prop :=
  appointedCouncilMembers ∧ councilDesignated ∧ termOneYear ∧ councilSeats = 3

def demolitionNotice148_0_5
    (visiblePosting includesObjectionRule publicationWaived publicNoticeImmediatelyPublished heritageApplication ministerCopyImmediatelySent : Prop) : Prop :=
  visiblePosting ∧ includesObjectionRule ∧ (¬ publicationWaived → publicNoticeImmediatelyPublished) ∧ (heritageApplication → ministerCopyImmediatelySent)

def lesseeNotice148_0_6
    (sentByApplicantToEachApplicableLessee : Prop) : Prop :=
  sentByApplicantToEachApplicableLessee

def objectionTiming148_0_7
    (writtenToMunicipalClerk withReasons : Prop) (daysFromStatutoryNotice : Nat) : Prop :=
  writtenToMunicipalClerk ∧ withReasons ∧ daysFromStatutoryNotice ≤ 10

def purchaseIntervention148_0_8
    (beforeDecision writtenToClerk seeksToPreserveRentalOrHeritage : Prop) : Prop :=
  beforeDecision ∧ writtenToClerk ∧ seeksToPreserveRentalOrHeritage

def postponement148_0_9
    (circumstancesJustify noPriorPostponementForSameReason : Prop) (monthsFromHearing : Nat) : Prop :=
  circumstancesJustify ∧ noPriorPostponementForSameReason ∧ monthsFromHearing ≤ 2

def heritageConsultation148_0_10
    (heritageApplication localHeritageCouncilExists consultedBeforeDecision : Prop) : Prop :=
  (heritageApplication ∧ localHeritageCouncilExists) → consultedBeforeDecision

def demolitionConditions148_0_12
    (authorizationGranted conditionsConcernDemolitionOrVacatedLand : Prop) : Prop :=
  authorizationGranted ∧ conditionsConcernDemolitionOrVacatedLand

def tenantDeparture148_0_13
    (lessorAuthorized deadlineAtOrAfterLeaseTerm deadlineAtOrAfterThreeMonthsFromCertificate : Prop) : Prop :=
  lessorAuthorized ∧ deadlineAtOrAfterLeaseTerm ∧ deadlineAtOrAfterThreeMonthsFromCertificate

def demolitionEvictionCompensationRequired148_0_14 (tenantEvictedFromDwelling : Prop) : Prop :=
  tenantEvictedFromDwelling

def demolitionEvictionCompensationPaid148_0_14 (paidMovingExpenses paidCivilCode1965Indemnity :
    Prop) : Prop :=
  paidMovingExpenses ∧ paidCivilCode1965Indemnity

def demolitionEvictionDefaultPaymentTiming148_0_14 (tribunalOrderedOtherwise
    indemnityOnDeparture movingExpensesOnPresentationOfVouchers : Prop) : Prop :=
  ¬ tribunalOrderedOtherwise → indemnityOnDeparture ∧ movingExpensesOnPresentationOfVouchers

def changeDemolitionDeadline148_0_15
    (reasonableCause requestedBeforeExpiry : Prop) : Prop :=
  reasonableCause ∧ requestedBeforeExpiry

def authorizationLapses148_0_16
    (deadlineExpired demolitionNotBegun : Prop) : Prop :=
  deadlineExpired ∧ demolitionNotBegun

def municipalCompletion148_0_17
    (workNotCompletedByDeadline : Prop) : Prop :=
  workNotCompletedByDeadline

def reasonedDecisionNotification148_0_18
    (reasoned immediatelySentToAllAffectedByRegisteredMail explainsApplicableReviewRules : Prop) : Prop :=
  reasoned ∧ immediatelySentToAllAffectedByRegisteredMail ∧ explainsApplicableReviewRules


def priorNoticeAllowsRepeatFine145_41_6 (registeredBeforeNewOwnerAcquired : Prop) : Prop :=
  registeredBeforeNewOwnerAcquired

def issueAfterSuspension145_44 (noQualifyingRegulationWithinTwelveMonths compliesWithFilingStandards :
    Prop) : Prop :=
  noQualifyingRegulationWithinTwelveMonths ∧ compliesWithFilingStandards

def authorizationConditionFineDollars145_49 (naturalPerson repeatOffence : Bool) : Nat :=
  (if naturalPerson then 1000 else 2000) * (if repeatOffence then 2 else 1)

def dependentBylawInoperative148_0_0_7 (requiresPlanningCommittee withdrawalBylawInForce
    municipalityLacksCommittee : Prop) : Prop :=
  requiresPlanningCommittee ∧ withdrawalBylawInForce ∧ municipalityLacksCommittee

def councilAssumesDemolitionFunctions148_0_3 (assignedByDemolitionBylaw : Prop) : Prop :=
  assignedByDemolitionBylaw

def publicHearingRequired148_0_7 (heritageImmovable advisable : Prop) : Prop :=
  heritageImmovable ∨ advisable

def leaseExtends148_0_16 (authorizationLapsed lesseeOccupiesAtExpiry : Prop) : Prop :=
  authorizationLapsed ∧ lesseeOccupiesAtExpiry

end QuebecLaw.LandUsePlanning.Provisions496To540
