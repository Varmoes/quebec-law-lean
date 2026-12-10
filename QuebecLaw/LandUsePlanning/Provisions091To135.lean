namespace QuebecLaw.LandUsePlanning.Provisions091To135

/-- A-19.1, s. 53.2. Meeting territories, settings and delegation. -/
def publicMeetingArrangementsComply (municipalitiesIdentified timeDateAndPlaceSet councilOrAuthorizedSecretary : Prop) : Prop :=
  municipalitiesIdentified ∧ timeDateAndPlaceSet ∧ councilOrAuthorizedSecretary

/-- A-19.1, s. 53.3. Minimum lead time and publication territory. -/
def publicMeetingPublicationTimely (leadDays : Nat) (newspaperInTerritory : Prop) : Prop :=
  15 ≤ leadDays ∧ newspaperInTerritory

/-- A-19.1, s. 53.4. Explanation and opportunity to be heard. -/
def publicMeetingConductComplies (proposalAndEffectsExplained willingPersonsAndBodiesHeard : Prop) : Prop :=
  proposalAndEffectsExplained ∧ willingPersonsAndBodiesHeard

/-- A-19.1, s. 53.5. Later of the two earliest adoption dates. -/
def planAmendmentAdoptionTimely (date opinionStageEarliest publicStageEarliest : Nat) : Prop :=
  max opinionStageEarliest publicStageEarliest ≤ date

/-- A-19.1, s. 53.6. Certified instruments sent to both recipient classes. -/
def amendmentCopiesTransmitted (ministerNotified eachPartnerSent certifiedByLawAndResolution : Prop) : Prop :=
  ministerNotified ∧ eachPartnerSent ∧ certifiedByLawAndResolution

/-- A-19.1, s. 53.7. Minister’s 45-day period for consistency opinion. -/
def ministerialOpinionTimely (daysFromReceipt : Nat) : Prop :=
  daysFromReceipt ≤ 45

/-- A-19.1, s. 53.8. Limited replacement and exception to earlier procedures. -/
def replacementConsultationExceptionApplies (inconsistentAmendment replacementDiffersOnlyToReflectOpinion : Prop) : Prop :=
  inconsistentAmendment ∧ replacementDiffersOnlyToReflectOpinion

/-- A-19.1, s. 53.8.1. Four conditions bypass ministerial review under sections 53.7–53.8. -/
def unchangedDraftExemptFromReview (unchanged favourableDraftOpinion noMinisterialFailureNotice resolutionAttestsConditions : Prop) : Prop :=
  unchanged ∧ favourableDraftOpinion ∧ noMinisterialFailureNotice ∧ resolutionAttestsConditions

/-- A-19.1, s. 53.9. Ordinary commencement and adoption route under section 53.8.1. -/
def planAmendmentInForce (unchangedDraftException adoptionReached noFailureToAct favourableOpinionNotified periodExpiredWithoutOpinion : Prop) : Prop :=
  (unchangedDraftException ∧ adoptionReached) ∨ (noFailureToAct ∧ (favourableOpinionNotified ∨ periodExpiredWithoutOpinion))

/-- A-19.1, s. 53.10. Renotification after remedy by resolution. -/
def renewedMinisterNotificationPermitted (remediedFailure councilResolution : Prop) : Prop :=
  remediedFailure ∧ councilResolution

/-- A-19.1, s. 53.11. Notice publication and simultaneous sending. -/
def effectiveDatePublicationComplies (datePublishedInTerritoryNewspaper certifiedCopiesSentToPartners contemporaneous : Prop) : Prop :=
  datePublishedInTerritoryNewspaper ∧ certifiedCopiesSentToPartners ∧ contemporaneous

/-- A-19.1, s. 53.11.1. Two statutory committee routes for public meetings. -/
def metropolitanPublicMeetingCommitteePermitted (montrealCommitteeEstablishedUnder50 quebecCommitteeEstablishedUnder41 : Prop) : Prop :=
  montrealCommitteeEstablishedUnder50 ∨ quebecCommitteeEstablishedUnder41

/-- A-19.1, s. 53.11.2. Two stages requiring concordance documentation. -/
def metropolitanConcordanceDocumentsRequired (draftAmendmentAdopted amendmentInForce : Prop) : Prop :=
  draftAmendmentAdopted ∨ amendmentInForce

/-- A-19.1, s. 53.11.3. Two-thirds vote and two additional Québec majorities. -/
def metropolitanApprovalThresholdMet (votesFor votesCast : Nat) (isQuebecCommunity levisMajority combinedRcmMajority : Prop) : Prop :=
  0 < votesCast ∧ votesFor ≤ votesCast ∧ 2 * votesCast ≤ 3 * votesFor ∧ (isQuebecCommunity → levisMajority ∧ combinedRcmMajority)

/-- A-19.1, s. 53.11.4. Draft concordance description and associated certified dispatch. -/
def rcmDraftConcordanceDocumentComplies (requiredProgramAndByLawChanges requiredNewByLaws certifiedCopiesWithDraft : Prop) : Prop :=
  requiredProgramAndByLawChanges ∧ requiredNewByLaws ∧ certifiedCopiesWithDraft

/-- A-19.1, s. 53.11.5. Additional opinion contents for RCMs with an agricultural zone. -/
def agriculturalOpinionContentsComply (agriculturalZoneIncluded includesSection5Guidelines includesOdourDistanceParameters : Prop) : Prop :=
  agriculturalZoneIncluded → includesSection5Guidelines ∧ includesOdourDistanceParameters

/-- A-19.1, s. 53.11.6. Extra coordination and deadline for office postings. -/
def rcmMeetingNoticePostingComplies (postedAllRelevantMunicipalOffices withinSection53_3Deadline : Prop) : Prop :=
  postedAllRelevantMunicipalOffices ∧ withinSection53_3Deadline

/-- A-19.1, s. 53.11.6.1. RCM may request a metropolitan opinion with resolution. -/
def metropolitanDraftOpinionRequestPermitted (draftConcernsMetropolitanArea councilResolution : Prop) : Prop :=
  draftConcernsMetropolitanArea ∧ councilResolution

/-- A-19.1, s. 53.11.6.2. Deadline, conformity assessment and reasons. -/
def metropolitanDraftOpinionComplies (daysSinceResolutionReceived : Nat) (conformityOpinion reasonsIfNonconforming : Prop) : Prop :=
  daysSinceResolutionReceived ≤ 45 ∧ conformityOpinion ∧ reasonsIfNonconforming

/-- A-19.1, s. 53.11.7. Conformity and failure-to-act gate on approval. -/
def metropolitanFinalApprovalRequired (concernsMetropolitanArea conformity noFailureOrStatutoryException : Prop) : Prop :=
  concernsMetropolitanArea ∧ conformity ∧ noFailureOrStatutoryException

/-- A-19.1, s. 53.11.7.1. RCM resolution after remedy for renotification. -/
def renewedMetropolitanNotificationPermitted (remediedFailure councilResolution : Prop) : Prop :=
  remediedFailure ∧ councilResolution

/-- A-19.1, s. 53.11.8. Conformity assessment referral and 45-day receipt deadline. -/
def commissionAssessmentRequestTimely (days : Nat) (metropolitanApprovalWithheld certifiedDocumentsReceived : Prop) : Prop :=
  metropolitanApprovalWithheld ∧ certifiedDocumentsReceived ∧ days ≤ 45

/-- A-19.1, s. 53.11.9. Undisputed-only or separate disputed and undisputed by-laws. -/
def splitByLawRoutePermitted (approvalWithheld retainsOnlyUndisputedElements additionalDisputedByLawWhenElected : Prop) : Prop :=
  approvalWithheld ∧ retainsOnlyUndisputedElements ∧ additionalDisputedByLawWhenElected

/-- A-19.1, s. 53.11.10. Sixty-day period for Commission’s assessment. -/
def commissionAssessmentTimely (daysSinceResolutionReceived : Nat) : Prop :=
  daysSinceResolutionReceived ≤ 60

/-- A-19.1, s. 53.11.11. Duty to request replacement following two triggering outcomes. -/
def requiredReplacementTriggered (requiredBy58Or58_1 nonconformityDetermined noTimelyAssessmentApplication : Prop) : Prop :=
  requiredBy58Or58_1 ∧ (nonconformityDetermined ∨ noTimelyAssessmentApplication)

/-- A-19.1, s. 53.11.12. Exception to earlier amendment procedure for limited replacement. -/
def conformityReplacementConsultationException (changesOnlyToEnsureMetropolitanConformity : Prop) : Prop :=
  changesOnlyToEnsureMetropolitanConformity

/-- A-19.1, s. 53.11.12.1. Four conditions bypass metropolitan review stages. -/
def unchangedDraftExemptFromMetropolitanReview (unchanged draftConformityOpinion noFailureNotice resolutionAttestsConditions : Prop) : Prop :=
  unchanged ∧ draftConformityOpinion ∧ noFailureNotice ∧ resolutionAttestsConditions

/-- A-19.1, s. 53.11.13. Substitute adoption following RCM default. -/
def metropolitanSubstituteAdoptionPermitted (requiredRcmByLaw missedApplicableDeadline : Prop) : Prop :=
  requiredRcmByLaw ∧ missedApplicableDeadline

/-- A-19.1, s. 53.11.14. Later applicable commencement date or adoption when both exemptions apply. -/
def rcmMetropolitanEffectiveDate (section53_9Date conformityCertificateDate adoptionDate : Nat) (bothExceptionsMet : Bool) : Nat :=
  if bothExceptionsMet then adoptionDate else max section53_9Date conformityCertificateDate

/-- A-19.1, s. 53.12. Three grounds for requesting a plan amendment. -/
def ministerPlanAmendmentRequestGrounds (newPolicyDirections unmetTargetInReport publicSafetyImprovement : Prop) : Prop :=
  newPolicyDirections ∨ unmetTargetInReport ∨ publicSafetyImprovement

/-- A-19.1, s. 53.13. Request based on deficient protection and reasoned opinion. -/
def wetlandProtectionAmendmentRequestGrounds (inadequateProtectionConsideringLocality reasonedOpinionStatesNatureAndPurpose : Prop) : Prop :=
  inadequateProtectionConsideringLocality ∧ reasonedOpinionStatesNatureAndPurpose

/-- A-19.1, s. 53.15. Priority of special provisions. -/
def specialSubdivisionRulesPrevail (specialRuleUnderSubdivision3Or4 conflictsWithGeneralRule : Prop) : Prop :=
  specialRuleUnderSubdivision3Or4 ∧ conflictsWithGeneralRule

/-- A-19.1, s. 53.17. Partner body status for metropolitan plan revision. -/
def metropolitanRevisionPartnerBody (rcm territorialOverlap territorialContiguity : Prop) : Prop :=
  rcm ∧ (territorialOverlap ∨ territorialContiguity)

/-- A-19.1, s. 53.18. School board council defined by commissioners. -/
def schoolBoardCouncilDefinition (isCouncilOfCommissioners : Prop) : Prop :=
  isCouncilOfCommissioners

/-- A-19.1, s. 54. Revision initiation and notice to all specified recipients. -/
def revisionIntentionNoticeComplies (responsibleBodyInitiates ministerAndEveryPartnerNotified : Prop) : Prop :=
  responsibleBodyInitiates ∧ ministerAndEveryPartnerNotified

/-- A-19.1, s. 56.3. First draft adoption and certified dispatch. -/
def firstDraftDispatchComplies (firstDraftAdopted certifiedDraftAndResolution ministerNotified partnersSent : Prop) : Prop :=
  firstDraftAdopted ∧ certifiedDraftAndResolution ∧ ministerNotified ∧ partnersSent

/-- A-19.1, s. 56.4. Separate ministerial deadlines for metropolitan and RCM revisions. -/
def firstDraftMinisterOpinionTimely (daysSinceReceipt : Nat) (metropolitanPlan : Bool) : Prop :=
  if metropolitanPlan then daysSinceReceipt ≤ 180 else daysSinceReceipt ≤ 120

/-- A-19.1, s. 56.5. Certified resolution and 120-day deadline. -/
def partnerFirstDraftOpinionTimely (daysSinceDispatch : Nat) (certifiedResolution : Prop) : Prop :=
  daysSinceDispatch ≤ 120 ∧ certifiedResolution

/-- A-19.1, s. 56.6. Adoption after first opinion stage and required changes. -/
def secondDraftAdoptionComplies (afterOpinionStage ministerialObjectionsAddressed : Prop) : Prop :=
  afterOpinionStage ∧ ministerialObjectionsAddressed

end QuebecLaw.LandUsePlanning.Provisions091To135
