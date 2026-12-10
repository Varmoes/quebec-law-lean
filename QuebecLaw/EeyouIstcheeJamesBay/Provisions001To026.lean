namespace QuebecLaw.EeyouIstcheeJamesBay.Provisions001To026

inductive EnclosedMunicipality where
  | chapais | chibougamau | lebelSurQuevillon | matagami
  deriving DecidableEq

/-- Sections 8 and 9. Each group has 22 total votes; approval requires votes from
representatives of at least three distinct communities in each group. -/
def groupApprovalMet (approvalVotes approvingCommunities : Nat) : Prop :=
  approvalVotes ≤ 22 ∧ 44 ≤ 3 * approvalVotes ∧ 3 ≤ approvingCommunities


/-- Section 1. Cree community classification and four enclosed municipalities. -/
def creeCommunityUnderAct
    (creeCollectivityWithCategoryITransfer creesOfOujeBougoumou : Prop) : Prop :=
  creeCollectivityWithCategoryITransfer ∨ creesOfOujeBougoumou

/-- Section 2. Default minister designation in the archived text. -/
def ministerResponsible
    (ministerOfMunicipalAffairsRegionsAndLandOccupancy : Prop) : Prop :=
  ministerOfMunicipalAffairsRegionsAndLandOccupancy

/-- Section 3. Regional Government established as public-interest legal person for section 5 territory. -/
def regionEstablished
    (publicInterestLegalPersonForSection5Territory : Prop) : Prop :=
  publicInterestLegalPersonForSection5Territory

/-- Section 4. Default municipal legislation, subject to special law and Québec inapplicability orders. -/
def citiesAndTownsActGoverns
    (applicableMunicipalProvision displacedBySpecialActOrQuebecOrder : Prop) : Prop :=
  applicableMunicipalProvision ∧ ¬ displacedBySpecialActOrQuebecOrder

/-- Section 5. Regional territory inherited from the archived municipality with Category II excluded. -/
def regionalTerritoryContains
    (partOfBaieJamesOn31December2013 categoryIILand : Prop) : Prop :=
  partOfBaieJamesOn31December2013 ∧ ¬ categoryIILand

/-- Section 6. Council structure and designation counts. -/
def councilCompositionCompliant
    (creeNationChair creeDesignatedFromCouncil ministerDesignatedFromEligibleGroup : Prop) (creeDesignates ministerDesignates : Nat) : Prop :=
  creeNationChair ∧ creeDesignatedFromCouncil ∧ ministerDesignatedFromEligibleGroup ∧ creeDesignates = 10 ∧ ministerDesignates = 11

/-- Section 7. Chair and vice-chair rotate for two-year terms with secret-ballot designation and one vote each for that ballot. -/
def rotatingLeadershipCompliant
    (alternatesCreeChairAndMinisterGroupDesignate designatedByOtherGroupMembers secretBallotAtCouncilMeeting singleVotePerMember : Prop) (termYears : Nat) : Prop :=
  alternatesCreeChairAndMinisterGroupDesignate ∧ designatedByOtherGroupMembers ∧ secretBallotAtCouncilMeeting ∧ singleVotePerMember ∧ termYears = 2

/-- Section 8. Two votes each for Cree group, 22 total in Minister-designated group with demographic consideration. -/
def ordinaryCouncilWeightsCompliant
    (twoVotesForEachCreeGroupMember ministerAssignedOtherWeights consideredRelativeDemographicWeight : Prop) (otherGroupTotal : Nat) : Prop :=
  twoVotesForEachCreeGroupMember ∧ ministerAssignedOtherWeights ∧ consideredRelativeDemographicWeight ∧ otherGroupTotal = 22

/-- Section 9. Both groups require two thirds of all votes and supporting votes from representatives of at least three communities per group. -/
def doubleMajorityMet
    (creeApprovalVotes otherApprovalVotes creeApprovingCommunities otherApprovingCommunities : Nat) : Prop :=
  groupApprovalMet creeApprovalVotes creeApprovingCommunities ∧ groupApprovalMet otherApprovalVotes otherApprovingCommunities

/-- Section 10. Additional double majority topics and the resolution to request an amendment to those topics. -/
def extraDoubleMajorityRequired
    (coveredDecisionUnderCurrentSection10 requestToAmendCoveredDecisions : Prop) : Prop :=
  coveredDecisionUnderCurrentSection10 ∨ requestToAmendCoveredDecisions

/-- Section 11. Monthly regular meeting default and schedule exception. -/
def regularMeetingScheduleCompliant
    (meetsAtLeastMonthly scheduleProvidesOtherwise : Prop) : Prop :=
  meetsAtLeastMonthly ∨ scheduleProvidesOtherwise

/-- Section 12. Location and real-time communication, designated in-person meetings, statutory remote exceptions and meeting record duties. -/
def remoteParticipationAllowed
    (mutualRealTimeSightAndHearing inQuebecOrBorderingProvince designatedInPersonMeeting exceptionApplies : Prop) : Prop :=
  mutualRealTimeSightAndHearing ∧ inQuebecOrBorderingProvince ∧ (designatedInPersonMeeting → exceptionApplies)

/-- Section 13. Public off-site attendance from a public location used by a participating councillor. -/
def remotePublicAttendanceAccess
    (publicLocationWhereMemberAttends communicationSupportsAttendance : Prop) : Prop :=
  publicLocationWhereMemberAttends ∧ communicationSupportsAttendance

/-- Section 14. At least six members from each group, totaling at least twelve. -/
def councilQuorum
    (creeGroupPresent otherGroupPresent : Nat) : Prop :=
  6 ≤ creeGroupPresent ∧ 6 ≤ otherGroupPresent

/-- Section 15. Deemed territory for meeting location and ministerial default. -/
def meetingLocationRuleCompliant
    (councilDeterminedLocation locationWithinDeemedTerritory usesMinisterFirstMeetingLocation : Prop) : Prop :=
  (councilDeterminedLocation ∧ locationWithinDeemedTerritory) ∨ (¬ councilDeterminedLocation ∧ usesMinisterFirstMeetingLocation)

/-- Section 16. Notice to every councillor at least 48 hours before the special meeting. -/
def specialMeetingNoticeCompliant
    (everyCouncillorNotified : Prop) (hoursBeforeMeeting : Nat) : Prop :=
  everyCouncillorNotified ∧ 48 ≤ hoursBeforeMeeting

/-- Section 17. At least five from each group for special meeting call. -/
def specialMeetingCallThreshold
    (creeGroupCalling otherGroupCalling : Nat) : Prop :=
  5 ≤ creeGroupCalling ∧ 5 ≤ otherGroupCalling

/-- Section 18. Executive committee member appointment term. -/
def executiveCommitteeTermCompliant
    (termYears : Nat) : Prop :=
  termYears = 2

/-- Section 19. Both appointments required with representation balance where possible. -/
def directorAppointmentsCompliant
    (directorGeneralAppointed assistantAppointed balancePossible balancedCreeAndNonCreeRepresentation : Prop) : Prop :=
  directorGeneralAppointed ∧ assistantAppointed ∧ (balancePossible → balancedCreeAndNonCreeRepresentation)

/-- Section 20. Affirmation in all or part of territory for statutory regional county municipal fields. -/
def regionalJurisdictionAffirmationAllowed
    (withinRegionalTerritory statutoryRcmField : Prop) : Prop :=
  withinRegionalTerritory ∧ statutoryRcmField

/-- Section 21. Field, description of affected part if partial, and authenticated service to ministers. -/
def regionalAffirmationResolutionCompliant
    (identifiesField affectsOnlyPart describesAffectedPart authenticatedCopySentToResponsibleMinisters : Prop) : Prop :=
  identifiesField ∧ (affectsOnlyPart → describesAffectedPart) ∧ authenticatedCopySentToResponsibleMinisters

/-- Section 22. Effective on Gazette publication or on the stated later day. -/
def affirmationEffectiveDateCompliant
    (publicationDay effectiveDay : Nat) (laterDateInNotice : Option Nat) : Prop :=
  match laterDateInNotice with
  | none => effectiveDay = publicationDay
  | some day => publicationDay < day ∧ effectiveDay = day

/-- Section 23. Adapting agreement with date and publication requirement. -/
def adaptationAgreementCompliant
    (agreementWithQuebec aboutSection20Jurisdiction specifiesEffectiveDate ministerPublishesAgreementAndDateNotice : Prop) : Prop :=
  agreementWithQuebec ∧ aboutSection20Jurisdiction ∧ specifiesEffectiveDate ∧ ministerPublishesAgreementAndDateNotice

/-- Section 24. Request by affected community or enclave, through unanimity of all its councillors, and covered field. -/
def categoryIOrEnclaveAffirmationAllowed
    (categoryIOrEnclosedMunicipalTerritory qualifyingMunicipalField concernedEntityRequests allCouncilMembersUnanimouslyResolve : Prop) : Prop :=
  categoryIOrEnclosedMunicipalTerritory ∧ qualifyingMunicipalField ∧ concernedEntityRequests ∧ allCouncilMembersUnanimouslyResolve

/-- Section 25. Affected locations, partial area identification and ministerial transmission. -/
def externalAffirmationResolutionCompliant
    (identifiesCommunitiesOrEnclaves partialTerritorialApplication statesPartialApplicationAndDescribesArea authenticatedCopyToRelevantMinisters : Prop) : Prop :=
  identifiesCommunitiesOrEnclaves ∧ (partialTerritorialApplication → statesPartialApplicationAndDescribesArea) ∧ authenticatedCopyToRelevantMinisters

/-- Section 26. Locality must be within regional territory with a name determined by Regional Government. -/
def localityCreationAllowed
    (withinRegionalTerritory localityNameDetermined : Prop) : Prop :=
  withinRegionalTerritory ∧ localityNameDetermined

/-- Section 12. Remote participation at a designated in-person meeting may qualify for
the statutory safety, health, disability or family-related exceptions. -/
def inPersonMeetingRemoteException (safetyOfMemberOrCloseRelation
    healthOfMemberOrCloseRelation certifiedRemoteParticipationNecessary
    significantPersistentDisabilityBlocksAttendance pregnancyBirthOrAdoption : Prop) : Prop :=
  safetyOfMemberOrCloseRelation ∨
    (healthOfMemberOrCloseRelation ∧ certifiedRemoteParticipationNecessary) ∨
    significantPersistentDisabilityBlocksAttendance ∨ pregnancyBirthOrAdoption

/-- Section 12. The names of remote participants go in the minutes, with a public video
from the next working day if a majority of the council participated remotely. -/
def remoteMeetingRecordCompliant (allRemoteMembersNamed majorityOfCouncilRemote
    videoRecorded publicFromNextWorkingDay : Prop) : Prop :=
  allRemoteMembersNamed ∧
    (majorityOfCouncilRemote → videoRecorded ∧ publicFromNextWorkingDay)

/-- Section 12. Two distinct in-person meetings each year cover the specified places. -/
def annualInPersonMeetingsCompliant (twoDistinctInPersonMeetings
    oneInCreeCommunity oneInEnclaveOrLocality : Prop) : Prop :=
  twoDistinctInPersonMeetings ∧ oneInCreeCommunity ∧ oneInEnclaveOrLocality

end QuebecLaw.EeyouIstcheeJamesBay.Provisions001To026
