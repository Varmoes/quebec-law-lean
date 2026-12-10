import Std

namespace QuebecLaw.ElectionAct1984.Provisions286To380

/-- E-3.2, s. 279. -/
def ballotBoxSealing (verifiedHistoricalApplicability : Prop)
    (sealedByDeputy deputyAndClerkInitialled willingRepresentativesCouldInitial : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (sealedByDeputy ∧ deputyAndClerkInitialled ∧ willingRepresentativesCouldInitial)

/-- E-3.2, s. 280. -/
def deliverBallotBox (verifiedHistoricalApplicability : Prop)
    (deputyDelivered toReturningOfficerOrDesignee : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (deputyDelivered ∧ toReturningOfficerOrDesignee)

/-- E-3.2, s. 281. -/
def noticeOfVoteAddition (verifiedHistoricalApplicability : Prop)
    (eachCandidateOrMandataryNotified ofTimeReadyToProceed : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (eachCandidateOrMandataryNotified ∧ ofTimeReadyToProceed)

/-- E-3.2, s. 282. -/
def compileVoteStatements (verifiedHistoricalApplicability : Prop)
    (usedPollStatementsFromBallotBoxes compiledVotes : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (usedPollStatementsFromBallotBoxes ∧ compiledVotes)

/-- E-3.2, s. 283. -/
def adjournForMissingElectionMaterials (verifiedHistoricalApplicability : Prop)
    (statementOrBoxMissing obtainmentStillPossible adjournedPendingReceipt : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (statementOrBoxMissing → obtainmentStillPossible → adjournedPendingReceipt)

/-- E-3.2, s. 284. -/
def returnHighestVoteCandidate (verifiedHistoricalApplicability : Prop)
    (additionComplete candidateHasGreatestVoteCount noTie : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (additionComplete ∧ candidateHasGreatestVoteCount ∧ noTie)

/-- E-3.2, s. 285. -/
def recountForTie (verifiedHistoricalApplicability : Prop)
    (tie appliedForRecountUnderTitleSeven : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (tie → appliedForRecountUnderTitleSeven)

/-- E-3.2, s. 286. -/
def declareHighestVoteCandidate (verifiedHistoricalApplicability : Prop)
    (noTimelyRecount candidateHasHighestCount declaredElected : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (noTimelyRecount → candidateHasHighestCount → declaredElected)

/-- E-3.2, s. 287. -/
def sendCompleteElectionReturn (verifiedHistoricalApplicability : Prop)
    (sentCompleteReturnToChiefElectoralOfficer : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (sentCompleteReturnToChiefElectoralOfficer)

/-- E-3.2, s. 288. -/
def retainElectionDocuments (verifiedHistoricalApplicability : Prop)
    (yearsSinceApplicableTransmissionOrDecision : Nat) (kept : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (yearsSinceApplicableTransmissionOrDecision < 1 → kept)

/-- E-3.2, s. 289. -/
def registerElectionResults (verifiedHistoricalApplicability : Prop)
    (registeredNamesAndOfficialResults : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (registeredNamesAndOfficialResults)

/-- E-3.2, s. 290. -/
def publishElectedCandidateNotice (verifiedHistoricalApplicability : Prop)
    (transmittedListToAssemblySecretaryGeneral publishedPromptly : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (transmittedListToAssemblySecretaryGeneral ∧ publishedPromptly)

/-- E-3.2, s. 291. -/
def detailedElectionReturnPublication (verifiedHistoricalApplicability : Prop)
    (afterElection publishedDetailedReturnAsSoonAsPossible : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (afterElection → publishedDetailedReturnAsSoonAsPossible)

/-- E-3.2, s. 292. -/
def historicalSecretVote (verifiedHistoricalApplicability : Prop)
    (voteSecret : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (voteSecret)

/-- E-3.2, s. 293. -/
def electorDisclosureAtPollRestriction (verifiedHistoricalApplicability : Prop)
    (electorAtPollingPlace disclosedPreferredOrChosenCandidate : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (electorAtPollingPlace → ¬ disclosedPreferredOrChosenCandidate)

/-- E-3.2, s. 294. -/
def officerOrCandidateInquiryRestriction (verifiedHistoricalApplicability : Prop)
    (coveredActorAtPollingPlace attemptedToLearnVote : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredActorAtPollingPlace → ¬ attemptedToLearnVote)

/-- E-3.2, s. 295. -/
def assistedVoteDisclosureRestriction (verifiedHistoricalApplicability : Prop)
    (coveredPerson knowsVoteFromAssistance identifiesCandidate : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredPerson → knowsVoteFromAssistance → ¬ identifiesCandidate)

/-- E-3.2, s. 296. -/
def noCompelledVoteDeclaration (verifiedHistoricalApplicability : Prop)
    (compelledToDeclareVote : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (¬ compelledToDeclareVote)

/-- E-3.2, s. 297. -/
def recountForCountingError (verifiedHistoricalApplicability : Prop)
    (reliablePerson unlawfulCountingOrRejectionOrIncorrectCandidateStatement : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (reliablePerson ∧ unlawfulCountingOrRejectionOrIncorrectCandidateStatement)

/-- E-3.2, s. 298. -/
def runnerUpCloseRecount (verifiedHistoricalApplicability : Prop)
    (runnerUpOrMandatary : Prop) (margin votesCast : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (runnerUpOrMandatary ∧ 1000 * margin ≤ votesCast)

/-- E-3.2, s. 299. -/
def recountMotionForum (verifiedHistoricalApplicability : Prop)
    (motionFiled courtOfQuebec districtOverlapsDivision : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (motionFiled ∧ courtOfQuebec ∧ districtOverlapsDivision)

/-- E-3.2, s. 300. -/
def recountMotionDeadline (verifiedHistoricalApplicability : Prop)
    (presented : Prop) (daysAfterAddition : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (presented ∧ daysAfterAddition ≤ 4)

/-- E-3.2, s. 301. -/
def recountCommencement (verifiedHistoricalApplicability : Prop)
    (began proceededAsRapidlyAsPossible : Prop) (daysAfterMotion : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (began ∧ proceededAsRapidlyAsPossible ∧ daysAfterMotion ≤ 4)

/-- E-3.2, s. 302. -/
def recountWrittenNotice (verifiedHistoricalApplicability : Prop)
    (writtenNotice chiefAndCandidatesNotified : Prop) (clearDays : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (writtenNotice ∧ chiefAndCandidatesNotified ∧ 1 ≤ clearDays)

/-- E-3.2, s. 303. -/
def judgeExaminesRecountMaterials (verifiedHistoricalApplicability : Prop)
    (judgeExaminedBallotsAndDocuments returningOfficerAndClerkPresent : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (judgeExaminedBallotsAndDocuments ∧ returningOfficerAndClerkPresent)

/-- E-3.2, s. 304. -/
def recountBallotValidityRules (verifiedHistoricalApplicability : Prop)
    (appliesSections274And275 : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (appliesSections274And275)

/-- E-3.2, s. 305. -/
def judgeAddressesMissingRecountMaterials (verifiedHistoricalApplicability : Prop)
    (ballotBoxOrRequiredDocumentsMissing appropriateMeasuresToAscertainResult : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (ballotBoxOrRequiredDocumentsMissing → appropriateMeasuresToAscertainResult)

/-- E-3.2, s. 306. -/
def judgeCustodyDuringRecount (verifiedHistoricalApplicability : Prop)
    (recountUnderway judgeHasCustodyOfRemittedMaterials : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (recountUnderway → judgeHasCustodyOfRemittedMaterials)

/-- E-3.2, s. 307. -/
def certifyRecountAndReturnMaterials (verifiedHistoricalApplicability : Prop)
    (promptlyCompiledAndCertified checkedOrCorrectedStatements boxesReturnedToReturningOfficer otherDocumentsToChief : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (promptlyCompiledAndCertified ∧ checkedOrCorrectedStatements ∧ boxesReturnedToReturningOfficer ∧ otherDocumentsToChief)

/-- E-3.2, s. 308. -/
def declareWinnerAfterRecount (verifiedHistoricalApplicability : Prop)
    (afterRecount candidateHasMostVotes declaredElected : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (afterRecount → candidateHasMostVotes → declaredElected)

/-- E-3.2, s. 309. -/
def newElectionOnRecountTie (verifiedHistoricalApplicability : Prop)
    (postRecountTie newElectionHeld : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (postRecountTie → newElectionHeld)

/-- E-3.2, s. 310. -/
def recountRequesterCosts (verifiedHistoricalApplicability : Prop)
    (resultsUnchanged section298Request requesterPaysWinningCandidateCosts : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (resultsUnchanged → ¬ section298Request → requesterPaysWinningCandidateCosts)

/-- E-3.2, s. 311. -/
def recoverRecountCosts (verifiedHistoricalApplicability : Prop)
    (usesOrdinaryCourtOfQuebecCostsProcedure : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (usesOrdinaryCourtOfQuebecCostsProcedure)

/-- E-3.2, s. 312. -/
def noncompliantRecountMotion (verifiedHistoricalApplicability : Prop)
    (judgeFailedToComply aggrievedParty filedMotionToCourtOfAppealJudge : Prop) (daysAfterFailure : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (judgeFailedToComply ∧ aggrievedParty ∧ filedMotionToCourtOfAppealJudge ∧ daysAfterFailure ≤ 4)

/-- E-3.2, s. 313. -/
def appealJudgeSetsRecountHearing (verifiedHistoricalApplicability : Prop)
    (motionAppearsFounded hearingPlaceSet interestedPartiesOrderedToAppear : Prop) (daysFromOrder : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (motionAppearsFounded → hearingPlaceSet ∧ interestedPartiesOrderedToAppear ∧ 1 ≤ daysFromOrder ∧ daysFromOrder ≤ 8)

/-- E-3.2, s. 314. -/
def recountComplianceOrder (verifiedHistoricalApplicability : Prop)
    (partiesPresentHeard factsJustifyOrder : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (partiesPresentHeard ∧ factsJustifyOrder)

/-- E-3.2, s. 315. -/
def recoverRecountAppealCosts (verifiedHistoricalApplicability : Prop)
    (usesOrdinaryCourtOfAppealCostsProcedure : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (usesOrdinaryCourtOfAppealCostsProcedure)

/-- E-3.2, s. 316. -/
def authorizedEntityCategory (verifiedHistoricalApplicability : Prop)
    (partyOrPartyAuthorityOrIndependent holdsAuthorization : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (partyOrPartyAuthorityOrIndependent ∧ holdsAuthorization)

/-- E-3.2, s. 317. -/
def politicalContributionGiftOrFreeBenefit (verifiedHistoricalApplicability : Prop)
    (giftMoneyOrFreeGoodsOrServices toPoliticalPartyAuthorityOrCandidate forPoliticalPurpose : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (giftMoneyOrFreeGoodsOrServices ∧ toPoliticalPartyAuthorityOrCandidate ∧ forPoliticalPurpose)

/-- E-3.2, s. 318. -/
def authorizedInternalTransfer (verifiedHistoricalApplicability : Prop)
    (betweenAuthoritiesOfSameAuthorizedParty parentPartyToOrFromOwnAuthority qualifyingTransferWithOfficialCandidateAgent : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (betweenAuthoritiesOfSameAuthorizedParty ∨ parentPartyToOrFromOwnAuthority ∨ qualifyingTransferWithOfficialCandidateAgent)

/-- E-3.2, s. 319. -/
def politicalFinancingAuthorization (verifiedHistoricalApplicability : Prop)
    (partyAuthorityOrIndependentCampaign plansToSolicitCollectOrSpend authorizationFromChief : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (partyAuthorityOrIndependentCampaign → plansToSolicitCollectOrSpend → authorizationFromChief)

/-- E-3.2, s. 320. -/
def writtenRepresentativeDesignation (verifiedHistoricalApplicability : Prop)
    (appliesForAuthorization authorizedPersonDesignatedRepresentativeInWriting : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (appliesForAuthorization → authorizedPersonDesignatedRepresentativeInWriting)

/-- E-3.2, s. 321. -/
def authorizedEntityRepresentativeLimit (verifiedHistoricalApplicability : Prop)
    (representatives delegatesPerDivision : Nat) (leaderWrittenApproval : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (representatives = 1 ∧ delegatesPerDivision ≤ 1 ∧ (0 < delegatesPerDivision → leaderWrittenApproval))

/-- E-3.2, s. 322. -/
def newElectoralDivisionAuthorization (verifiedHistoricalApplicability : Prop)
    (divisionListPublishedUnderR241Section32 authorityConcernsNewDivisions : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (divisionListPublishedUnderR241Section32 ∧ authorityConcernsNewDivisions)

/-- E-3.2, s. 323. -/
def officialRepresentativeEligibility (verifiedHistoricalApplicability : Prop)
    (qualifiedElector candidateOrPartyLeader otherDisqualification : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (qualifiedElector ∧ ¬ candidateOrPartyLeader ∧ ¬ otherDisqualification)

/-- E-3.2, s. 324. -/
def officialRepresentativeResignation (verifiedHistoricalApplicability : Prop)
    (writtenNoticeToChief writtenNoticeToDesignator : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (writtenNoticeToChief ∧ writtenNoticeToDesignator)

/-- E-3.2, s. 325. -/
def newPoliticalPartySupportRoute (verifiedHistoricalApplicability : Prop)
    (writtenLeaderApplication undertakesMinimumTenCandidates : Prop) (divisionsMeetingSupportRequirements : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (writtenLeaderApplication ∧ undertakesMinimumTenCandidates ∧ 10 ≤ divisionsMeetingSupportRequirements)

/-- E-3.2, s. 326. -/
def partyAuthorizationInformation (verifiedHistoricalApplicability : Prop)
    (prescribedDetailsSupplied : Prop) (permanentOfficesListed : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (prescribedDetailsSupplied ∧ permanentOfficesListed ≤ 2)

/-- E-3.2, s. 327. -/
def partyAuthorizationFundsDisclosure (verifiedHistoricalApplicability : Prop)
    (leaderSworeFundsAndLawfulness improperPostApril1_1978FundsRemitted : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (leaderSworeFundsAndLawfulness ∧ improperPostApril1_1978FundsRemitted)

/-- E-3.2, s. 328. -/
def grantCompliantPartyAuthorization (verifiedHistoricalApplicability : Prop)
    (requirements325To327Met prohibitedOrMisleadingName granted : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (requirements325To327Met → ¬ prohibitedOrMisleadingName → granted)

/-- E-3.2, s. 329. -/
def partyAuthorityAuthorizationApplication (verifiedHistoricalApplicability : Prop)
    (writtenByAuthorizedPartyLeaderOrDesignee prescribedInformationSubmitted : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (writtenByAuthorizedPartyLeaderOrDesignee ∧ prescribedInformationSubmitted)

/-- E-3.2, s. 330. -/
def independentAuthorizationApplication (verifiedHistoricalApplicability : Prop)
    (candidateAppliedInWriting suppliedPrescribedInformation : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (candidateAppliedInWriting ∧ suppliedPrescribedInformation)

/-- E-3.2, s. 331. -/
def postpollIndependentFundraising (verifiedHistoricalApplicability : Prop)
    (afterPoll fundraisingForElectionExpenseDebts : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (afterPoll → fundraisingForElectionExpenseDebts)

/-- E-3.2, s. 332. -/
def ordinaryIndependentAuthorizationExpiry (verifiedHistoricalApplicability : Prop)
    (earlierCancellationApplication electedWithUnpaidElectionDebt : Prop) (electionYear expiryYear expiryMonth expiryDay : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (¬ earlierCancellationApplication ∧ ¬ electedWithUnpaidElectionDebt ∧ expiryYear = electionYear + 1 ∧ expiryMonth = 12 ∧ expiryDay = 31)

/-- E-3.2, s. 333. -/
def withdrawnIndependentFundraising (verifiedHistoricalApplicability : Prop)
    (withdrawnBeforePoll collectsForDebtIncurredBeforeWithdrawal : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (withdrawnBeforePoll → collectsForDebtIncurredBeforeWithdrawal)

/-- E-3.2, s. 334. -/
def verifyAuthorizationApplication (verifiedHistoricalApplicability : Prop)
    (chiefElectoralOfficer checksAccuracyOfSupportingInformation : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (chiefElectoralOfficer ∧ checksAccuracyOfSupportingInformation)

/-- E-3.2, s. 335. -/
def authorizeEntityNotice (verifiedHistoricalApplicability : Prop)
    (authorizationGranted noticePublishedInGazette : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (authorizationGranted → noticePublishedInGazette)

/-- E-3.2, s. 336. -/
def authorizedEntityRegister (verifiedHistoricalApplicability : Prop)
    (chiefMaintainsRegister recordsPrescribedInformation : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (chiefMaintainsRegister ∧ recordsPrescribedInformation)

/-- E-3.2, s. 337. -/
def partyLeaderResignationNotice (verifiedHistoricalApplicability : Prop)
    (leaderResigned promptlyNotifiedChiefInWriting : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (leaderResigned → promptlyNotifiedChiefInWriting)

/-- E-3.2, s. 338. -/
def partyMergerRequiresAuthorization (verifiedHistoricalApplicability : Prop)
    (authorizedPartiesSeekMerger authorizationObtained : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (authorizedPartiesSeekMerger → authorizationObtained)

/-- E-3.2, s. 339. -/
def partyMergerApplicationForm (verifiedHistoricalApplicability : Prop)
    (jointApplication written : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (jointApplication ∧ written)

/-- E-3.2, s. 340. -/
def refuseFinanciallyUnsoundPartyMerger (verifiedHistoricalApplicability : Prop)
    (reasonableGroundsLiabilitiesNotDischargeable reasonableGroundsBookAssetsBelowLiabilities : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (reasonableGroundsLiabilitiesNotDischargeable ∨ reasonableGroundsBookAssetsBelowLiabilities)

/-- E-3.2, s. 341. -/
def formerPartiesPostMergerStatement (verifiedHistoricalApplicability : Prop)
    (formerPartyOrAuthority filedRequiredStatement : Prop) (daysAfterMerger : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (formerPartyOrAuthority → filedRequiredStatement ∧ daysAfterMerger ≤ 60)

/-- E-3.2, s. 342. -/
def notifyPublicOfPartyMerger (verifiedHistoricalApplicability : Prop)
    (gazetteNotice provincewideQuebecNewspaper requiredNamesIncluded : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (gazetteNotice ∧ provincewideQuebecNewspaper ∧ requiredNamesIncluded)

/-- E-3.2, s. 343. -/
def successorPartyFinancialStatements (verifiedHistoricalApplicability : Prop)
    (filedByFollowingApril1 requiredPartyBalanceSheetOrAuthorityCashBalance : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (filedByFollowingApril1 ∧ requiredPartyBalanceSheetOrAuthorityCashBalance)

/-- E-3.2, s. 344. -/
def voluntaryAuthorizationWithdrawal (verifiedHistoricalApplicability : Prop)
    (writtenEligibleApplication reportsAccompany independentCandidate allElectionDebtsPaid : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (writtenEligibleApplication ∧ reportsAccompany ∧ (independentCandidate → allElectionDebtsPaid))

/-- E-3.2, s. 345. -/
def mandatoryPartyWithdrawal (verifiedHistoricalApplicability : Prop)
    (generalElection : Prop) (officialCandidateDivisions : Nat) (withdrawn : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (generalElection → officialCandidateDivisions < 10 → withdrawn)

/-- E-3.2, s. 346. -/
def withdrawalForMissingInformation (verifiedHistoricalApplicability : Prop)
    (requiredInformationMissing : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (requiredInformationMissing)

/-- E-3.2, s. 347. -/
def independentDeathWithdrawal (verifiedHistoricalApplicability : Prop)
    (candidateDied authorizationWithdrawn : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (candidateDied → authorizationWithdrawn)

/-- E-3.2, s. 348. -/
def withdrawalHearingSafeguard (verifiedHistoricalApplicability : Prop)
    (proposedWithdrawalUnder344Or346 reasonsGiven opportunityToBeHeard : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (proposedWithdrawalUnder344Or346 → reasonsGiven ∧ opportunityToBeHeard)

/-- E-3.2, s. 349. -/
def withdrawalPublicNotice (verifiedHistoricalApplicability : Prop)
    (withdrawn gazetteNotice qualifyingNewspaperNotice : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (withdrawn → gazetteNotice ∧ qualifyingNewspaperNotice)

/-- E-3.2, s. 350. -/
def independentWithdrawalResidualAssets (verifiedHistoricalApplicability : Prop)
    (withdrawnBySection344 qualifyingResidualAssetsRemitted : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (withdrawnBySection344 → qualifyingResidualAssetsRemitted)

/-- E-3.2, s. 351. -/
def authorityOnlyWithdrawalAssetDisposition (verifiedHistoricalApplicability : Prop)
    (authorityAuthorizationWithdrawn partyStillAuthorized remittedAsRequired : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (authorityAuthorizationWithdrawn → partyStillAuthorized → remittedAsRequired)

/-- E-3.2, s. 352. -/
def partyWithdrawalEntailsAuthoritiesWithdrawal (verifiedHistoricalApplicability : Prop)
    (partyAuthorizationWithdrawn allAuthorityAuthorizationsWithdrawn : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (partyAuthorizationWithdrawn → allAuthorityAuthorizationsWithdrawn)

/-- E-3.2, s. 353. -/
def partyWithdrawalAccounting (verifiedHistoricalApplicability : Prop)
    (partyCeasedAuthorized promptlyRemittedAssets requiredReportsAndCreditorsFiled : Prop) (daysAfterWithdrawal : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (partyCeasedAuthorized → promptlyRemittedAssets ∧ requiredReportsAndCreditorsFiled ∧ daysAfterWithdrawal ≤ 60)

/-- E-3.2, s. 354. -/
def separatePartyAndAuthorityLiquidation (verifiedHistoricalApplicability : Prop)
    (liquidatedSeparately eachDebtPaidUpToRespectiveAssets : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (liquidatedSeparately ∧ eachDebtPaidUpToRespectiveAssets)

/-- E-3.2, s. 355. -/
def liquidationSurplusProRata (verifiedHistoricalApplicability : Prop)
    (afterSeparateLiquidation surplus appliedProRataToUnpaidCreditors : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (afterSeparateLiquidation → surplus → appliedProRataToUnpaidCreditors)

/-- E-3.2, s. 356. -/
def liquidationBalanceToFinanceMinister (verifiedHistoricalApplicability : Prop)
    (remainingAfterDebtPayment remittedToFinanceMinister : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (remainingAfterDebtPayment → remittedToFinanceMinister)

/-- E-3.2, s. 357. -/
def liquidationBankAndSignatories (verifiedHistoricalApplicability : Prop)
    (financialInstitutionWithQuebecOffice : Prop) (authorizedStaffSigners : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (financialInstitutionWithQuebecOffice ∧ 2 ≤ authorizedStaffSigners)

/-- E-3.2, s. 358. -/
def representedPartyAllowance (verifiedHistoricalApplicability : Prop)
    (authorizedParty representedInAssembly annualAllowanceComputed : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (authorizedParty → representedInAssembly → annualAllowanceComputed)

/-- E-3.2, s. 359. -/
def partyAllowanceBase (verifiedHistoricalApplicability : Prop)
    (electorsAtLastAnnualEnumeration baseCents : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (baseCents = 25 * electorsAtLastAnnualEnumeration)

/-- E-3.2, s. 360. -/
def monthlyAllowanceRate (verifiedHistoricalApplicability : Prop)
    (annualAllowance monthlyAllowance : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (annualAllowance = 12 * monthlyAllowance)

/-- E-3.2, s. 361. -/
def reimbursePoliticalPartyOperatingExpense (verifiedHistoricalApplicability : Prop)
    (coveredPurpose actuallyIncurred actuallyPaid : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredPurpose ∧ actuallyIncurred ∧ actuallyPaid)

/-- E-3.2, s. 362. -/
def politicalPartyAllowanceVouchers (verifiedHistoricalApplicability : Prop)
    (prescribedDemandAndStatement chequeToOfficialRepresentative vouchersKeptTwoYears : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (prescribedDemandAndStatement ∧ chequeToOfficialRepresentative ∧ vouchersKeptTwoYears)

/-- E-3.2, s. 363. -/
def ministerRepaymentCertificate (verifiedHistoricalApplicability : Prop)
    (chiefCertifiedAmountPaid : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (chiefCertifiedAmountPaid)

/-- E-3.2, s. 364. -/
def inspectPartyAllowanceDocuments (verifiedHistoricalApplicability : Prop)
    (officeHours atChiefInformationCentre documentsUnder362 : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (officeHours ∧ atChiefInformationCentre ∧ documentsUnder362)

/-- E-3.2, s. 365. -/
def eligibleContributorAndEntity (verifiedHistoricalApplicability : Prop)
    (elector authorizedRecipient compliesWithDivision : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (elector ∧ authorizedRecipient ∧ compliesWithDivision)

/-- E-3.2, s. 366. -/
def candidatePersonalDisbursementContribution (verifiedHistoricalApplicability : Prop)
    (candidatePaysElectionExpenseThroughOfficialAgent fallsInStatutoryException : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (candidatePaysElectionExpenseThroughOfficialAgent ∧ ¬ fallsInStatutoryException)

/-- E-3.2, s. 367. -/
def contributionOutOfOwnProperty (verifiedHistoricalApplicability : Prop)
    (madeByElector fromOwnProperty : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (madeByElector ∧ fromOwnProperty)

/-- E-3.2, s. 368. -/
def annualElectorContributionCeiling (verifiedHistoricalApplicability : Prop)
    (aggregateCents : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (aggregateCents ≤ 300000)

/-- E-3.2, s. 369. -/
def solicitationResponsibilityAndCertificate (verifiedHistoricalApplicability : Prop)
    (underOfficialRepresentativeOrWrittenDesignee certificateDemanded certificateShown : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (underOfficialRepresentativeOrWrittenDesignee ∧ (certificateDemanded → certificateShown))

/-- E-3.2, s. 370. -/
def authorizedContributionRecipient (verifiedHistoricalApplicability : Prop)
    (officialRepresentativeOfIntendedAuthorizedEntity authorizedWrittenDesignee : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (officialRepresentativeOfIntendedAuthorizedEntity ∨ authorizedWrittenDesignee)

/-- E-3.2, s. 371. -/
def partyRepresentativeDelegatePowers (verifiedHistoricalApplicability : Prop)
    (withinAssignedElectoralDivision : Prop) (sectionNumber : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (withinAssignedElectoralDivision ∧ sectionNumber ∈ ([369, 370, 373, 379] : List Nat))

/-- E-3.2, s. 372. -/
def monetaryContributionPaymentThreshold (verifiedHistoricalApplicability : Prop)
    (qualifyingSignedPaymentOrderOnOwnQuebecAccount : Prop) (amountCents : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (10000 < amountCents → qualifyingSignedPaymentOrderOnOwnQuebecAccount)

/-- E-3.2, s. 373. -/
def contributionReceipt (verifiedHistoricalApplicability : Prop)
    (receivedContribution receiptIssuedByAuthorizedPerson : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (receivedContribution → receiptIssuedByAuthorizedPerson)

end QuebecLaw.ElectionAct1984.Provisions286To380
