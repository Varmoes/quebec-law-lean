namespace QuebecLaw.HistoricalProvincialElections.Provisions137To204

/-- Verify the applicable historical version and any transition before applying the archived text. -/
structure Applicability where
  verifiedHistoricalApplicability : Prop

/-- E-3.1, s. 137. Electors may not reveal intended or actual vote at the polling place. -/
def pollingPlaceElectorDisclosureProhibited (law : Applicability)
    (electorAtPollingPlace revealedChoiceOrIntention : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (electorAtPollingPlace ∧ revealedChoiceOrIntention)

/-- E-3.1, s. 138. Specified actors may not seek intended or actual choice at the polling place. -/
def pollingPlaceInquiryProhibited (law : Applicability)
    (candidateAgentOrElectionOfficer atPollingPlace soughtChoiceOrIntention : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (candidateAgentOrElectionOfficer ∧ atPollingPlace ∧ soughtChoiceOrIntention)

/-- E-3.1, s. 139. Voter choice disclosure prohibition for classified actors. -/
def voteChoiceCommunicationProhibited (law : Applicability)
    (coveredActor disclosedCandidateVotedFor : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (coveredActor ∧ disclosedCandidateVotedFor)

/-- E-3.1, s. 140. No compelled disclosure of vote. -/
def compelledVotingChoiceProhibited (law : Applicability)
    (personCompelledToStateVote : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (personCompelledToStateVote)

/-- E-3.1, s. 141. Recount demand requires reliable applicant and demonstrated statutory error. -/
def recountForImproperCounting (law : Applicability)
    (reliableApplicant showedUnlawfulCountRejectOrIncorrectStatement : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (reliableApplicant ∧ showedUnlawfulCountRejectOrIncorrectStatement)

/-- E-3.1, s. 142. FR runner-up recount threshold of one thousandth of votes cast. -/
def runnerUpRecountFrenchThreshold (law : Applicability)
    (runnerUpOrMandatary : Prop)
    (majority totalVotes : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (runnerUpOrMandatary ∧ 0 < totalVotes ∧ 1000 * majority ≤ totalVotes)

/-- E-3.1, s. 143. Historical Provincial Court filing and division-overlap venue. -/
def provincialCourtRecountVenue (law : Applicability)
    (filedWithProvincialCourtOffice addressedToJudge districtOverlapsElectoralDivision : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (filedWithProvincialCourtOffice ∧ addressedToJudge ∧ districtOverlapsElectoralDivision)

/-- E-3.1, s. 144. Recount motion presented within four days of count. -/
def recountMotionDeadline (law : Applicability)
    (daysSinceVoteCount : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (daysSinceVoteCount ≤ 4)

/-- E-3.1, s. 145. Begin recount within four days of presentation. -/
def recountCommencementDeadline (law : Applicability)
    (daysSinceMotionPresented : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (daysSinceMotionPresented ≤ 4)

/-- E-3.1, s. 146. Notice to director and candidates and summons and production of materials. -/
def recountNoticeAndSummons (law : Applicability)
    (noticeAtLeastOneClearDay requiredPersonsSummoned productionOrdered : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (noticeAtLeastOneClearDay ∧ requiredPersonsSummoned ∧ productionOrdered)

/-- E-3.1, s. 147. Examination, attendance and inspection access. -/
def recountExaminationAccess (law : Applicability)
    (judgeAtAppointedTime returningOfficerAndClerkPresent materialsExamined permittedPersonsMayExamine : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (judgeAtAppointedTime ∧ returningOfficerAndClerkPresent ∧ materialsExamined ∧ permittedPersonsMayExamine)

/-- E-3.1, s. 148. Applies §§119–120 to recount validity. -/
def recountBallotRulesApplicable (law : Applicability)
    (sectionNumber : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (sectionNumber ∈ [119, 120])

/-- E-3.1, s. 149. Ascertainment duty where box or required documents missing. -/
def missingRecountRecordAscertainment (law : Applicability)
    (boxOrRequiredDocumentsMissing measuresAppropriateToAscertainResult : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (boxOrRequiredDocumentsMissing ∧ measuresAppropriateToAscertainResult)

/-- E-3.1, s. 150. Judge holds recount boxes, contents and documents. -/
def recountCustody (law : Applicability)
    (recountInProgress materialsHeldByJudge : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (recountInProgress ∧ materialsHeldByJudge)

/-- E-3.1, s. 151. Certification and split return of materials. -/
def recountCertificationAndReturn (law : Applicability)
    (immediatelyCompiledVerifiedAndCertified boxesRemittedToReturningOfficer otherDocumentsRemittedToDirectorGeneral : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (immediatelyCompiledVerifiedAndCertified ∧ boxesRemittedToReturningOfficer ∧ otherDocumentsRemittedToDirectorGeneral)

/-- E-3.1, s. 152. Returning officer declares highest after recount under adapted §131. -/
def declareHighestAfterRecount (law : Applicability)
    (completedRecount candidateReceivedMostVotes adapted131Requirements : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (completedRecount ∧ candidateReceivedMostVotes ∧ adapted131Requirements)

/-- E-3.1, s. 153. New election, prescribed notice and Monday timing rules. -/
def newElectionAfterRecountTie (law : Applicability)
    (tieAfterRecount directorInformedAndPublicNotice nominationsBySecondMonday pollSecondMondayThereafter : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (tieAfterRecount ∧ directorInformedAndPublicNotice ∧ nominationsBySecondMonday ∧ pollSecondMondayThereafter)

/-- E-3.1, s. 154. Unchanged result charges winner’s costs to petitioner except §142 applications. -/
def winningCandidateRecountCosts (law : Applicability)
    (electionResultUnchanged petitionUnder142 : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (electionResultUnchanged ∧ ¬ petitionUnder142)

/-- E-3.1, s. 155. Ordinary Provincial Court cost recovery. -/
def provincialCourtRecountCostRecovery (law : Applicability)
    (ordinaryProvincialCourtCostProcedure : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (ordinaryProvincialCourtCostProcedure)

/-- E-3.1, s. 156. Aggrieved party can petition Court of Appeal within four days. -/
def recountCompliancePetition (law : Applicability)
    (judgeNoncompliant aggrievedParty filedAtCourtOfAppealOffice : Prop)
    (daysFollowingNoncompliance : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (judgeNoncompliant ∧ aggrievedParty ∧ filedAtCourtOfAppealOffice ∧ daysFollowingNoncompliance ≤ 4)

/-- E-3.1, s. 157. Prima facie order with hearing within eight following days and directed service. -/
def recountComplianceHearingOrder (law : Applicability)
    (petitionAppearsFounded appearanceOrdered serviceAsDirected : Prop)
    (daysAfterOrder : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (petitionAppearsFounded ∧ appearanceOrdered ∧ serviceAsDirected ∧ 0 < daysAfterOrder ∧ daysAfterOrder ≤ 8)

/-- E-3.1, s. 158. Appellate hearing and appropriate order. -/
def complianceHearingOrderAfterHearing (law : Applicability)
    (atFixedDayAndPlace partiesPresentHeard orderJustifiedByFacts : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (atFixedDayAndPlace ∧ partiesPresentHeard ∧ orderJustifiedByFacts)

/-- E-3.1, s. 159. Ordinary Court of Appeal cost recovery. -/
def appealCostRecovery (law : Applicability)
    (ordinaryCourtOfAppealCostProcedure : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (ordinaryCourtOfAppealCostProcedure)

/-- E-3.1, s. 160. Standing and contest grounds in division. -/
def electionContestStandingAndGrounds (law : Applicability)
    (candidateOrQualifiedElectorInDivision electionOrDeclarationIrregular corruptPracticeAllegedToVoidMemberElection : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (candidateOrQualifiedElectorInDivision ∧ (electionOrDeclarationIrregular ∨ corruptPracticeAllegedToVoidMemberElection))

/-- E-3.1, s. 161. Contest motion at Provincial Court with division overlap. -/
def electionContestVenue (law : Applicability)
    (motionToProvincialCourt districtOverlapsElectionDivision : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (motionToProvincialCourt ∧ districtOverlapsElectionDivision)

/-- E-3.1, s. 162. Thirty, sixty or ninety day deadline by branch, with trigger externally verified. -/
def contestMotionDeadline (law : Applicability)
    (daysFromVerifiedTrigger : Nat)
    (financingSection112Report financingSection113Report : Bool) : Prop :=
  law.verifiedHistoricalApplicability ∧ (daysFromVerifiedTrigger ≤ (if financingSection112Report then 60 else if financingSection113Report then 90 else 30) ∧ ¬ (financingSection112Report = true ∧ financingSection113Report = true))

/-- E-3.1, s. 163. Fact pleading, affidavit support and necessary parties. -/
def electionContestPleading (law : Applicability)
    (statesFacts allegationsSupportedByAffidavit directorAndReturningOfficerJoined : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (statesFacts ∧ allegationsSupportedByAffidavit ∧ directorAndReturningOfficerJoined)

/-- E-3.1, s. 164. Three-judge panel and majority or qualifying two-judge continuation. -/
def electionContestPanelDecision (law : Applicability)
    (heardByThree majorityDecision oneJudgeUnableOrDied twoOthersAgreeAndReady : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (heardByThree ∧ (majorityDecision ∨ (oneJudgeUnableOrDied ∧ twoOthersAgreeAndReady)))

/-- E-3.1, s. 165. Summons by writ with motion attached in lieu of declaration. -/
def contestSummonsWrit (law : Applicability)
    (summonsByWrit section163MotionAttachedInPlaceOfDeclaration : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (summonsByWrit ∧ section163MotionAttachedInPlaceOfDeclaration)

/-- E-3.1, s. 166. Ordinary civil rules and preferential hearing and decision. -/
def contestProcedurePriority (law : Applicability)
    (ordinaryCivilProcedure appliedPreferentialHearingAndDecision : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (ordinaryCivilProcedure ∧ appliedPreferentialHearingAndDecision)

/-- E-3.1, s. 167. Civil proof rules apply. -/
def contestProofStandard (law : Applicability)
    (civilEvidenceRulesApplied : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (civilEvidenceRulesApplied)

/-- E-3.1, s. 168. Named events do not prevent, interrupt or suspend proceedings. -/
def electionContestNotSuspended (law : Applicability)
    (membershipEndedOrDisqualifyingPostAccepted assemblyConvokedProroguedOrDissolved : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (membershipEndedOrDisqualifyingPostAccepted ∨ assemblyConvokedProroguedOrDissolved)

/-- E-3.1, s. 169. Three possible judicial conclusions on contest. -/
def electionContestDisposition (law : Applicability)
    (declaresVoid confirmsMemberDulyElectedOrDeclared identifiesDifferentElectedPerson : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (declaresVoid ∨ confirmsMemberDulyElectedOrDeclared ∨ identifiesDifferentElectedPerson)

/-- E-3.1, s. 170. Nullity for candidate-linked corrupt practice, with minor conduct and precautions exception for agent branch. -/
def corruptPracticeVoidsElection (law : Applicability)
    (electedCandidate : Prop)
    (candidateUsedPracticeOrKnowinglyConsented agentUsedPractice : Prop)
    (minorNoEffectAndGoodFaithPrecautions : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (electedCandidate ∧ (candidateUsedPracticeOrKnowinglyConsented ∨ (agentUsedPractice ∧ ¬ minorNoEffectAndGoodFaithPrecautions)))

/-- E-3.1, s. 171. Deduct one vote for each proven affected voter. -/
def provenOffenceVoteDeduction (law : Applicability)
    (offenceUnder222Or223 : Prop)
    (votesForCandidate affectedVoters adjustedVotes : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (offenceUnder222Or223 ∧ affectedVoters ≤ votesForCandidate ∧ adjustedVotes = votesForCandidate - affectedVoters)

/-- E-3.1, s. 172. Noncorrupt offence with no material effect is insufficient for voiding election. -/
def nonCorruptOffenceInsufficientForNullity (law : Applicability)
    (offenceNotCorrupt couldNotChangeOrSignificantlyAffectResult : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (offenceNotCorrupt ∧ couldNotChangeOrSignificantlyAffectResult)

/-- E-3.1, s. 173. Conviction triggers §229 disqualification. -/
def corruptPracticeDisqualification (law : Applicability)
    (foundGuiltyUnderTitle : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (foundGuiltyUnderTitle)

/-- E-3.1, s. 174. Final judgment appealable within 15 days, with interlocutory judgments excluded. -/
def contestJudgmentAppeal (law : Applicability)
    (finalJudgment appealToCourtOfAppeal : Prop)
    (daysFromJudgment : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (finalJudgment ∧ appealToCourtOfAppeal ∧ daysFromJudgment ≤ 15)

/-- E-3.1, s. 175. Civil procedure, preferential appeal and final appellate decision. -/
def electionContestAppealProcedure (law : Applicability)
    (ordinaryCivilProcedure preferentialHearing finalAppellateJudgment : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (ordinaryCivilProcedure ∧ preferentialHearing ∧ finalAppellateJudgment)

/-- E-3.1, s. 176. Transmission and immediate Assembly notification once final. -/
def finalContestJudgmentTransmission (law : Applicability)
    (judgmentHasAuthorityOfDecidedCase certifiedCopyToPresidentOrSecretary membersInformedImmediately : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (judgmentHasAuthorityOfDecidedCase ∧ certifiedCopyToPresidentOrSecretary ∧ membersInformedImmediately)

/-- E-3.1, s. 177. Appointment on prime ministerial motion by two-thirds of Assembly members, with salary fixed. -/
def directorGeneralAppointment (law : Applicability)
    (primeMinisterMotion eligibleElector salaryFixed : Prop)
    (assemblyMembers approvals : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (primeMinisterMotion ∧ eligibleElector ∧ salaryFixed ∧ 0 < assemblyMembers ∧ approvals ≤ assemblyMembers ∧ 2 * assemblyMembers ≤ 3 * approvals)

/-- E-3.1, s. 178. Seven-year renewable term and holdover. -/
def directorGeneralTermAndHoldover (law : Applicability)
    (ordinaryYears : Nat)
    (continuesUntilReappointmentOrReplacement : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (ordinaryYears = 7 ∧ continuesUntilReappointmentOrReplacement)

/-- E-3.1, s. 179. Dismissal requires Assembly resolution approved by two-thirds of members. -/
def directorGeneralDismissal (law : Applicability)
    (resolution : Prop)
    (assemblyMembers approvals : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (resolution ∧ 0 < assemblyMembers ∧ approvals ≤ assemblyMembers ∧ 2 * assemblyMembers ≤ 3 * approvals)

/-- E-3.1, s. 180. Schedule F oath before Assembly president. -/
def directorGeneralOath (law : Applicability)
    (beforeTakingOffice scheduleFOathBeforeAssemblyPresident : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (beforeTakingOffice ∧ scheduleFOathBeforeAssemblyPresident)

/-- E-3.1, s. 181. Exclusive duties with Assembly mandate exception. -/
def directorGeneralExclusiveService (law : Applicability)
    (serviceOfOffice : Prop)
    (mandateEntrustedByAssembly : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (serviceOfOffice ∨ mandateEntrustedByAssembly)

/-- E-3.1, s. 182. Government may designate interim director for six months after consultation. -/
def interimDirectorDesignation (law : Applicability)
    (vacancyOrTemporaryIncapacity representedAuthorizedPartyLeadersConsulted : Prop)
    (months : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (vacancyOrTemporaryIncapacity ∧ representedAuthorizedPartyLeadersConsulted ∧ months ≤ 6)

/-- E-3.1, s. 183. Advisory committee opinion for other research. -/
def additionalElectionResearchAuthority (law : Applicability)
    (directorConsidersResearchAdvisable advisoryCommitteeOpinionObtained : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (directorConsidersResearchAdvisable ∧ advisoryCommitteeOpinionObtained)

/-- E-3.1, s. 183.1. Training, supervision, directives and complaints under E-3.1 and L-4.1. -/
def electionAdministrationDuties (law : Applicability)
    (personnelTrained enumerationRevisionAndVotingSupervised directivesIssued complaintsReceivedAndInquiriesAsAdvisable : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (personnelTrained ∧ enumerationRevisionAndVotingSupervised ∧ directivesIssued ∧ complaintsReceivedAndInquiriesAsAdvisable)

/-- E-3.1, s. 183.2. Representative duties under historical F-2 grouped by function. -/
def politicalFinanceAdministrationDuties (law : Applicability)
    (authorizationAndComplianceChecks formsAndBookkeepingDirectives returnsExamined financeInquiries : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (authorizationAndComplianceChecks ∧ formsAndBookkeepingDirectives ∧ returnsExamined ∧ financeInquiries)

/-- E-3.1, s. 183.3. Public access and advice, information centre, meetings and qualifying party training information. -/
def electoralInformationDuties (law : Applicability)
    (adviceAndPublicAccess informationCentreAndMeetings requestedPartyTrainingInformationAndObserverAccess : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (adviceAndPublicAccess ∧ informationCentreAndMeetings ∧ requestedPartyTrainingInformationAndObserverAccess)

/-- E-3.1, s. 184. Agreed by-election trial procedure has force of law. -/
def byElectionExperimentalProcedure (law : Applicability)
    (byElection agreedByLeadersOfRepresentedAuthorizedParties signedByEachParty procedureAndReplacedProvisionIdentified : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (byElection ∧ agreedByLeadersOfRepresentedAuthorizedParties ∧ signedByEachParty ∧ procedureAndReplacedProvisionIdentified)

/-- E-3.1, s. 185. Inquiry into one of three laws, on request or own initiative. -/
def directorGeneralInquiryAuthority (law : Applicability)
    (concernsOneOfThreeAdministeredActs ownInitiativeOrRequested : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (concernsOneOfThreeAdministeredActs ∧ ownInitiativeOrRequested)

/-- E-3.1, s. 186. Discretionary refusal or discontinuance on classified ground. -/
def inquiryMayBeDeclined (law : Applicability)
    (consideredFrivolousVexatiousBadFaithOrUnnecessary : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (consideredFrivolousVexatiousBadFaithOrUnnecessary)

/-- E-3.1, s. 187. Written reasons to person whose requested inquiry is refused or discontinued. -/
def writtenReasonsForInquiryRefusal (law : Applicability)
    (refusedOrDiscontinuedAtPersonsRequest requesterNotifiedWithWrittenReasons : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (refusedOrDiscontinuedAtPersonsRequest → requesterNotifiedWithWrittenReasons)

/-- E-3.1, s. 188. C-37 powers and immunity in inquiry, without contempt punishment power. -/
def inquiryAuthorityWithoutContempt (law : Applicability)
    (directorOrDesignee actingOnInquiry contemptPunishment : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (directorOrDesignee ∧ actingOnInquiry ∧ ¬ contemptPunishment)

/-- E-3.1, s. 190. Public Service Act staffing and selected government power delegation. -/
def directorGeneralStaffDelegation (law : Applicability)
    (publicServiceAppointmentAndRemuneration governmentDelegatedRelevantPowers : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (publicServiceAppointmentAndRemuneration ∧ governmentDelegatedRelevantPowers)

/-- E-3.1, s. 190.1. Gazette publication for assistant delegation under named Acts. -/
def assistantDelegationGazettePublication (law : Applicability)
    (appointedAssistant authorizedStatutoryPowersDelegated publishedInGazette : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (appointedAssistant ∧ authorizedStatutoryPowersDelegated ∧ publishedInGazette)

/-- E-3.1, s. 192. Temporary personnel and fixed remuneration/expenses. -/
def temporaryPersonnelEngagement (law : Applicability)
    (servicesConsideredNecessary temporaryEngagement remunerationAndExpensesFixed : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (servicesConsideredNecessary ∧ temporaryEngagement ∧ remunerationAndExpensesFixed)

/-- E-3.1, s. 193. Director general’s staff cannot engage in partisan work. -/
def staffPartisanWorkProhibited (law : Applicability)
    (memberOfDirectorsPersonnel performsPartisanWork : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (memberOfDirectorsPersonnel ∧ performsPartisanWork)

/-- E-3.1, s. 194. Staff pre-office Schedule F oath. -/
def directorGeneralPersonnelOath (law : Applicability)
    (beforeTakingOffice scheduleFOathBeforeDirectorGeneral : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (beforeTakingOffice ∧ scheduleFOathBeforeDirectorGeneral)

/-- E-3.1, s. 195. Authentication by director or staff within regulatory scope. -/
def electionOfficeDocumentAuthenticity (law : Applicability)
    (emanatesFromOffice signedByDirectorGeneral signedByStaffWithinRegulatoryScope : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (emanatesFromOffice ∧ (signedByDirectorGeneral ∨ signedByStaffWithinRegulatoryScope))

/-- E-3.1, s. 196. Elector qualification, role-sensitive oath and compliance with directives. -/
def electionOfficerAppointmentAndOath (law : Applicability)
    (qualifiedElector preOfficeScheduleFOathBeforeCorrectOfficial followsDirectorDirectives : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (qualifiedElector ∧ preOfficeScheduleFOathBeforeCorrectOfficial ∧ followsDirectorDirectives)

/-- E-3.1, s. 197. Additional expense from election-period tariff increase limited by regulation. -/
def electionOfficerTariffIncrease (law : Applicability)
    (electionPeriod : Prop)
    (extraExpense tariffRegulatoryCap : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (electionPeriod ∧ extraExpense ≤ tariffRegulatoryCap)

/-- E-3.1, s. 198. Five-year bar after release or noncustodial conviction. -/
def officerConvictionDisqualification (law : Applicability)
    (corruptPracticeConviction : Prop)
    (yearsSinceReleaseOrConviction : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (corruptPracticeConviction ∧ yearsSinceReleaseOrConviction < 5)

/-- E-3.1, s. 199. Election officer bar on partisan work after oath. -/
def officerPartisanWorkProhibited (law : Applicability)
    (electionOfficer hasTakenOath performsPartisanWork : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (electionOfficer ∧ hasTakenOath ∧ performsPartisanWork)

/-- E-3.1, s. 200. Election officer can administer statutory oaths gratuitously, except information and order officer. -/
def officerOathAdministration (law : Applicability)
    (electionOfficer performingDuties notInformationAndOrderOfficer freeOfCharge : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (electionOfficer ∧ performingDuties ∧ notInformationAndOrderOfficer ∧ freeOfCharge)

end QuebecLaw.HistoricalProvincialElections.Provisions137To204
