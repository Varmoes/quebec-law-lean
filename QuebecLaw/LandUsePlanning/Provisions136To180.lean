namespace QuebecLaw.LandUsePlanning.Provisions136To180

inductive PlanKind
  | regionalCounty | metropolitan
  deriving DecidableEq

def consistencyOpinionLimit56_14 : PlanKind → Nat
  | .regionalCounty => 120
  | .metropolitan => 180

def partnerOpinion56_7
    (partnerCouncilResolution certifiedCopySent : Prop) (daysFromDispatch : Nat) : Prop :=
  partnerCouncilResolution ∧ certifiedCopySent ∧ daysFromDispatch ≤ 60

def meetingRequired56_8
    (atLeastOneMeeting appliesRelevantLocationRule : Prop) : Prop :=
  atLeastOneMeeting ∧ appliesRelevantLocationRule

def meetingCommittee56_9
    (establishedByCouncil designatedCouncilMembers eligibleChair : Prop) : Prop :=
  establishedByCouncil ∧ designatedCouncilMembers ∧ eligibleChair

def settingMeeting56_10
    (councilSetsDetails secretaryWithinDelegation : Prop) : Prop :=
  councilSetsDetails ∨ secretaryWithinDelegation

def meetingNotice56_11
    (newspaperNoticeAndDetails mentionsPlacesToConsult summaryIncluded alternativeAuthorizedSummaryDistributed : Prop) (daysBeforeMeeting : Nat) : Prop :=
  newspaperNoticeAndDetails ∧ mentionsPlacesToConsult ∧ (summaryIncluded ∨ alternativeAuthorizedSummaryDistributed) ∧ 30 ≤ daysBeforeMeeting

def publicMeeting56_12
    (explainsDraft hearsThoseWishingToBeHeard : Prop) : Prop :=
  explainsDraft ∧ hearsThoseWishingToBeHeard

def metroMeetingTerritory56_12_1
    (metropolitanCommunity coveredStatutoryTerritory : Prop) : Prop :=
  metropolitanCommunity ∧ coveredStatutoryTerritory

def alternateMetroCommittee56_12_2
    (montrealMeeting committeeUnderC3701Section50 quebecMeeting committeeUnderC3702Section41 : Prop) : Prop :=
  (montrealMeeting ∧ committeeUnderC3701Section50) ∨ (quebecMeeting ∧ committeeUnderC3702Section41)

def postingInAffectedMunicipalities56_12_3
    (postedAtEveryAffectedMunicipalOffice : Prop) (daysBeforeMeeting : Nat) : Prop :=
  postedAtEveryAffectedMunicipalOffice ∧ 30 ≤ daysBeforeMeeting

def meetingConcernsEntireRCM56_12_4
    (allLocalTerritoriesHaveMeetings specificallyAssignedAllTerritories : Prop) : Prop :=
  ¬ (allLocalTerritoriesHaveMeetings ∨ specificallyAssignedAllTerritories)

def locationsIdentified56_12_5
    (councilIdentifiesEveryRequiredMunicipality : Prop) : Prop :=
  councilIdentifiesEveryRequiredMunicipality

def montrealMeetingCoverage56_12_6
    (montrealAgglomeration longueuilAgglomeration laval mirabelAndScheduleIIIGroup scheduleIVGroup : Prop) : Prop :=
  montrealAgglomeration ∧ longueuilAgglomeration ∧ laval ∧ mirabelAndScheduleIIIGroup ∧ scheduleIVGroup

def quebecMeetingCoverage56_12_7
    (quebecAgglomeration levis ileOrleans coteDeBeaupre jacquesCartier : Prop) : Prop :=
  quebecAgglomeration ∧ levis ∧ ileOrleans ∧ coteDeBeaupre ∧ jacquesCartier

def rcmPublicMeetings56_12_8
    (heldInRCMTerritory allQualifyingRequestsHonoured : Prop) (coveredPopulation totalPopulation : Nat) : Prop :=
  heldInRCMTerritory ∧ allQualifyingRequestsHonoured ∧ coveredPopulation ≤ totalPopulation ∧ 2 * totalPopulation ≤ 3 * coveredPopulation

def adoptionTiming56_13
    (consultationPeriodEnded : Prop) (opinionCutoff lastMeetingDay adoptionDay : Nat) : Prop :=
  consultationPeriodEnded ∧ opinionCutoff < adoptionDay ∧ lastMeetingDay < adoptionDay

def ministerConsistencyOpinion56_14
    (sentToResponsibleBody inconsistentOpinion reasonsReplacementRequestAndPartnerCopies : Prop) (planKind : PlanKind) (daysFromReceipt : Nat) : Prop :=
  sentToResponsibleBody ∧ daysFromReceipt ≤ consistencyOpinionLimit56_14 planKind ∧ (inconsistentOpinion → reasonsReplacementRequestAndPartnerCopies)

def replacementAfterInconsistency56_15
    (inconsistentOpinion replacementConsistent : Prop) (elapsedDays replacementLimitDays : Nat) : Prop :=
  inconsistentOpinion ∧ replacementConsistent ∧ elapsedDays ≤ replacementLimitDays

def governmentAmendmentGround56_16
    (periodExpired noReplacement timelyReplacementStillInconsistent ministerRecommends : Prop) : Prop :=
  (periodExpired ∧ noReplacement) ∨ (timelyReplacementStillInconsistent ∧ ministerRecommends)

def planCommences56_17
    (commencementRouteVerified : Prop) : Prop :=
  commencementRouteVerified

def commencementNotice56_18
    (publishedPromptly dateInNewspaper certifiedCopiesSimultaneouslySentToPartners : Prop) : Prop :=
  publishedPromptly ∧ dateInNewspaper ∧ certifiedCopiesSimultaneouslySentToPartners

def summaryDistribution57
    (statesEffectiveDate localNewspaper councilChoseDeliveryToAllAddresses : Prop) (elapsedDays : Nat) : Prop :=
  statesEffectiveDate ∧ (localNewspaper ∨ councilChoseDeliveryToAllAddresses) ∧ elapsedDays ≤ 90

def metropolitanAmendmentVote57_2
    (quebecMetropolitan levisMajority combinedThreeRCMMajority : Prop) (votesFor votesCast : Nat) : Prop :=
  0 < votesCast ∧ votesFor ≤ votesCast ∧ 2 * votesCast ≤ 3 * votesFor ∧ (quebecMetropolitan → levisMajority ∧ combinedThreeRCMMajority)

def agriculturalOpinionContents57_3
    (coveredRCMRevision agriculturalZoneIncluded guidesAndOdourSeparationParameters : Prop) : Prop :=
  (coveredRCMRevision ∧ agriculturalZoneIncluded) → guidesAndOdourSeparationParameters

def metropolitanReview57_4
    (affectedRCMPlan conforms approves refusalStatesReasonsAndProvisions : Prop) (elapsedDays : Nat) : Prop :=
  affectedRCMPlan ∧ elapsedDays ≤ 60 ∧ (conforms → approves) ∧ (¬ conforms → ¬ approves ∧ refusalStatesReasonsAndProvisions)

def bylawAssessmentRequest57_5
    (approvalWithheld certifiedCopiesAndBylawNotified : Prop) (elapsedDays : Nat) : Prop :=
  approvalWithheld ∧ certifiedCopiesAndBylawNotified ∧ elapsedDays ≤ 45

def bylawAssessment57_6
    (copiesSent conformityFound certificateIssuedAndCertifiedCopySent : Prop) (elapsedDays : Nat) : Prop :=
  elapsedDays ≤ 60 ∧ copiesSent ∧ (conformityFound → certificateIssuedAndCertifiedCopySent)

def bylawReplacement57_7
    (recognizedNonconformity replacesWithConformingBylaw : Prop) : Prop :=
  recognizedNonconformity → replacesWithConformingBylaw

def territorialPlanCommencement57_8
    (affectedRCMPlan certificateIssued : Prop) : Prop :=
  affectedRCMPlan ∧ certificateIssued

def ministerRequestsRevision57_9
    (warrantedByNewDirections unsatisfactoryTargetReport considersRevisionAgeWarrantsRequest : Prop) (yearsSinceRevision : Nat) : Prop :=
  warrantedByNewDirections ∨ unsatisfactoryTargetReport ∨ (considersRevisionAgeWarrantsRequest ∧ 12 < yearsSinceRevision)

def amendmentConcordance58
    (namedAuthority necessaryConcordanceBylaw adopted : Prop) (elapsedMonths : Nat) : Prop :=
  namedAuthority ∧ necessaryConcordanceBylaw ∧ adopted ∧ elapsedMonths ≤ 6

def metropolitanRevisionConcordance58_1
    (rcmWhollyOrPartlyWithinMetro necessaryConcordanceBylaw adopted : Prop) (elapsedYears : Nat) : Prop :=
  rcmWhollyOrPartlyWithinMetro ∧ necessaryConcordanceBylaw ∧ adopted ∧ elapsedYears ≤ 2

def rcmNoAmendmentResolution58_2
    (revisedMetroPlanInForce coveredRCM passedResolution certifiedCopyAndPublicNoticePrompt : Prop) : Prop :=
  revisedMetroPlanInForce ∧ coveredRCM ∧ passedResolution ∧ certifiedCopyAndPublicNoticePrompt

def noAmendmentResolutionApproved58_3
    (expressApproval decisionWithin120Days : Prop) : Prop :=
  expressApproval ∨ ¬ decisionWithin120Days

def rcmPlanAssessmentRequest58_4
    (metroWithheldApproval certifiedCopiesAndPlanNotified : Prop) (elapsedDays : Nat) : Prop :=
  metroWithheldApproval ∧ certifiedCopiesAndPlanNotified ∧ elapsedDays ≤ 45

def rcmPlanAssessment58_5
    (copiesSentToRCMAndMetro : Prop) (elapsedDays : Nat) : Prop :=
  elapsedDays ≤ 60 ∧ copiesSentToRCMAndMetro

def rcmRevisionConcordance59
    (municipalityWithinRCM necessaryConcordanceBylaw adopted : Prop) (elapsedYears : Nat) : Prop :=
  municipalityWithinRCM ∧ necessaryConcordanceBylaw ∧ adopted ∧ elapsedYears ≤ 2

def municipalNoAmendmentResolution59_1
    (revisedRCMPlanInForce municipalityWithinRCM resolutionAdopted certifiedCopyAndNoticePrompt : Prop) : Prop :=
  revisedRCMPlanInForce ∧ municipalityWithinRCM ∧ resolutionAdopted ∧ certifiedCopyAndNoticePrompt

def rcmReviewResolution59_2
    (conforms approves refusalReasoned certifiedCopySent : Prop) (elapsedDays : Nat) : Prop :=
  elapsedDays ≤ 120 ∧ certifiedCopySent ∧ (conforms → approves) ∧ (¬ conforms → ¬ approves ∧ refusalReasoned)

def municipalAssessmentRequest59_3
    (approvalWithheld decisionPeriodExpiredWithoutOpinion requiredNotificationsSent : Prop) (elapsedDays : Nat) : Prop :=
  (approvalWithheld ∨ decisionPeriodExpiredWithoutOpinion) ∧ requiredNotificationsSent ∧ elapsedDays ≤ 15

def municipalAssessment59_4
    (assessmentIssued copiesSentToMunicipalityAndRCM : Prop) (elapsedDays : Nat) : Prop :=
  assessmentIssued ∧ elapsedDays ≤ 60 ∧ copiesSentToMunicipalityAndRCM


def localCouncilRequest56_12_8 (withinRCM certifiedResolutionSent : Prop) (elapsedDays : Nat) :
    Prop :=
  withinRCM ∧ certifiedResolutionSent ∧ elapsedDays ≤ 20

inductive CommencementRoute
  | favorableOpinion (notificationDay : Nat)
  | prescribedPeriodExpiredWithoutOpinion (expiryDay : Nat)
  | governmentOrder (specifiedDay : Nat)
  deriving DecidableEq

def commencementDay56_17 : CommencementRoute → Nat
  | .favorableOpinion day | .prescribedPeriodExpiredWithoutOpinion day | .governmentOrder day => day

def deemedConformity57_4 (absentResolutionWithin60Days : Prop) : Prop :=
  absentResolutionWithin60Days

def effectiveDay57_8 (section5617Day certificateDay : Nat) : Nat :=
  max section5617Day certificateDay

def ordinaryRevisionDeadlineYears57_9 : Nat := 3

end QuebecLaw.LandUsePlanning.Provisions136To180
