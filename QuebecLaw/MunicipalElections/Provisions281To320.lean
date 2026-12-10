namespace QuebecLaw.MunicipalElections.Provisions281To320

/-- E-2.2, s. 230. Required pre-opening entries. -/
def preOpeningPollBookEntriesComplete (voterCount cancelledAndUnusedCounts officerAndRepresentativeNames : Prop) : Prop := voterCount ∧ cancelledAndUnusedCounts ∧ officerAndRepresentativeNames

/-- E-2.2, s. 231. Compiling sheet requirement. -/
def countUsesOfficialCompilingSheet (providedByReturningOfficer : Prop) : Prop := providedByReturningOfficer

/-- E-2.2, s. 232. Observation by those present without touching. -/
def ballotObservationConforms (personPresent examiningWithoutTouching : Prop) : Prop := personPresent ∧ examiningWithoutTouching

/-- E-2.2, s. 233. Rejection on enumerated grounds. -/
def mustRejectBallotForListedGround (oneOrMoreListedGroundsEstablished : Prop) : Prop := oneOrMoreListedGroundsEstablished

/-- E-2.2, s. 234. Default rejection and complete statutory exception. -/
def missingInitialsRequiresRejection (noDeputyInitials allStatutoryExceptionConditionsSatisfied : Prop) : Prop := noDeputyInitials ∧ ¬ allStatutoryExceptionConditionsSatisfied

/-- E-2.2, s. 235. Undetached stub alone insufficient. -/
def stubAloneJustifiesBallotRejection : Prop := False

/-- E-2.2, s. 236. An incomplete fill or mark extending outside circle alone is insufficient. Other defects remain independent. -/
def circleMarkAloneJustifiesBallotRejection : Prop := False

/-- E-2.2, s. 237. Poll book record obligation. -/
def mustRecordBallotObjectionAndDecision (representativeRaisesValidityObjection : Prop) : Prop := representativeRaisesValidityObjection

/-- E-2.2, s. 238. Five mandatory candidate/count fields. -/
def statementOfVotesHasCoreCounts (received candidateVotes rejected cancelled unused : Prop) : Prop := received ∧ candidateVotes ∧ rejected ∧ cancelled ∧ unused

/-- E-2.2, s. 240. Copy distribution and retention. -/
def statementCopyDistributionComplete (eachRepresentative deputyCopy returningOfficerCopy : Prop) : Prop := eachRepresentative ∧ deputyCopy ∧ returningOfficerCopy

/-- E-2.2, s. 241. Separate envelopes and office handling. -/
def countingMaterialSeparatedByOffice (separateEnvelopes separateForEachContestedOffice : Prop) : Prop := separateEnvelopes ∧ separateForEachContestedOffice

/-- E-2.2, s. 242. Envelopes sealed and initials required of officers and willing representatives. Proof remains external. -/
def countingEnvelopeSealCompliant (deputySealed deputyAndPollClerkInitialled willingRepresentativesInitialled : Prop) : Prop := deputySealed ∧ deputyAndPollClerkInitialled ∧ willingRepresentativesInitialled

/-- E-2.2, s. 243. Box contents before sealing. -/
def ballotBoxPackingComplete (envelopes pollBook electorList : Prop) : Prop := envelopes ∧ pollBook ∧ electorList

/-- E-2.2, s. 244. Simultaneous delivery to proper recipient. -/
def ballotBoxAndStatementDeliveryComplete (properRecipient ballotBoxDelivered simultaneousStatementCopyDelivered : Prop) : Prop := properRecipient ∧ ballotBoxDelivered ∧ simultaneousStatementCopyDelivered

/-- E-2.2, s. 245. Notice when addition is after polling day. -/
def postPollingAdditionNoticeRequired (additionStartsAfterPollingDay : Prop) : Prop := additionStartsAfterPollingDay

/-- E-2.2, s. 246. Public attendance at fixed location. -/
def mayAttendVoteAddition (placeFixedByReturningOfficer : Prop) : Prop := placeFixedByReturningOfficer

/-- E-2.2, s. 247. Grounds for using ballot-box statements. Qualification and taking delivery remain external. -/
def mustUseBallotBoxVoteStatements (qualifiedDeclarant swornWrittenDeclaration credibleDiscrepancyOrFraudAndPotentiallyDifferentResults : Prop) : Prop := qualifiedDeclarant ∧ swornWrittenDeclaration ∧ credibleDiscrepancyOrFraudAndPotentiallyDifferentResults

/-- E-2.2, s. 248. Alternate source after impossibility. -/
def mayUseAlternativeVoteStatement (requiredStatementUnavailable alternateSourceAuthorized : Prop) : Prop := requiredStatementUnavailable ∧ alternateSourceAuthorized

/-- E-2.2, s. 249. Return and reseal duty after checking statement taken from box. -/
def mustReturnStatementEnvelopeToBallotBox (statementTakenFromBox : Prop) : Prop := statementTakenFromBox

/-- E-2.2, s. 250. Summary-count trigger. -/
def summaryCountRequired (impossibleToObtainVoteStatement : Prop) : Prop := impossibleToObtainVoteStatement

/-- E-2.2, s. 251. Minister notification trigger. -/
def mustNotifyMinisterOfMissingElectionMaterials (statementCannotBeObtained ballotsCannotBeObtained : Prop) : Prop := statementCannotBeObtained ∧ ballotsCannotBeObtained

/-- E-2.2, s. 252. Immediate announcement to persons present. -/
def announcementRequiredUponVoteAddition (additionCompleted : Prop) : Prop := additionCompleted

/-- E-2.2, s. 253. Communication duty after announcement for requester. -/
def resultsCommunicationRequiredOnRequest (announcementMade resultsRequested : Prop) : Prop := announcementMade ∧ resultsRequested

/-- E-2.2, s. 254. Mandatory recount application in first-place tie. -/
def returningOfficerMustSeekTieRecount (tieForFirstPlace : Prop) : Prop := tieForFirstPlace

/-- E-2.2, s. 255. Declaration after absent timely recount/re-addition application or dismissal. -/
def mustDeclareAnnouncedLeaderElected (leadingAnnouncedCandidate noTimelyApplicationOrApplicationDismissed : Prop) : Prop := leadingAnnouncedCandidate ∧ noTimelyApplicationOrApplicationDismissed

/-- E-2.2, s. 256. Drawing lots after judicially certified tie. -/
def mustDrawLotsAfterCertifiedTie (recountOrReadditionCertified certifiedTieForFirst : Prop) : Prop := recountOrReadditionCertified ∧ certifiedTieForFirst

/-- E-2.2, s. 257. One clear day of notice to each candidate. Public drawing and declaration remain open. -/
def tieLotNoticeTimely (allConcernedCandidatesNotified oneClearDayNotice : Prop) : Prop := allConcernedCandidatesNotified ∧ oneClearDayNotice

/-- E-2.2, s. 257.1. Ordinary dual entitlement assignment. Councillor-only and withdrawal or disqualification exceptions remain open. -/
def dualWinnerAssignedMayorAndCoCandidateCouncillor (authorizedPartyMayoralCandidate entitledToBothOffices : Prop) : Prop := authorizedPartyMayoralCandidate ∧ entitledToBothOffices

/-- E-2.2, s. 258. Writing and required particulars. -/
def writtenElectionDeclarationComplete (signedByReturningOfficer date nameAndAddress office : Prop) : Prop := signedByReturningOfficer ∧ date ∧ nameAndAddress ∧ office

/-- E-2.2, s. 259. Copy to candidate within three days. -/
def declarationCopySentTimely (sentToElectedCandidate : Prop) (daysAfterDeclaration : Nat) : Prop := sentToElectedCandidate ∧ daysAfterDeclaration ≤ 3

/-- E-2.2, s. 260. Public notice when complete. -/
def mustPublishCompleteElectionResults (completeResultsReceived : Prop) : Prop := completeResultsReceived

/-- E-2.2, s. 261. Examination requires judicial order. -/
def mayPermitUsedBallotExamination (courtOrJudgeOrderRequires : Prop) : Prop := courtOrJudgeOrderRequires

/-- E-2.2, s. 262. Reasonable-grounds recount branch. Re-addition and scope-limitation procedure remain open. -/
def mayApplyForVoteRecount (reasonableGroundsOfStatutoryCountingOrStatementError : Prop) : Prop := reasonableGroundsOfStatutoryCountingOrStatementError

/-- E-2.2, s. 263. Court and district gate. -/
def recountFiledInCompetentCourt (filedInQuebecCourtOffice judicialDistrictIncludesAllOrPartMunicipality : Prop) : Prop := filedInQuebecCourtOffice ∧ judicialDistrictIncludesAllOrPartMunicipality

/-- E-2.2, s. 264. Four-day service and presentation requirement outside tie recounts. Tie exception remains separate. -/
def ordinaryRecountApplicationTimely (servedOnReturningOfficer presented : Prop) (daysAfterCompletionOfAddition : Nat) : Prop := servedOnReturningOfficer ∧ presented ∧ daysAfterCompletionOfAddition ≤ 4

/-- E-2.2, s. 265. No appeal from decision on application. Distinct final election contests remain outside scope. -/
def recountApplicationDecisionAppealable : Prop := False

/-- E-2.2, s. 266. Authorized judge and four-day commencement. Prompt completion remains external. -/
def recountBeginsTimely (judgeGrantedApplicationOrDesignatedByChiefJudge : Prop) (daysAfterGrant : Nat) : Prop := judgeGrantedApplicationOrDesignatedByChiefJudge ∧ daysAfterGrant ≤ 4

/-- E-2.2, s. 267. One clear day notice. Summons, box production and limited subdivision case remain open. -/
def judgeRecountNoticeTimely (notifiedCandidatesConcerned oneClearDayAdvanceNotice : Prop) : Prop := notifiedCandidatesConcerned ∧ oneClearDayAdvanceNotice

/-- E-2.2, s. 268. Judge reviews appropriate material in returning officer presence. Candidate inspection remains open. -/
def judgeExaminesProperRecountMaterial (recount returningOfficerPresent ballotsAndBoxDocuments statementsOfVotes : Prop) : Prop := returningOfficerPresent ∧ ((recount ∧ ballotsAndBoxDocuments) ∨ (¬ recount ∧ statementsOfVotes))

end QuebecLaw.MunicipalElections.Provisions281To320
