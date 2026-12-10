namespace QuebecLaw.JamesBayHarvestRights.Provisions098To127

/-- D-13.1, s. 54. Statutory English name of established committee. -/
def coordinatingCommitteeOfficialEnglishName : String :=
  "Hunting, Fishing and Trapping Coordinating Committee"

/-- D-13.1, s. 55. Management mandate where the Act provides for it. -/
def committeeManagementAuthority (managementProvidedByAct : Prop) : Prop :=
  managementProvidedByAct

/-- D-13.1, s. 56. Default split across Cree, Makivik, Naskapi, Québec and Canada appointing authorities. -/
def defaultCommitteeAppointmentCounts : Nat × Nat × Nat × Nat × Nat :=
  (3, 3, 2, 4, 4)

/-- D-13.1, s. 57. Observer votes only as qualifying proxy. -/
def observerVotingAvailable (substitutingByValidProxy : Prop) : Prop :=
  substitutingByValidProxy

/-- D-13.1, s. 58. Québec and Canada per-member votes in exclusive Québec jurisdiction. -/
def quebecExclusiveGovernmentDelegateVotes : Nat × Nat :=
  (2, 0)

/-- D-13.1, s. 59. One vote per member of the three appointing groups for a qualifying all-three common-interest matter. -/
def allThreeGroupsCommonInterestVotesPerMember : Nat :=
  1

/-- D-13.1, s. 60. Chair appointment source across the four-year rotation. -/
def chairAppointmentAuthorityForCycleYear (yearIndex : Fin 4) : String :=
  match yearIndex.val with | 0 => "Cree Nation Government" | 1 => "Gouvernement du Québec" | 2 => "Makivik Corporation" | _ => "Government of Canada"

/-- D-13.1, s. 61. First vice-chair presides when chair cannot vote and vice-chair can. -/
def firstViceChairPresides (chairNotEntitledToVote viceChairEntitledToVote : Prop) : Prop :=
  chairNotEntitledToVote ∧ viceChairEntitledToVote

/-- D-13.1, s. 62. One-year chair and vice-chair terms. -/
def committeeLeadershipTermYears : Nat :=
  1

/-- D-13.1, s. 63. Ordinary quorum of five with all authorities represented. -/
def ordinaryCommitteeQuorum (allAppointingAuthoritiesRepresented : Prop) (membersPresent : Nat) : Prop :=
  allAppointingAuthoritiesRepresented ∧ 5 ≤ membersPresent

/-- D-13.1, s. 64. Special proxy precedence over general proxy. -/
def specialMeetingProxyPrevails (validSpecialProxyForMeeting : Prop) : Prop :=
  validSpecialProxyForMeeting

/-- D-13.1, s. 65. Majority and chair casting-vote branches. -/
def committeeDecisionCarries (votesFor votesAgainst : Nat) (chairCastsAffirmativeTieVote : Prop) : Prop :=
  votesAgainst < votesFor ∨ (votesFor = votesAgainst ∧ chairCastsAffirmativeTieVote)

/-- D-13.1, s. 66. Principal office designation by valid bylaw in Québec. -/
def committeePrincipalOfficeBylawGate (officeLocatedInQuebec designatedByBylaw bylawInForce : Prop) : Prop :=
  officeLocatedInQuebec ∧ designatedByBylaw ∧ bylawInForce

/-- D-13.1, s. 67. Authority over internal operations. -/
def committeeInternalBylawPower (concernsInternalOperations : Prop) : Prop :=
  concernsInternalOperations

/-- D-13.1, s. 68. Written request by five members and 20-day convocation deadline. -/
def requestedMeetingConvocationTimely (writtenRequestStatesPurpose : Prop) (requestingMembers daysAfterReceipt : Nat) : Prop :=
  writtenRequestStatesPurpose ∧ 5 ≤ requestingMembers ∧ daysAfterReceipt ≤ 20

/-- D-13.1, s. 69. At least four meetings annually. -/
def annualMeetingMinimumMet (meetings : Nat) : Prop :=
  4 ≤ meetings

/-- D-13.1, s. 70. Ordinary three-employee ceiling and unanimous change after the first year. -/
def secretariatStaffingComplies (pastFirstYear unanimouslyChangedSize : Prop) (fullTimeEmployees : Nat) : Prop :=
  fullTimeEmployees ≤ 3 ∨ (pastFirstYear ∧ unanimouslyChangedSize)

/-- D-13.1, s. 71. Selected agenda and recording duties. -/
def secretariatMeetingSupportComplies (agendaDistributedInAdvance proceedingsRecorded : Prop) : Prop :=
  agendaDistributedInAdvance ∧ proceedingsRecorded

/-- D-13.1, s. 72. Committee or member may seek expert assistance. -/
def expertAssistanceMayBeRequested (requestByCommitteeOrMember : Prop) : Prop :=
  requestByCommitteeOrMember

/-- D-13.1, s. 73. Relevant information supply duty for specified parties. -/
def relevantInformationSupplyRequired (signatoryOrNaskapiLandholdingCorporation relevantToCommitteeFunctions : Prop) : Prop :=
  signatoryOrNaskapiLandholdingCorporation ∧ relevantToCommitteeFunctions

/-- D-13.1, s. 74. Committee proposal authority over regime measures. -/
def regimeMeasureMayBeProposed (regimeMeasure addressedToCompetentAuthority : Prop) : Prop :=
  regimeMeasure ∧ addressedToCompetentAuthority

/-- D-13.1, s. 75. Mandatory referral of government regime regulation drafts. -/
def draftRegulationMustBeReferred (governmentDraftRegulation concerningHarvestRegime : Prop) : Prop :=
  governmentDraftRegulation ∧ concerningHarvestRegime

/-- D-13.1, s. 76. Committee recommendation authority for classified subjects. -/
def recommendationWithinCommitteeMandate (listedRecommendationSubject addressedToInterestedMinister : Prop) : Prop :=
  listedRecommendationSubject ∧ addressedToInterestedMinister

/-- D-13.1, s. 77. Required review under §31. -/
def commercialFisheryLicenceReviewRequired (newCommercialFisheryLicenceApplication : Prop) : Prop :=
  newCommercialFisheryLicenceApplication

/-- D-13.1, s. 78. Committee information authority for management. -/
def regimeInformationPower (informationNecessaryForRegimeManagement : Prop) : Prop :=
  informationNecessaryForRegimeManagement

/-- D-13.1, s. 79. Unanimous recommendation and in-person voting prerequisite. -/
def speciesListChangePermitted (unanimousCommitteeRecommendation allSpecifiedAppointeesVotedInPerson : Prop) : Prop :=
  unanimousCommitteeRecommendation ∧ allSpecifiedAppointeesVotedInPerson

/-- D-13.1, s. 80. Decision transmission duty. -/
def committeeDecisionCommunicated (decisionSentToResponsibleBody : Prop) : Prop :=
  decisionSentToResponsibleBody

/-- D-13.1, s. 81. Default consent or authorization gate. -/
def defaultBindingConsentGate (applicableAuthorityConsentsOrAuthorizes : Prop) : Prop :=
  applicableAuthorityConsentsOrAuthorizes

/-- D-13.1, s. 82. Three prior consultation triggers. -/
def ministerMustConsultBeforeRegimeDecision (newRegulationProposal ownNewMeasure departingFromRecommendation : Prop) : Prop :=
  newRegulationProposal ∨ ownNewMeasure ∨ departingFromRecommendation

/-- D-13.1, s. 83. Repeat consultation exception for classified minor measures after initial consultation. -/
def furtherConsultationMayBeDispensedWith (firstConsultation minorMeasure appliesExclusivelyToStatutoryNonNativePersons doesNotAffectIndigenousInterests : Prop) : Prop :=
  firstConsultation ∧ minorMeasure ∧ appliesExclusivelyToStatutoryNonNativePersons ∧ doesNotAffectIndigenousInterests

end QuebecLaw.JamesBayHarvestRights.Provisions098To127
