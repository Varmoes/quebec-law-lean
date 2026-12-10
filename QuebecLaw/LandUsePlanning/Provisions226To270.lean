namespace QuebecLaw.LandUsePlanning.Provisions226To270

/-- A-19.1, s. 79.1. Implementation power for a qualifying flood risk management plan. -/
def floodPlanBylawAvailable (planPreparedUnderRegulation : Prop) : Prop :=
  planPreparedUnderRegulation

/-- A-19.1, s. 79.2. Place-specific regulatory power. -/
def localConstraintStandardAvailable (determinedPlace qualifyingConstraint : Prop) : Prop :=
  determinedPlace ∧ qualifyingConstraint

/-- A-19.1, s. 79.3. Authority over private forest tree planting and felling. -/
def privateForestBylawAvailable (plantingOrFelling protectsAndManagesPrivateForests : Prop) : Prop :=
  plantingOrFelling ∧ protectsAndManagesPrivateForests

/-- A-19.1, s. 79.4. Lists powers incorporated by reference. -/
def adaptedRegulatoryPowers : List Nat :=
  [113, 115, 118, 119]

/-- A-19.1, s. 79.5. Designation duty in each municipality where §79.1 or §79.2 applies. -/
def enforcementOfficerDesignationRequired (coveredBylawAppliesToMunicipality : Prop) : Prop :=
  coveredBylawAppliesToMunicipality

/-- A-19.1, s. 79.6. Invokes §145.42 power for the classified §79.2(1) route. -/
def adaptedAdvisoryPowerAvailable (hasLandDevelopmentCommittee exercisesSection792FirstPower : Prop) : Prop :=
  hasLandDevelopmentCommittee ∧ exercisesSection792FirstPower

/-- A-19.1, s. 79.7. Draft adoption and prompt circulation. -/
def draftAdoptionAndTransmissionComply (draftAdopted sentToRequiredRecipientsPromptly : Prop) : Prop :=
  draftAdopted ∧ sentToRequiredRecipientsPromptly

/-- A-19.1, s. 79.8. Eligible draft and certified request resolution. -/
def ministerialDraftOpinionRequestComplies (coveredDraft certifiedResolutionNotified : Prop) : Prop :=
  coveredDraft ∧ certifiedResolutionNotified

/-- A-19.1, s. 79.9. 45-day Ministerial opinion deadline. -/
def ministerialDraftOpinionTimely (daysAfterResolutionReceipt : Nat) : Prop :=
  daysAfterResolutionReceipt ≤ 45

/-- A-19.1, s. 79.10. 45-day response window for affected municipality or community. -/
def territorialDraftOpinionTimely (territoryConcerned : Prop) (daysAfterReceipt : Nat) : Prop :=
  territoryConcerned ∧ daysAfterReceipt ≤ 45

/-- A-19.1, s. 79.10.1. Request gate for a §79.2 draft affecting metropolitan territory. -/
def metropolitanDraftOpinionMayBeRequested (section792Draft concernsMetropolitanTerritory : Prop) : Prop :=
  section792Draft ∧ concernsMetropolitanTerritory

/-- A-19.1, s. 79.10.2. 45-day metropolitan opinion deadline. -/
def metropolitanDraftOpinionTimely (daysAfterResolutionReceipt : Nat) : Prop :=
  daysAfterResolutionReceipt ≤ 45

/-- A-19.1, s. 79.11. At least one meeting in the territory concerned. -/
def requiredPublicMeetingsHeld (meetingsInConcernedTerritory : Nat) : Prop :=
  1 ≤ meetingsInConcernedTerritory

/-- A-19.1, s. 79.12. Council-appointed committee and permitted chair. -/
def publicMeetingCommitteeComplies (establishedByCouncil designatedCouncilMembers permittedChair : Prop) : Prop :=
  establishedByCouncil ∧ designatedCouncilMembers ∧ permittedChair

/-- A-19.1, s. 79.13. 15-day minimum for publication and posting. -/
def meetingNoticeTimingComplies (publicationAndPostingCompleted : Prop) (daysBeforeMeeting : Nat) : Prop :=
  publicationAndPostingCompleted ∧ 15 ≤ daysBeforeMeeting

/-- A-19.1, s. 79.14. Draft explanation and opportunity to be heard. -/
def publicMeetingDutiesComplied (draftExplained allWishingToSpeakHeard : Prop) : Prop :=
  draftExplained ∧ allWishingToSpeakHeard

/-- A-19.1, s. 79.15. Consultation completion before adoption. -/
def draftConsultationPeriodEnded (requiredMeetingsHeld opinionsObtainedOrPeriodsExpired : Prop) : Prop :=
  requiredMeetingsHeld ∧ opinionsObtainedOrPeriodsExpired

/-- A-19.1, s. 79.16. Certified filings and management materials. -/
def floodBylawFilingComplies (certifiedBylawAndResolution managementPlanAndRequiredMaterial : Prop) : Prop :=
  certifiedBylawAndResolution ∧ managementPlanAndRequiredMaterial

/-- A-19.1, s. 79.17. Criteria, policy consistency and 90-day decision period. -/
def floodBylawApprovalTimely (meetsRegulatoryCriteria consistentWithPolicy : Prop) (daysAfterReceipt : Nat) : Prop :=
  meetsRegulatoryCriteria ∧ consistentWithPolicy ∧ daysAfterReceipt ≤ 90

/-- A-19.1, s. 79.18. Three mandatory consultations before decision. -/
def nationalFloodConsultationComplies (environmentMinisterConsulted securityMinisterConsulted expertsConsulted : Prop) : Prop :=
  environmentMinisterConsulted ∧ securityMinisterConsulted ∧ expertsConsulted

/-- A-19.1, s. 79.19. Ministerial establishment under regulatory terms. -/
def expertCommitteeEstablishmentComplies (establishedByMinister regulatoryTermsSatisfied : Prop) : Prop :=
  establishedByMinister ∧ regulatoryTermsSatisfied

/-- A-19.1, s. 79.19.1. 120-day replacement window. -/
def floodBylawReplacementAvailable (approvalWithheld : Prop) (daysAfterNotification : Nat) : Prop :=
  approvalWithheld ∧ daysAfterNotification ≤ 120

/-- A-19.1, s. 79.19.2. Approval date or later specified day. -/
def floodBylawCommencementDay (approvalDay : Nat) (laterBylawDay : Option Nat) : Nat :=
  max approvalDay (laterBylawDay.getD approvalDay)

/-- A-19.1, s. 79.19.3. Ministerial filing and conditional metropolitan filing. -/
def constraintBylawFilingComplies (ministerNotified metropolitanTerritory certifiedCopySentToCommunity : Prop) : Prop :=
  ministerNotified ∧ (metropolitanTerritory → certifiedCopySentToCommunity)

/-- A-19.1, s. 79.19.4. Deemed policy consistency after lack of timely opinion. -/
def policyConsistencyDeemed (opinionWindowExpired noTimelyOpinion : Prop) : Prop :=
  opinionWindowExpired ∧ noTimelyOpinion

/-- A-19.1, s. 79.19.5. 120-day replacement following adverse policy opinion. -/
def constraintBylawPolicyReplacementAvailable (ministerFoundInconsistent : Prop) (daysAfterNotification : Nat) : Prop :=
  ministerFoundInconsistent ∧ daysAfterNotification ≤ 120

/-- A-19.1, s. 79.19.5.1. Three conditions to skip §§79.19.4 and 79.19.5. -/
def postAdoptionPolicyReviewException (unchangedDraft positiveDraftOpinion resolutionRecitesBoth : Prop) : Prop :=
  unchangedDraft ∧ positiveDraftOpinion ∧ resolutionRecitesBoth

/-- A-19.1, s. 79.19.6. Deemed conformity if no timely metropolitan resolution. -/
def metropolitanConformityDeemed (concernsMetropolitanTerritory windowExpired noTimelyResolution : Prop) : Prop :=
  concernsMetropolitanTerritory ∧ windowExpired ∧ noTimelyResolution

/-- A-19.1, s. 79.19.7. Commission receipt within 45 days following sending of the denial. -/
def commissionReferralTimely (approvalWithheld : Prop) (daysBetweenSendingAndCommissionReceipt : Nat) : Prop :=
  approvalWithheld ∧ daysBetweenSendingAndCommissionReceipt ≤ 45

/-- A-19.1, s. 79.19.8. Commission assessment within 60 days. -/
def commissionAssessmentTimely (daysAfterCopiesReceived : Nat) : Prop :=
  daysAfterCopiesReceived ≤ 60

/-- A-19.1, s. 79.19.9. 120-day replacement following adverse Commission assessment. -/
def constraintBylawConformityReplacementAvailable (commissionFoundNonconformity : Prop) (daysAfterNotification : Nat) : Prop :=
  commissionFoundNonconformity ∧ daysAfterNotification ≤ 120

/-- A-19.1, s. 79.19.9.1. Three conditions to skip §§79.19.6–79.19.9. -/
def postAdoptionMetropolitanReviewException (unchangedDraft positiveConformityOpinion resolutionRecitesBoth : Prop) : Prop :=
  unchangedDraft ∧ positiveConformityOpinion ∧ resolutionRecitesBoth

/-- A-19.1, s. 79.19.10. Adoption-date route when the necessary exceptions apply. -/
def constraintBylawImmediateCommencementRoute (policyException metropolitanReviewApplies metropolitanException : Prop) : Prop :=
  policyException ∧ (metropolitanReviewApplies → metropolitanException)

/-- A-19.1, s. 79.19.11. Conformity deemed on adoption. -/
def forestryConformityDeemed (forestryBylawAdopted : Prop) : Prop :=
  forestryBylawAdopted

/-- A-19.1, s. 79.19.16. Precedence for §79.1 or §79.2 bylaws. -/
def regionalBylawOverridesInconsistentLocalProvision (qualifyingRegionalBylaw localProvisionInconsistent : Prop) : Prop :=
  qualifyingRegionalBylaw ∧ localProvisionInconsistent

/-- A-19.1, s. 79.19.17. Cessation of an existing municipal zoning provision in the covered class. -/
def localForestryProvisionCeases (regionalForestryBylawInForce affectedTerritory coveredZoningProvision : Prop) : Prop :=
  regionalForestryBylawInForce ∧ affectedTerritory ∧ coveredZoningProvision

/-- A-19.1, s. 79.19.18. Affected municipalities’ voting, deliberation and cost participation class. -/
def forestryParticipationAndCostClass (municipalityTerritoryConcerned : Prop) : Prop :=
  municipalityTerritoryConcerned

/-- A-19.1, s. 79.19.19. Permit and certificate freeze trigger. -/
def motionPermitFreezeApplies (applicableMotionNotice interventionWouldBeProhibited freezeStillOperative : Prop) : Prop :=
  applicableMotionNotice ∧ interventionWouldBeProhibited ∧ freezeStillOperative

end QuebecLaw.LandUsePlanning.Provisions226To270
