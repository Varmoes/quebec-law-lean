namespace QuebecLaw.LandUsePlanning.Provisions541To585

/-- A-19.1, s. 148.0.19. Application window subject to local bylaw. -/
def demolitionReviewApplicationAvailable (bylawAllows : Prop) (daysAfterDecision : Nat) : Prop :=
  bylawAllows ∧ daysAfterDecision ≤ 30

/-- A-19.1, s. 148.0.20. Confirmation or substitution with the decision the committee should have made. -/
def demolitionReviewDispositionAuthorized (confirmed substitutedCorrectDecision : Prop) : Prop :=
  confirmed ∨ substitutedCorrectDecision

/-- A-19.1, s. 148.0.20.1. Regional disallowance within 90 days of receipt. -/
def heritageDisallowanceTimely (coveredNoticeReceived : Prop) (daysAfterReceipt : Nat) : Prop :=
  coveredNoticeReceived ∧ daysAfterReceipt ≤ 90

/-- A-19.1, s. 148.0.20.2. Nine cities excluded from §148.0.20.1. -/
def heritageDisallowanceExcludedCities : List String :=
  ["Gatineau", "Laval", "Lévis", "Mirabel", "Rouyn-Noranda", "Saguenay", "Shawinigan", "Sherbrooke", "Trois-Rivières"]

/-- A-19.1, s. 148.0.21. Ordinary review and additional heritage waiting gates. -/
def demolitionCertificateWaitingPeriodsMet (underReview thirtyDaysExpired approvedOnReview heritageRuleApplies disallowanceNotIntendedNotice ninetyDaysExpired : Prop) : Prop :=
  (underReview → approvedOnReview) ∧ (¬ underReview → thirtyDaysExpired) ∧ (heritageRuleApplies → disallowanceNotIntendedNotice ∨ ninetyDaysExpired)

/-- A-19.1, s. 148.0.22. Ordinary dollar fine band for unauthorized or noncompliant demolition. -/
def ordinaryDemolitionFineBounds : Nat × Nat :=
  (10000, 250000)

/-- A-19.1, s. 148.0.23. Certificate available in possession of a person in authority throughout work. -/
def onsiteDemolitionCertificateDuty (demolitionInProgress copyHeldByResponsiblePerson : Prop) : Prop :=
  demolitionInProgress → copyHeldByResponsiblePerson

/-- A-19.1, s. 148.0.24. Replacement events. -/
def demolitionCommitteeReplacementTrigger (ceasedMembership unableToAct conflicted : Prop) : Prop :=
  ceasedMembership ∨ unableToAct ∨ conflicted

/-- A-19.1, s. 148.0.25. Municipal subsidy power with territorial and bylaw conditions. -/
def demolitionSubsidyAuthority (subsidyBylaw coveredTerritoryAndConditions : Prop) : Prop :=
  subsidyBylaw ∧ coveredTerritoryAndConditions

/-- A-19.1, s. 148.0.26. Separate or combined classes for subsidy conditions. -/
def demolitionSubsidyClassConditionAvailable (immovableClass workClass : Prop) : Prop :=
  immovableClass ∨ workClass

/-- A-19.1, s. 148.1. Committee obligation for a responsible body with an agricultural zone. -/
def agriculturalCommitteeRequired (statutoryAgriculturalZoneWithinTerritory : Prop) : Prop :=
  statutoryAgriculturalZoneWithinTerritory

/-- A-19.1, s. 148.2. Committee size to be set by bylaw. -/
def agriculturalCommitteeSizeGovernedByBylaw (committeeEstablished sizeSetByBylaw : Prop) : Prop :=
  committeeEstablished → sizeSetByBylaw

/-- A-19.1, s. 148.3. At least one council-category member and half qualified producer members. -/
def minimumAgriculturalCommitteeComposition (councilMembers eligibleProducers totalMembers : Nat) : Prop :=
  1 ≤ councilMembers ∧ totalMembers ≤ 2 * eligibleProducers

/-- A-19.1, s. 148.4. Membership end events. -/
def agriculturalMemberOfficeEnded (termExpired replaced effectiveResignation lostApplicableEligibility : Prop) : Prop :=
  termExpired ∨ replaced ∨ effectiveResignation ∨ lostApplicableEligibility

/-- A-19.1, s. 148.5. Designation of chair from committee members. -/
def agriculturalChairSelectionComplies (designatedByResponsibleBody committeeMember : Prop) : Prop :=
  designatedByResponsibleBody ∧ committeeMember

/-- A-19.1, s. 148.6. Review scope and referral routes. -/
def agriculturalReviewWithinMandate (qualifyingAgriculturalMatter requestedByCouncil committeeInitiative : Prop) : Prop :=
  qualifyingAgriculturalMatter ∧ (requestedByCouncil ∨ committeeInitiative)

/-- A-19.1, s. 148.7. Internal meeting rules subject to §§148.8–148.11. -/
def agriculturalMeetingFollowsInternalRules (consistentWithSpecialMeetingSections internalRulesFollowed : Prop) : Prop :=
  consistentWithSpecialMeetingSections ∧ internalRulesFollowed

/-- A-19.1, s. 148.8. Substitute chair among present members when required. -/
def agriculturalSubstituteChairAvailable (chairAbsentOrUnable designatedFromMembersPresent : Prop) : Prop :=
  chairAbsentOrUnable ∧ designatedFromMembersPresent

/-- A-19.1, s. 148.9. Majority quorum. -/
def agriculturalCommitteeHasQuorum (present total : Nat) : Prop :=
  total < 2 * present

/-- A-19.1, s. 148.10. One vote per member. -/
def votesPerAgriculturalCommitteeMember : Nat :=
  1

/-- A-19.1, s. 148.11. Majority of votes cast for rules and recommendations. -/
def agriculturalCommitteeMajorityMet (votesFor votesCast : Nat) : Prop :=
  votesCast < 2 * votesFor

/-- A-19.1, s. 148.12. Allocation of funding or personnel for committee functions. -/
def agriculturalCommitteeSupportAvailable (assistsCommitteeFunctions : Prop) : Prop :=
  assistsCommitteeFunctions

/-- A-19.1, s. 148.13. Deeming rule for expense reimbursement. -/
def agriculturalCommitteeExpenseOfficeQualifies (chairOrMember : Prop) : Prop :=
  chairOrMember

/-- A-19.1, s. 149. Covered State actor and intervention. -/
def stateInterventionWithinChapter (stateActor coveredIntervention : Prop) : Prop :=
  stateActor ∧ coveredIntervention

/-- A-19.1, s. 150. Deemed conformity gate for a covered intervention. -/
def coveredStateInterventionPermitted (coveredTerritory deemedConforming : Prop) : Prop :=
  coveredTerritory → deemedConforming

/-- A-19.1, s. 151. New notice after expired initial period while still a project. -/
def newStateInterventionOpinionRequired (initialThreeYearPeriodExpired interventionStillOnlyPlanned : Prop) : Prop :=
  initialThreeYearPeriodExpired ∧ interventionStillOnlyPlanned

/-- A-19.1, s. 152. 120-day council opinion and certified notice. -/
def responsibleBodyOpinionTimely (opinionAndCertifiedNotification : Prop) (daysAfterNotification : Nat) : Prop :=
  opinionAndCertifiedNotification ∧ daysAfterNotification ≤ 120

/-- A-19.1, s. 153. 120-day request for assessment or amendment following adverse opinion. -/
def ministerStateNonconformityResponseAvailable (adverseCouncilOpinion : Prop) (daysAfterReceipt : Nat) : Prop :=
  adverseCouncilOpinion ∧ daysAfterReceipt ≤ 120

/-- A-19.1, s. 154. 60-day Commission assessment. -/
def stateInterventionCommissionReviewTimely (daysAfterRequestReceipt : Nat) : Prop :=
  daysAfterRequestReceipt ≤ 60

/-- A-19.1, s. 155. Adoption within 90 days of notified request. -/
def stateConformityAmendmentTimely (amendingBylawAdopted : Prop) (daysAfterRequestNotification : Nat) : Prop :=
  amendingBylawAdopted ∧ daysAfterRequestNotification ≤ 90

/-- A-19.1, s. 156. Substitution following council default with procedure classified. -/
def governmentMaySubstituteForCouncil (councilFailedToAdopt requiredSubstitutionProcedureFollowed : Prop) : Prop :=
  councilFailedToAdopt ∧ requiredSubstitutionProcedureFollowed

/-- A-19.1, s. 157. Three deeming events. -/
def stateInterventionDeemedConforming (affirmativeOpinionOrAssessment councilOpinionWindowExpiredWithoutOpinion qualifyingAmendmentInForce : Prop) : Prop :=
  affirmativeOpinionOrAssessment ∨ councilOpinionWindowExpiredWithoutOpinion ∨ qualifyingAmendmentInForce

/-- A-19.1, s. 158. Government order power over Quebec territory. -/
def specialPlanningZoneOrderAvailable (quebecTerritory : Prop) : Prop :=
  quebecTerritory

/-- A-19.1, s. 159. Purpose and government urgency or seriousness determination. -/
def specialPlanningZonePurposeMet (developmentOrEnvironmentalProblem governmentFindsInterventionWarranted : Prop) : Prop :=
  developmentOrEnvironmentalProblem ∧ governmentFindsInterventionWarranted

/-- A-19.1, s. 160. Five mandatory contents. -/
def specialPlanningOrderContentsComply (perimeter objectives applicableControls administeringAuthority amendmentReviewOrRepealTerms : Prop) : Prop :=
  perimeter ∧ objectives ∧ applicableControls ∧ administeringAuthority ∧ amendmentReviewOrRepealTerms

/-- A-19.1, s. 161. Prior Gazette publication and notification to all affected entities. -/
def specialPlanningOrderPriorNoticeComplies (draftPreviouslyGazetted allConcernedNotified : Prop) : Prop :=
  draftPreviouslyGazetted ∧ allConcernedNotified

/-- A-19.1, s. 162. Interim geographic, timing and activity gates with published exemption. -/
def interimSpecialPlanningProhibitionApplies (inDraftPerimeter betweenPublicationAndCommencement coveredPractice exemptionNoticeOperative : Prop) : Prop :=
  inDraftPerimeter ∧ betweenPublicationAndCommencement ∧ coveredPractice ∧ ¬ exemptionNoticeOperative

/-- A-19.1, s. 163. Pre-adoption consultation. -/
def specialPlanningConsultationComplies (consultationHeldBeforeAdoption : Prop) : Prop :=
  consultationHeldBeforeAdoption

/-- A-19.1, s. 164. Gazette publication or later fixed date. -/
def specialPlanningOrderCommencementDay (publicationDay : Nat) (laterFixedDay : Option Nat) : Nat :=
  max publicationDay (laterFixedDay.getD publicationDay)

/-- A-19.1, s. 165. Controls apply within order perimeter after commencement. -/
def specialPlanningControlsApply (orderInForce insideOrderPerimeter : Prop) : Prop :=
  orderInForce ∧ insideOrderPerimeter

/-- A-19.1, s. 165.2. Ministerial request gate for inadequate wetland or water protection. -/
def wetlandsBylawAmendmentRequestAvailable (ministerFindsProtectionInadequate ministerConsidersRequestExpedient : Prop) : Prop :=
  ministerFindsProtectionInadequate ∧ ministerConsidersRequestExpedient

/-- A-19.1, s. 165.3. Sections displaced for a qualifying amendment. -/
def excludedWetlandsAmendingBylawSections : List String :=
  ["137.3", "137.4", "137.5", "137.15"]

end QuebecLaw.LandUsePlanning.Provisions541To585
