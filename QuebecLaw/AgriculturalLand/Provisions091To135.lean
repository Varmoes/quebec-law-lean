namespace QuebecLaw.AgriculturalLand.Provisions091To135

/-- P-41.1, s. 50. Plan, opinion and conditional inclusion of municipal agreement. -/
def zonePlanApprovalSubmissionComplies (planSubmitted commissionOpinionIncluded municipalAgreementIncludedIfReached : Prop) : Prop :=
  planSubmitted ∧ commissionOpinionIncluded ∧ municipalAgreementIncludedIfReached

/-- P-41.1, s. 51. Three items filed in the commission head office. -/
def zoneDecreeHeadOfficeFilingComplies (decreeFiled planFiled technicalDescriptionFiled : Prop) : Prop :=
  decreeFiled ∧ planFiled ∧ technicalDescriptionFiled

/-- P-41.1, s. 52. Certified dispatch to two recipients. -/
def zoneDecreeDispatchComplies (twoCertifiedSetsToLocalClerk certifiedSetToLandRegistrar : Prop) : Prop :=
  twoCertifiedSetsToLocalClerk ∧ certifiedSetToLandRegistrar

/-- P-41.1, s. 53. Publication in both prescribed outlets. -/
def zoneCommencementNoticeComplies (gazettePublished localNewspaperPublished : Prop) : Prop :=
  gazettePublished ∧ localNewspaperPublished

/-- P-41.1, s. 54. Specified restrictions cease applying to lots outside the zone in affected municipality. -/
def specifiedAgriculturalRestrictionsCease (decreeInForce lotInAffectedMunicipality lotOutsideZone : Prop) : Prop :=
  decreeInForce ∧ lotInAffectedMunicipality ∧ lotOutsideZone

/-- P-41.1, s. 55. Commission approval gate for specified acts in agricultural zone. -/
def unauthorizedAgriculturalZoneActProhibited (lotInZone actCoveredBy26Through29Or70 commissionAuthorized : Prop) : Prop :=
  lotInZone ∧ actCoveredBy26Through29Or70 ∧ ¬ commissionAuthorized

/-- P-41.1, s. 56. Identifies six rules applying with adaptations. -/
def adaptedAgriculturalZoneRuleApplies (sectionNumber : Nat) : Prop :=
  (30 ≤ sectionNumber ∧ sectionNumber ≤ 33) ∨ sectionNumber = 40 ∨ sectionNumber = 41

/-- P-41.1, s. 57. Commission retains decision authority over pending covered applications. -/
def pendingApplicationMayBeDecidedAfterDecree (filedBeforeDecreeInForce lotInNewZone : Prop) : Prop :=
  filedBeforeDecreeInForce ∧ lotInNewZone

/-- P-41.1, s. 57.1. Deeming rule for two types of authorized resolutions. -/
def resolutionTreatedAsZoningByLaw (grantUnder145_34 grantUnder145_38 forSpecifiedSubdivisions : Prop) : Prop :=
  (grantUnder145_34 ∨ grantUnder145_38) ∧ forSpecifiedSubdivisions

/-- P-41.1, s. 58. Application requirement for inclusion or covered lot acts. -/
def agriculturalApplicationRequired (inclusionRequested coveredLotActRequiresAuthorization qualifyingApplicantAndPurpose : Prop) : Prop :=
  qualifyingApplicantAndPurpose ∧ (inclusionRequested ∨ coveredLotActRequiresAuthorization)

/-- P-41.1, s. 58.1. Sixty-day local recommendation and information obligation. -/
def municipalRecommendationTimely (daysSinceCommissionNotice : Nat) (recommendationAndRequiredInformationSent : Prop) : Prop :=
  daysSinceCommissionNotice ≤ 60 ∧ recommendationAndRequiredInformationSent

/-- P-41.1, s. 58.2. Core grounds and off-zone alternatives for new non-agricultural use. -/
def localRecommendationContentsComply (reasons regionalCharacteristics statutoryCriteria zoningOrInterimRules newNonAgriculturalUse outsideAreasDescribed : Prop) : Prop :=
  reasons ∧ regionalCharacteristics ∧ statutoryCriteria ∧ zoningOrInterimRules ∧ (newNonAgriculturalUse → outsideAreasDescribed)

/-- P-41.1, s. 58.3. Entry in general register at expiry of sixty days. -/
def registrationDueAfterWaitingPeriod (section58Application sixtyDaysElapsed : Prop) : Prop :=
  section58Application ∧ sixtyDaysElapsed

/-- P-41.1, s. 58.4. Commission requests recommendations for covered public application. -/
def publicApplicantRecommendationRequestsRequired (qualifiesUnderSection58SecondParagraph : Prop) : Prop :=
  qualifiesUnderSection58SecondParagraph

/-- P-41.1, s. 58.5. Ordinary conformity statement and alternative after inconsistency. -/
def zoningAdmissibilityGate (consistentStatementReceived inconsistentStatementReceived proposedCorrectiveByLaw consistencyConfirmedByRcmOrCommunity : Prop) : Prop :=
  consistentStatementReceived ∨ (inconsistentStatementReceived ∧ proposedCorrectiveByLaw ∧ consistencyConfirmedByRcmOrCommunity)

/-- P-41.1, s. 58.6. Section 58.5 exception for reinclusion after revision. -/
def reinclusionExceptionApplies (producerApplies lotWithdrawnOnRevision seeksReinclusion : Prop) : Prop :=
  producerApplies ∧ lotWithdrawnOnRevision ∧ seeksReinclusion

/-- P-41.1, s. 58.7. Modification of RCM groupings only after changed or new policy directions. -/
def governmentGroupChangeAvailable (changedOrNewGovernmentPolicyDirections : Prop) : Prop :=
  changedOrNewGovernmentPolicyDirections

/-- P-41.1, s. 59. Applicant eligibility and collective residential land gate. -/
def collectiveResidentialApplicationWithinScope (rcmOrCommunityApplicant residentialUseInAgriculturalZone qualifiesLandAndSectorCriteria : Prop) : Prop :=
  rcmOrCommunityApplicant ∧ residentialUseInAgriculturalZone ∧ qualifiesLandAndSectorCriteria

/-- P-41.1, s. 59.2. Three collective decision assessment requirements. -/
def collectiveDecisionAssessmentComplies (section62CriteriaConsidered overallZoneView sustainableAgriculturalDevelopment : Prop) : Prop :=
  section62CriteriaConsidered ∧ overallZoneView ∧ sustainableAgriculturalDevelopment

/-- P-41.1, s. 59.3. Collective filing prerequisite and maximum suspension. -/
def individualApplicationMayBeSuspended (months : Nat) (collectiveApplicationRegistered sameAreaAndCoveredResidentialUse : Prop) : Prop :=
  collectiveApplicationRegistered ∧ sameAreaAndCoveredResidentialUse ∧ months ≤ 36

/-- P-41.1, s. 59.4. Restated content supplants covered prior determinations. -/
def collectiveDecisionRestatementPrevails (sameTerritory previouslyDecided previousContentRestated : Prop) : Prop :=
  sameTerritory ∧ previouslyDecided ∧ previousContentRestated

/-- P-41.1, s. 59.5. Repeat filing restriction subject to commission permission. -/
def repeatCollectiveApplicationPermissionNeeded (sameTerritory sameGroundAlreadyDecided noPlanRevisionSinceDecision : Prop) : Prop :=
  sameTerritory ∧ sameGroundAlreadyDecided ∧ noPlanRevisionSinceDecision

/-- P-41.1, s. 60. Authority to require relevant information from applicant or other person. -/
def commissionInformationRequestWithinScope (informationOrDocumentsConsideredRelevant : Prop) : Prop :=
  informationOrDocumentsConsideredRelevant

/-- P-41.1, s. 60.1. Ordinary and collective observation periods. -/
def observationPeriodDays (collectiveApplicationUnder59 : Bool) : Nat :=
  if collectiveApplicationUnder59 then 45 else 30

/-- P-41.1, s. 60.2. Access to requested record copy on payment. -/
def commissionRecordCopyAvailable (applicantOrInterestedIntervener recordDocumentIdentified prescribedCostsPaid : Prop) : Prop :=
  applicantOrInterestedIntervener ∧ recordDocumentIdentified ∧ prescribedCostsPaid

/-- P-41.1, s. 61. Hearing notice to applicant or interveners and publication. -/
def publicHearingNoticeComplies (participantsNotified publishedInLocalNewspaper datesTimesAndPlaceIncluded : Prop) : Prop :=
  participantsNotified ∧ publishedInLocalNewspaper ∧ datesTimesAndPlaceIncluded

/-- P-41.1, s. 61.1. Off-zone alternatives assessment and impossibility exception. -/
def outsideAgriculturalZoneAlternativesConsidered (groupedRcmOrCommunity newNonAgriculturalUse impossibleToImplementElsewhere : Prop) : Prop :=
  groupedRcmOrCommunity ∧ newNonAgriculturalUse ∧ ¬ impossibleToImplementElsewhere

/-- P-41.1, s. 61.1.1. Two exceptions from section 61.1. -/
def outsideAlternativesExceptionApplies (collectiveApplicationUnder59 coveredProducerResidence : Prop) : Prop :=
  collectiveApplicationUnder59 ∨ coveredProducerResidence

/-- P-41.1, s. 61.2. Exclusion deeming for covered uses with qualifying contiguity. -/
def boundaryContiguousApplicationDeemedExclusion (newCoveredUse groupedRcmAndAdjacentToAgriculturalBoundary adjacentToUrbanizationBoundary : Prop) : Prop :=
  newCoveredUse ∧ (groupedRcmAndAdjacentToAgriculturalBoundary ∨ adjacentToUrbanizationBoundary)

/-- P-41.1, s. 61.3. Exclusion deeming where commission lacks required boundary assurance. -/
def nearBoundaryApplicationDeemedExclusion (coveredUse qualifyingNearBoundary commissionSatisfiedNoBoundaryChangeOrExtension : Prop) : Prop :=
  coveredUse ∧ qualifyingNearBoundary ∧ ¬ commissionSatisfiedNoBoundaryChangeOrExtension

/-- P-41.1, s. 61.4. Statutory lists and regulatory exceptions to deeming. -/
def exclusionDeemingExceptionApplies (listedUseOrWork coveredAdditionalRegulatoryException : Prop) : Prop :=
  listedUseOrWork ∨ coveredAdditionalRegulatoryException

/-- P-41.1, s. 61.5. Bars authorization of the proposed non-agricultural use on a deemed exclusion application. -/
def nonAgriculturalAuthorizationBar (deemedExclusionUnder61_2Or61_3 : Prop) : Prop :=
  deemedExclusionUnder61_2Or61_3

/-- P-41.1, s. 62. Covered decisions, advice and permits require those statutory factors. -/
def agriculturalDecisionRequiresStatutoryFactors (commissionConsideringCoveredMatter section12And62FactorsConsidered : Prop) : Prop :=
  commissionConsideringCoveredMatter → section12And62FactorsConsidered

/-- P-41.1, s. 62.1. Four excluded considerations. -/
def commissionFactorExcluded (objectAlreadyAchieved priorOffenceConsequence unrelatedEvidence cadastralRegistrationOfDivision : Prop) : Prop :=
  objectAlreadyAchieved ∨ priorOffenceConsequence ∨ unrelatedEvidence ∨ cadastralRegistrationOfDivision

/-- P-41.1, s. 62.2. Preliminary agricultural and occupant considerations. -/
def producerResidencePreliminaryReviewComplies (operationViabilityConsidered occupantOccupationIfApplicable labourNeedsIfApplicable beforeSection62Factors : Prop) : Prop :=
  operationViabilityConsidered ∧ occupantOccupationIfApplicable ∧ labourNeedsIfApplicable ∧ beforeSection62Factors

/-- P-41.1, s. 62.3. Deferral power until zone review when project may affect it. -/
def decisionMayBeDeferredForReview (commissionConsidersProjectMayAffectZoneReview : Prop) : Prop :=
  commissionConsidersProjectMayAffectZoneReview

/-- P-41.1, s. 62.5. Written notice and ten-day observation opportunity for unanticipated adverse decision. -/
def unexpectedAdverseDecisionNoticeComplies (daysAllowed : Nat) (priorWrittenAdministrativeJusticeNotice : Prop) : Prop :=
  priorWrittenAdministrativeJusticeNotice ∧ 10 ≤ daysAllowed

/-- P-41.1, s. 62.6. Prior favourable opinions for collective-scope decision. -/
def collectiveDecisionFavourableOpinionsGate (favourableOpinionFromEachInterestedPerson : Prop) : Prop :=
  favourableOpinionFromEachInterestedPerson

/-- P-41.1, s. 64. Written reasoned decision and prescribed recipients. -/
def commissionDecisionCommunicationComplies (substantiated writtenToApplicantAndInterestedPersons sentToTerritorialMunicipalitiesOrCommunities : Prop) : Prop :=
  substantiated ∧ writtenToApplicantAndInterestedPersons ∧ sentToTerritorialMunicipalitiesOrCommunities

/-- P-41.1, s. 64.1. Lapse after applicable period when required act has not occurred. -/
def authorizationLapses (applicableDeadlineExpired requiredCommencementOrRegistrationOccurred statutoryExemption : Prop) : Prop :=
  applicableDeadlineExpired ∧ ¬ requiredCommencementOrRegistrationOccurred ∧ ¬ statutoryExemption

/-- P-41.1, s. 64.2. Authority to annul on timely eligible request, subject to collective-scope exception. -/
def annulmentRequestWithinPower (beforeApplicableDeadline requesterIsRecipientOrOwner collectiveScopeDecision : Prop) : Prop :=
  beforeApplicableDeadline ∧ requesterIsRecipientOrOwner ∧ ¬ collectiveScopeDecision

/-- P-41.1, s. 65. Exclusive class of applicants for agricultural zone exclusion. -/
def exclusionApplicantEligible (rcmOrCommunity ownPurposeOrPromotedProject : Prop) : Prop :=
  rcmOrCommunity ∧ ownPurposeOrPromotedProject

end QuebecLaw.AgriculturalLand.Provisions091To135
