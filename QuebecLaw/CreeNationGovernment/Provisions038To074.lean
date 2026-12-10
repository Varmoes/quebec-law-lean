namespace QuebecLaw.CreeNationGovernment.Provisions038To074

def incorporatedSections67 : List Nat := [35, 36, 37, 38, 39, 41, 42, 44, 45]

inductive HistoricalInvestmentWindow
  | ordinaryMinimum | additionalMinimum
  deriving DecidableEq

def minimumInvested (window : HistoricalInvestmentWindow) (compensation invested : Nat) : Prop :=
  match window with
  | .ordinaryMinimum => compensation ≤ 2 * invested
  | .additionalMinimum => 3 * compensation ≤ 4 * invested

def committeeReport33
    (reportsActivities signedByChair : Prop) (signatories members : Nat) : Prop :=
  reportsActivities ∧ (signedByChair ∨ (signatories ≤ members ∧ members < 2 * signatories))

def personnelAction34
    (councilAppointee removingFromOffice returningOfficer : Prop) (votesFor councilMembers : Nat) : Prop :=
  councilAppointee ∧ ¬ (removingFromOffice ∧ returningOfficer) ∧ votesFor ≤ councilMembers ∧ councilMembers < 2 * votesFor

def regularMeetings35
    (detailsInQuebecFixedByResolution : Prop) (monthsBetweenMeetings : Nat) : Prop :=
  detailsInQuebecFixedByResolution ∧ monthsBetweenMeetings ≤ 3

def meetingNotice36
    (writtenToEachMember includesSecretaryAgendaAndDetails : Prop) (noticeDays : Nat) : Prop :=
  writtenToEachMember ∧ includesSecretaryAgendaAndDetails ∧ 7 ≤ noticeDays

def castingVote37
    (presidingChair votesEqual : Prop) : Prop :=
  presidingChair ∧ votesEqual

def resignationEffective38
    (signedWrittenNotice receivedBySecretary : Prop) : Prop :=
  signedWrittenNotice ∧ receivedBySecretary

def substitutePresider39
    (chairUnavailable viceChairUnavailable memberChosenByCouncil : Prop) : Prop :=
  chairUnavailable ∧ viceChairUnavailable ∧ memberChosenByCouncil

def publicMeeting40
    (meetingOfCouncil publicAttendanceAllowed : Prop) : Prop :=
  meetingOfCouncil → publicAttendanceAllowed

def councilQuorum41
    (membersInOfficeKnown : Prop) (present inOffice : Nat) : Prop :=
  membersInOfficeKnown ∧ present ≤ inOffice ∧ inOffice < 2 * present

def ordinaryDecision42
    (noStatutoryOrBylawException : Prop) (votesFor votesAgainst : Nat) : Prop :=
  noStatutoryOrBylawException ∧ votesAgainst < votesFor

def councilVoteCompliance43
    (present personalInterest disclosed deliberated voted : Prop) : Prop :=
  present → ((personalInterest → disclosed ∧ ¬ deliberated ∧ ¬ voted) ∧ (¬ personalInterest → voted))

def expenseAuthorization44
    (councilMember justifiableExpense fromAttendance : Prop) : Prop :=
  councilMember ∧ justifiableExpense ∧ fromAttendance

def remunerationBylawEffective45
    (councilBylaw specialGeneralMeetingApproved : Prop) : Prop :=
  councilBylaw ∧ specialGeneralMeetingApproved

def executivePower46
    (entrustedByCouncilBylaw conformsConditions boardCompensationPower expresslyDelegatedByBoard : Prop) : Prop :=
  entrustedByCouncilBylaw ∧ conformsConditions ∧ (boardCompensationPower → expresslyDelegatedByBoard)

def executiveComposition47
    (allFiveCouncilMembers chairAndViceChairExOfficio threeCouncilAppointees nonVotingAttachments : Prop) (representedCommunities : Nat) : Prop :=
  allFiveCouncilMembers ∧ chairAndViceChairExOfficio ∧ threeCouncilAppointees ∧ nonVotingAttachments ∧ 3 ≤ representedCommunities

def executiveBylaw48
    (appointmentsReplacementsCovered meetingNoticeVotingProcedureCovered : Prop) : Prop :=
  appointmentsReplacementsCovered ∧ meetingNoticeVotingProcedureCovered

def executivePersonnelAuthority49
    (councilBylawProvidesOtherwise compliesSections29And64 statutoryFormalities : Prop) : Prop :=
  ¬ councilBylawProvidesOtherwise ∧ compliesSections29And64 ∧ statutoryFormalities

def returningOfficerAppointment50
    (appointedByCouncil remunerationSet ratifiedAtFirstFollowingMeeting noOtherOffice : Prop) : Prop :=
  appointedByCouncil ∧ remunerationSet ∧ ratifiedAtFirstFollowingMeeting ∧ noOtherOffice

def returningOfficerRemoval51
    (councilResolution purposeSpecificSpecialGeneralMeeting : Prop) (votesFor votesCast : Nat) : Prop :=
  councilResolution ∧ purposeSpecificSpecialGeneralMeeting ∧ 0 < votesCast ∧ votesFor ≤ votesCast ∧ 2 * votesCast ≤ 3 * votesFor

def electionSupervision52
    (coveredElection supervisedByReturningOfficer : Prop) : Prop :=
  coveredElection → supervisedByReturningOfficer

def electionRulesEffective53
    (returningOfficerSetRulesUnderAct firstElection approvedAtPurposeSpecificSpecialMeeting : Prop) : Prop :=
  returningOfficerSetRulesUnderAct ∧ (firstElection ∨ approvedAtPurposeSpecificSpecialMeeting)

def electionContinuity54
    (coveredElectionMissedOrDelayed successorElected : Prop) : Prop :=
  coveredElectionMissedOrDelayed ∧ ¬ successorElected

def compensationBoardStatus55
    (departmentOfCreeNationGovernment : Prop) : Prop :=
  departmentOfCreeNationGovernment

def boardCompensationAuthority56
    (withinAgreementCompensation actsUnderAct : Prop) : Prop :=
  withinAgreementCompensation ∧ actsUnderAct

def boardComposition57
    (equalElectedRepresentationFromEachCommunity : Prop) (total elected councilAppointees : Nat) : Prop :=
  equalElectedRepresentationFromEachCommunity ∧ 11 ≤ total ∧ total ≤ 28 ∧ 3 ≤ councilAppointees ∧ elected + councilAppointees = total ∧ total < 2 * elected

def historicalExternalAppointees58
    (historicalWindowVerified remainUntilReplacement : Prop) (quebecAppointees federalAppointees termYears : Nat) : Prop :=
  historicalWindowVerified ∧ remainUntilReplacement ∧ quebecAppointees = 2 ∧ federalAppointees = 1 ∧ termYears = 2

def defaultTransitionalBoard59
    (noSection57Bylaw verifiedSection58Applicability electedSixteenTwoPerCommunity councilAppointsThree : Prop) (total : Nat) : Prop :=
  noSection57Bylaw ∧ verifiedSection58Applicability ∧ electedSixteenTwoPerCommunity ∧ councilAppointsThree ∧ total = 22

def communityBoardVote60
    (adultCommunityCandidates adultCommunityElectors returningOfficerSupervises : Prop) (noticeDays : Nat) : Prop :=
  adultCommunityCandidates ∧ adultCommunityElectors ∧ returningOfficerSupervises ∧ 30 ≤ noticeDays

def nonelectedMemberEligible61
    (adult cree memberOfCreeNationGovernment : Prop) : Prop :=
  adult ∧ (cree → memberOfCreeNationGovernment)

def incompatibleOffices62
    (boardMember councilMember : Prop) : Prop :=
  boardMember ∧ councilMember

def vacancyFilling63
    (sameAppointmentOrElectionMethod : Prop) (replacementTerm remainingTerm : Nat) : Prop :=
  sameAppointmentOrElectionMethod ∧ replacementTerm = remainingTerm

def boardBylawAuthority64
    (boardBylaw consistentWithAct relatesToEnumeratedBoardAffairs : Prop) : Prop :=
  boardBylaw ∧ consistentWithAct ∧ relatesToEnumeratedBoardAffairs

def boardOfficerElection65
    (membersElectChairAndViceChairFromAmongThemselves : Prop) (termYears : Nat) : Prop :=
  membersElectChairAndViceChairFromAmongThemselves ∧ termYears = 2

def boardVoteCompliance66
    (present cree personalInterest disclosed deliberated voted : Prop) : Prop :=
  present → ((personalInterest → disclosed ∧ ¬ deliberated ∧ ¬ voted) ∧ (cree ∧ ¬ personalInterest → voted))

def boardProceduralReference67
    (coveredRule : Prop) (sectionNumber : Nat) : Prop :=
  coveredRule ∧ sectionNumber ∈ incorporatedSections67

def historicalInvestmentMinimum68
    (verifiedApplicableWindow eligibleInvestmentVehicle permittedScheduleInvestments : Prop) (window : HistoricalInvestmentWindow) (compensation invested : Nat) : Prop :=
  verifiedApplicableWindow ∧ eligibleInvestmentVehicle ∧ permittedScheduleInvestments ∧ minimumInvested window compensation invested

def compensationTransfers69
    (eligibleEconomicRecipient eligibleCharitableRecipient qualifyingPurposes : Prop) (economicAmount charitableAmount compensation : Nat) : Prop :=
  eligibleEconomicRecipient ∧ eligibleCharitableRecipient ∧ qualifyingPurposes ∧ 4 * (economicAmount + charitableAmount) ≤ compensation


def chairPresides39 (chairAvailable : Prop) : Prop := chairAvailable

def viceChairPresides39 (chairUnavailable viceChairAvailable : Prop) : Prop :=
  chairUnavailable ∧ viceChairAvailable

def boardCompositionBylawEffective57 (approvedAtPurposeSpecificSpecialGeneralMeeting : Prop) :
    Prop := approvedAtPurposeSpecificSpecialGeneralMeeting

def boardBylawContinuesAfterAnnualMeeting64 (ratifiedAtEarlierSpecialMeeting
    ratifiedAtAnnualMeeting : Prop) : Prop :=
  ratifiedAtEarlierSpecialMeeting ∨ ratifiedAtAnnualMeeting

/-- Use valid dates in YYYYMMDD form, and independently determine whether the window
applies to the part of the compensation under review. -/
def investmentWindowUpperDate68 : HistoricalInvestmentWindow → Nat
  | .ordinaryMinimum => 19971031
  | .additionalMinimum => 19871031

end QuebecLaw.CreeNationGovernment.Provisions038To074
