namespace QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions201To250

/-- Independent historical applicability of the archived rule to the facts. -/
def underHistoricalAct (historicalApplicabilityVerified rule : Prop) : Prop :=
  historicalApplicabilityVerified ∧ rule

/-- E-8.1, s. 201. Former Code procedure and hearing priority. -/
def priorityElectionMotion (historicalCivilProcedureComplied motionHeardAndDecidedByPreference : Prop) : Prop :=
  historicalCivilProcedureComplied ∧ motionHeardAndDecidedByPreference

/-- E-8.1, s. 202. Enumerated available dispositions. -/
def electionContestDisposition (disposition : String) : Prop :=
  disposition ∈ ["confirm", "annul", "declare another elected"]

/-- E-8.1, s. 203. Statutory finality of Superior Court decision. -/
def superiorCourtDecisionFinal (isSuperiorCourtDecisionOnElectionContest : Prop) : Prop :=
  isSuperiorCourtDecisionOnElectionContest

/-- E-8.1, s. 204. New election mandatory after annulment without replacement designation. -/
def courtMustOrderNewElection (electionAnnulled courtDesignatedAnotherElected : Prop) : Prop :=
  electionAnnulled ∧ ¬ courtDesignatedAnotherElected

/-- E-8.1, s. 205. Knowing disqualified candidacy offence branch. -/
def knowingDisqualifiedCandidacy (offeredAsCandidate knewDisqualified : Prop) : Prop :=
  offeredAsCandidate ∧ knewDisqualified

/-- E-8.1, s. 206. Multiple votes at the same election as an offence branch. -/
def repeatedVoting (sameElection : Prop) (votesCast : Nat) : Prop :=
  sameElection ∧ 1 < votesCast

/-- E-8.1, s. 207. Knowing premature ballot destruction offence branch. -/
def prematureBallotDestruction (knowinglyDestroysBallot beforeContestPeriodEnds : Prop) : Prop :=
  knowinglyDestroysBallot ∧ beforeContestPeriodEnds

/-- E-8.1, s. 208. Common officer offence branch for fraudulent failure to act. -/
def officerElectionOffence (returningOrElectionOfficer fraudulentFailureToAct : Prop) : Prop :=
  returningOrElectionOfficer ∧ fraudulentFailureToAct

/-- E-8.1, s. 209. Knowing violation or attempt concerning secrecy of voting. -/
def votingSecrecyOffence (knowingly violatesOrAttemptsToViolateSecrecy : Prop) : Prop :=
  knowingly ∧ violatesOrAttemptsToViolateSecrecy

/-- E-8.1, s. 210. Fine ranges by offender type and five-year recidivism. -/
def electionOffenceFineRange (naturalPerson recidivismWithinFiveYears : Bool) (fineDollars : Nat) : Prop :=
  match naturalPerson, recidivismWithinFiveYears with
  | true, false => 100 ≤ fineDollars ∧ fineDollars ≤ 1000
  | true, true => 200 ≤ fineDollars ∧ fineDollars ≤ 2000
  | false, false => 300 ≤ fineDollars ∧ fineDollars ≤ 3000
  | false, true => 600 ≤ fineDollars ∧ fineDollars ≤ 6000

/-- E-8.1, s. 211. Statutory aiding or incitement grounds for same offence and penalty. -/
def electionOffenceParticipation (knowingActOrOmissionToAid advisesEncouragesOrIncites : Prop) : Prop :=
  knowingActOrOmissionToAid ∨ advisesEncouragesOrIncites

/-- E-8.1, s. 212. Three authorized prosecution categories. -/
def eligibleElectionProsecutor (attorneyGeneral authorizedByAttorneyGeneral boardElector : Prop) : Prop :=
  attorneyGeneral ∨ authorizedByAttorneyGeneral ∨ boardElector

/-- E-8.1, s. 213. Four triggers for a vacant seat. -/
def commissionerVacancy (died ceasedToQualify resignedInWriting sixConsecutiveAbsencesAtLeastSevenDaysApart : Prop) : Prop :=
  died ∨ ceasedToQualify ∨ resignedInWriting ∨ sixConsecutiveAbsencesAtLeastSevenDaysApart

/-- E-8.1, s. 214. Shared residual term and appointment window for council to fill vacancy. -/
def shortTermVacancyAppointment (monthsRemaining daysSinceVacancy : Nat) : Prop :=
  monthsRemaining ≤ 12 ∧ daysSinceVacancy ≤ 15

/-- E-8.1, s. 215. Separate FR and EN vacancy-election thresholds. -/
def longTermVacancyElection (frenchReading : Bool) (monthsRemaining : Nat) : Prop :=
  if frenchReading then 12 < monthsRemaining else 12 ≤ monthsRemaining

/-- E-8.1, s. 216. Council member presides first sitting until appointment of chair. -/
def interimFirstSittingChair (firstSitting councilMember permanentChairAppointed : Prop) : Prop :=
  firstSitting ∧ councilMember ∧ ¬ permanentChairAppointed

/-- E-8.1, s. 217. One-year chair term. -/
def chairTerm (years : Nat) : Prop :=
  years = 1

/-- E-8.1, s. 218. Chair presides and performs council-assigned duties. -/
def chairResponsibilities (councilMeetingPresiding councilAssignedDuty : Prop) : Prop :=
  councilMeetingPresiding ∨ councilAssignedDuty

/-- E-8.1, s. 219. Council designates replacement from its members during chair's absence. -/
def chairReplacement (chairAbsent substituteCouncilMember designatedByCouncil : Prop) : Prop :=
  chairAbsent ∧ substituteCouncilMember ∧ designatedByCouncil

/-- E-8.1, s. 220. Majority of voting members constitutes quorum. -/
def councilQuorum (votingMembers attendeesWithVote : Nat) : Prop :=
  2 * attendeesWithVote > votingMembers ∧ attendeesWithVote ≤ votingMembers

/-- E-8.1, s. 221. Only universally elected commissioners count toward tax-rate quorum. -/
def taxRateVotingQuorum (universallyElectedMembers presentUniversallyElectedMembers : Nat) : Prop :=
  universallyElectedMembers < 2 * presentUniversallyElectedMembers ∧ presentUniversallyElectedMembers ≤ universallyElectedMembers

/-- E-8.1, s. 222. Required annual minimum meetings in internal rules. -/
def councilAnnualMeetingMinimum (meetingsInYear : Nat) : Prop :=
  4 ≤ meetingsInYear

/-- E-8.1, s. 223. Council's by-law route for remuneration for services. -/
def commissionerCompensationBylaw (councilBylaw remunerationForServices : Prop) : Prop :=
  councilBylaw ∧ remunerationForServices

/-- E-8.1, s. 224. Confidential meeting grounds as determined by council. -/
def inCameraCouncilMeeting (councilOrders heldForReputationOrPublicInterestConfidentiality : Prop) : Prop :=
  councilOrders ∧ heldForReputationOrPublicInterestConfidentiality

/-- E-8.1, s. 225. Council appointment of its secretary. -/
def secretaryAppointment (appointedByCouncil toServeCouncil : Prop) : Prop :=
  appointedByCouncil ∧ toServeCouncil

/-- E-8.1, s. 226. Certification route for copy as proof of content. -/
def certifiedCopyProof (chairCertifies secretaryCertifies authorizedOtherCertifies : Prop) : Prop :=
  (chairCertifies ∧ secretaryCertifies) ∨ ((chairCertifies ∨ secretaryCertifies) ∧ authorizedOtherCertifies)

/-- E-8.1, s. 227. Facsimile equivalent for authorized persons and stated media. -/
def permittedFacsimile (authorizedSignatory engravedLithographedOrPrinted : Prop) : Prop :=
  authorizedSignatory ∧ engravedLithographedOrPrinted

/-- E-8.1, s. 228. Written delegation identifying functions and permissible delegate plus public notice. -/
def writtenDelegation (written identifiesFunctions eligibleDelegate publicNoticeGiven : Prop) : Prop :=
  written ∧ identifiesFunctions ∧ eligibleDelegate ∧ publicNoticeGiven

/-- E-8.1, s. 229. Exception from stated E-2.2 provisions with disclosure and abstention. -/
def disclosedInterestException (directOrIndirectConflict writtenDisclosure abstainsFromDeliberations abstainsFromDecision : Prop) : Prop :=
  directOrIndirectConflict ∧ writtenDisclosure ∧ abstainsFromDeliberations ∧ abstainsFromDecision

/-- E-8.1, s. 230. Protection from prosecution for good-faith official acts. -/
def goodFaithCommissionerProtection (councilMember officialAct goodFaith : Prop) : Prop :=
  councilMember ∧ officialAct ∧ goodFaith

/-- E-8.1, s. 231. Minimum other council members including at least one parent elected by school councils. -/
def executiveCommitteeRepresentation (otherCouncilMembers parentMembersAmongThem : Nat) : Prop :=
  4 ≤ otherCouncilMembers ∧ 1 ≤ parentMembersAmongThem ∧ parentMembersAmongThem ≤ otherCouncilMembers

/-- E-8.1, s. 232. Executive committee exercises powers delegated in writing. -/
def executiveCommitteeDelegatedAuthority (delegatedInWritingByCouncil : Prop) : Prop :=
  delegatedInWritingByCouncil

/-- E-8.1, s. 233. Statutory list carried over to executive committee with adaptations. -/
def executiveCommitteeCrossReference (sectionLabel : String) : Prop :=
  sectionLabel ∈ ["220(1)", "221", "224", "226", "229", "230"]

/-- E-8.1, s. 234. School principals must constitute majority of management advisory committee. -/
def managementCommitteePrincipalMajority (principals totalMembers : Nat) : Prop :=
  totalMembers < 2 * principals ∧ principals ≤ totalMembers

/-- E-8.1, s. 235. Advice scope and specified employment exception. -/
def managementCommitteeAdvice (matterUnderBoardAuthority concernsEmploymentConditionsOfPrincipalsOrExecutiveStaff : Prop) : Prop :=
  matterUnderBoardAuthority ∧ ¬ concernsEmploymentConditionsOfPrincipalsOrExecutiveStaff

/-- E-8.1, s. 236. Three representation categories for committee serving pupils with disabilities or adjustment or learning difficulties. -/
def studentServicesCommitteeRepresentation (parentsDesignated teachersProfessionalsDesignated experiencedBodiesDesignatedAfterConsultation : Prop) : Prop :=
  parentsDesignated ∧ teachersProfessionalsDesignated ∧ experiencedBodiesDesignatedAfterConsultation

/-- E-8.1, s. 237. Parent representatives must form a majority. -/
def parentRepresentativeMajority (parentRepresentatives allRepresentatives : Nat) : Prop :=
  allRepresentatives < 2 * parentRepresentatives ∧ parentRepresentatives ≤ allRepresentatives

/-- E-8.1, s. 238. Recommendations on standards governing special services. -/
def studentServicesCommitteeRecommendation (concernsSpecialServicesStandards : Prop) : Prop :=
  concernsSpecialServicesStandards

/-- E-8.1, s. 239. Transport advisory committee required when board provides pupil transportation. -/
def transportCommitteeRequired (boardProvidesPupilTransport : Prop) : Prop :=
  boardProvidesPupilTransport

/-- E-8.1, s. 240. Advisory responsibility on contract-award terms. -/
def transportCommitteeContractAdvice (concernsTermsOfAwardingPupilTransportContracts : Prop) : Prop :=
  concernsTermsOfAwardingPupilTransportContracts

/-- E-8.1, s. 241. Regional body with one representative of each school's parents' committee. -/
def regionalParentCommittee (establishedBySchoolBoard eachSchoolParentCommitteeRepresented : Prop) : Prop :=
  establishedBySchoolBoard ∧ eachSchoolParentCommitteeRepresented

/-- E-8.1, s. 242. Participation and cooperation functions. -/
def regionalParentCooperationFunction (promotesParentParticipation promotesSchoolParentCommitteeCooperation : Prop) : Prop :=
  promotesParentParticipation ∧ promotesSchoolParentCommitteeCooperation

/-- E-8.1, s. 243. Regional education committee of teachers and professionals. -/
def regionalEducationCommittee (createdByBoard composedOfTeachersAndProfessionals : Prop) : Prop :=
  createdByBoard ∧ composedOfTeachersAndProfessionals

/-- E-8.1, s. 244. Cooperation and participation functions. -/
def regionalEducationCooperationFunction (coordinatesSchoolEducationCommittees promotesTeacherProfessionalParticipation : Prop) : Prop :=
  coordinatesSchoolEducationCommittees ∧ promotesTeacherProfessionalParticipation

/-- E-8.1, s. 245. Board may establish other advisory committees. -/
def additionalAdvisoryCommittee (establishedByBoard : Prop) : Prop :=
  establishedByBoard

/-- E-8.1, s. 246. Corresponding central committees required if regional committees established. -/
def centralCommitteesRequired (regionalParentAndManagementCommitteesEstablished : Prop) : Prop :=
  regionalParentAndManagementCommitteesEstablished

/-- E-8.1, s. 247. Committees may meet on school board premises. -/
def committeeMayMeetAtPremises (isCommitteeOfSchoolBoard : Prop) : Prop :=
  isCommitteeOfSchoolBoard

/-- E-8.1, s. 248. Committees must establish rules of internal management. -/
def internalCommitteeRules (committeeEstablishesOwnRules : Prop) : Prop :=
  committeeEstablishesOwnRules

/-- E-8.1, s. 249. Ordinary participation duty subject to valid internal exception. -/
def directorGeneralParticipation (directorGeneralOrDesignee validInternalException : Prop) : Prop :=
  directorGeneralOrDesignee ∧ ¬ validInternalException

/-- E-8.1, s. 250. Council power to regulate reimbursement of duty-related expenses of specified members. -/
def committeeExpensesRules (councilNormOrModality dutyRelatedExpense eligibleCouncilOrCommitteeMember : Prop) : Prop :=
  councilNormOrModality ∧ dutyRelatedExpense ∧ eligibleCouncilOrCommitteeMember

end QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions201To250
