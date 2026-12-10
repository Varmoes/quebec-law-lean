import Std

namespace QuebecLaw.ProvincialElections.Provisions671To760

/-- E-3.3, s. 413. -/
def generalElectionExpenseAuthority (verifiedApplicableVersion : Prop)
    (duringPeriod incursOrAuthorizes officialAgentOrDeputy : Prop) : Prop :=
  verifiedApplicableVersion ∧ (duringPeriod → incursOrAuthorizes → officialAgentOrDeputy)

/-- E-3.3, s. 414. -/
def electionFundPayment (verifiedApplicableVersion : Prop)
    (agentOrDeputy paysElectionExpense fromElectionFund : Prop) : Prop :=
  verifiedApplicableVersion ∧ (agentOrDeputy → paysElectionExpense → fromElectionFund)

/-- E-3.3, s. 415. -/
def electoralUseOfCoveredGoods (verifiedApplicableVersion : Prop)
    (duringElectionPeriod goodsOrServicesHaveElectionCost authorizedAgentUse : Prop) : Prop :=
  verifiedApplicableVersion ∧ (duringElectionPeriod → goodsOrServicesHaveElectionCost → authorizedAgentUse)

/-- E-3.3, s. 416. -/
def ordersForElectionExpenses (verifiedApplicableVersion : Prop)
    (acceptsOrExecutes authorizedByAgentDeputyOrRecognizedAgency : Prop) : Prop :=
  verifiedApplicableVersion ∧ (acceptsOrExecutes → authorizedByAgentDeputyOrRecognizedAgency)

/-- E-3.3, s. 417. -/
def ordinaryPriceForElectionGoods (verifiedApplicableVersion : Prop)
    (coveredGoodsOrServices lawfulVolunteerException normalPrice acceptsPayment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredGoodsOrServices → ¬ lawfulVolunteerException → normalPrice ∧ acceptsPayment)

/-- E-3.3, s. 419. -/
def generalElectionPrenominationExpenses (verifiedApplicableVersion : Prop)
    (generalElection qualifiedPartyActor noCandidateFiled deadlineNotExpired : Prop) : Prop :=
  verifiedApplicableVersion ∧ (generalElection ∧ qualifiedPartyActor ∧ noCandidateFiled ∧ deadlineNotExpired)

/-- E-3.3, s. 420. -/
def byelectionPrenominationExpenses (verifiedApplicableVersion : Prop)
    (byelection properOfficialRepresentative noCandidateFiled deadlineNotExpired : Prop) : Prop :=
  verifiedApplicableVersion ∧ (byelection ∧ properOfficialRepresentative ∧ noCandidateFiled ∧ deadlineNotExpired)

/-- E-3.3, s. 421. -/
def printedCampaignAttribution (verifiedApplicableVersion : Prop)
    (electoralMaterial printerOrManufacturerNamed agentOrDeputyTitleListed : Prop) : Prop :=
  verifiedApplicableVersion ∧ (electoralMaterial → printerOrManufacturerNamed ∧ agentOrDeputyTitleListed)

/-- E-3.3, s. 421.1. -/
def privateIntervenorCampaignAttribution (verifiedApplicableVersion : Prop)
    (requiresIntervenorIdentification authorizationNumberShown onlyQualifyingAgentTitleAsProducer : Prop) (expenseCents : Nat) : Prop :=
  verifiedApplicableVersion ∧ ((requiresIntervenorIdentification → authorizationNumberShown) ∧ (30000 < expenseCents → onlyQualifyingAgentTitleAsProducer))

/-- E-3.3, s. 422. -/
def jointRegionalPublicityAttribution (verifiedApplicableVersion : Prop)
    (jointPublicityForSameRegion allAgentTitlesOrConsentedPartyTitle printerNamedIfApplicable : Prop) : Prop :=
  verifiedApplicableVersion ∧ (jointPublicityForSameRegion → allAgentTitlesOrConsentedPartyTitle ∧ printerNamedIfApplicable)

/-- E-3.3, s. 422.1. -/
def jointPartyPublicityAuthorization (verifiedApplicableVersion : Prop)
    (authorizedInWriting : Prop) (amountCents authorizedCents candidateLimitCents : Nat) : Prop :=
  verifiedApplicableVersion ∧ (authorizedInWriting ∧ amountCents ≤ authorizedCents ∧ 100 * amountCents ≤ 30 * candidateLimitCents)

/-- E-3.3, s. 423. -/
def equitableFreeElectionMedia (verifiedApplicableVersion : Prop)
    (duringElectionPeriod freeMedia equitableToEligibleClass : Prop) : Prop :=
  verifiedApplicableVersion ∧ (duringElectionPeriod ∧ freeMedia ∧ equitableToEligibleClass)

/-- E-3.3, s. 424. -/
def itemizeElectionExpenseVoucher (verifiedApplicableVersion : Prop)
    (itemizedInvoice : Prop) (expenseCents : Nat) : Prop :=
  verifiedApplicableVersion ∧ (20000 ≤ expenseCents → itemizedInvoice)

/-- E-3.3, s. 425. -/
def timelyElectionExpenseClaim (verifiedApplicableVersion : Prop)
    (presentedToProperRecipient : Prop) (daysAfterVote : Nat) : Prop :=
  verifiedApplicableVersion ∧ (presentedToProperRecipient ∧ daysAfterVote ≤ 60)

/-- E-3.3, s. 426. -/
def electionExpenseCapAtApplicableRate (verifiedApplicableVersion : Prop)
    (electors applicableCentsPerElector expensesCents : Nat) : Prop :=
  verifiedApplicableVersion ∧ (expensesCents ≤ electors * applicableCentsPerElector)

/-- E-3.3, s. 427. -/
def expenseElectorCount (verifiedApplicableVersion : Prop)
    (orderListCount revisedListCount statutoryCount : Nat) : Prop :=
  verifiedApplicableVersion ∧ (statutoryCount = max orderListCount revisedListCount)

/-- E-3.3, s. 428. -/
def partyAgentByElectionExpenseRestriction (verifiedApplicableVersion : Prop)
    (partyAgent incurredDuringByelection : Prop) : Prop :=
  verifiedApplicableVersion ∧ (partyAgent → ¬ incurredDuringByelection)

/-- E-3.3, s. 429. -/
def initialElectionAdvertRestriction (verifiedApplicableVersion : Prop)
    (coveredPublicity approvedSelectionMeetingNotice chiefElectoralOfficer fixedDateGeneralElection : Prop) (daysAfterOrder : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredPublicity ∧ 1 ≤ daysAfterOrder ∧ daysAfterOrder ≤ 7 ∧ ¬ approvedSelectionMeetingNotice ∧ ¬ chiefElectoralOfficer ∧ ¬ fixedDateGeneralElection)

/-- E-3.3, s. 429.1. -/
def electionDayAdvertRestriction (verifiedApplicableVersion : Prop)
    (pollingDay coveredElectionPublicity chiefElectoralOfficer : Prop) : Prop :=
  verifiedApplicableVersion ∧ (pollingDay ∧ coveredElectionPublicity ∧ ¬ chiefElectoralOfficer)

/-- E-3.3, s. 430. -/
def publicServiceExpenseExclusion (verifiedApplicableVersion : Prop)
    (publicServiceRendered subjectToPublicServiceActRestriction : Prop) : Prop :=
  verifiedApplicableVersion ∧ (publicServiceRendered ∧ ¬ subjectToPublicServiceActRestriction)

/-- E-3.3, s. 431. -/
def officeStaffServicesExcluded (verifiedApplicableVersion : Prop)
    (qualifyingExecutiveOrAssemblyStaffService : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingExecutiveOrAssemblyStaffService)

/-- E-3.3, s. 432. -/
def candidateExpenseReturnTimeliness (verifiedApplicableVersion : Prop)
    (coversCandidate filedReturnOrSignedNilLetter : Prop) (daysAfterPolling : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coversCandidate → filedReturnOrSignedNilLetter ∧ daysAfterPolling ≤ 120)

/-- E-3.3, s. 432.1. -/
def candidateExpenseReturnDeclarations (verifiedApplicableVersion : Prop)
    (candidateSigned candidateDeclaration agentDeclaration : Prop) : Prop :=
  verifiedApplicableVersion ∧ (candidateSigned ∧ candidateDeclaration ∧ agentDeclaration)

/-- E-3.3, s. 434. -/
def authorizedPartyExpenseReturn (verifiedApplicableVersion : Prop)
    (filedWithChiefElectoralOfficer prescribedFormAndDocuments : Prop) (daysAfterPolling : Nat) : Prop :=
  verifiedApplicableVersion ∧ (filedWithChiefElectoralOfficer ∧ prescribedFormAndDocuments ∧ daysAfterPolling ≤ 150)

/-- E-3.3, s. 434.1. -/
def partyExpenseReturnDeclarations (verifiedApplicableVersion : Prop)
    (leaderSigned leaderDeclaration officialAgentDeclaration : Prop) : Prop :=
  verifiedApplicableVersion ∧ (leaderSigned ∧ leaderDeclaration ∧ officialAgentDeclaration)

/-- E-3.3, s. 435. -/
def expenseReturnSummaryPublication (verifiedApplicableVersion : Prop)
    (publishedSummary : Prop) (daysAfterFilingDeadline : Nat) : Prop :=
  verifiedApplicableVersion ∧ (publishedSummary ∧ daysAfterFilingDeadline ≤ 90)

/-- E-3.3, s. 436. -/
def electionReturnRetention (verifiedApplicableVersion : Prop)
    (keptReturnsDeclarationsAndVouchers : Prop) (yearsSinceReceipt : Nat) : Prop :=
  verifiedApplicableVersion ∧ (yearsSinceReceipt < 7 → keptReturnsDeclarationsAndVouchers)

/-- E-3.3, s. 437. -/
def electionReturnFundSourceDisclosure (verifiedApplicableVersion : Prop)
    (section432Or434Return indicatesSourceOfSumsInElectionFund : Prop) : Prop :=
  verifiedApplicableVersion ∧ (section432Or434Return → indicatesSourceOfSumsInElectionFund)

/-- E-3.3, s. 438. -/
def missingClaimStatementAndCheque (verifiedApplicableVersion : Prop)
    (itemizedStatement accompaniedByElectionFundChequeToChiefElectoralOfficerForTotal : Prop) : Prop :=
  verifiedApplicableVersion ∧ (itemizedStatement ∧ accompaniedByElectionFundChequeToChiefElectoralOfficerForTotal)

/-- E-3.3, s. 439. -/
def unclaimedElectionFunds (verifiedApplicableVersion : Prop)
    (heldInTrust creditorsFailedTimelyFiling remittedToFinanceMinister : Prop) : Prop :=
  verifiedApplicableVersion ∧ (heldInTrust ∧ (creditorsFailedTimelyFiling → remittedToFinanceMinister))

/-- E-3.3, s. 440. -/
def insufficientTrustFundsForClaim (verifiedApplicableVersion : Prop)
    (timelyClaim fundsInsufficient agentInformedWithoutDelay uncontested extraFundsSentByRepresentative : Prop) : Prop :=
  verifiedApplicableVersion ∧ (timelyClaim → fundsInsufficient → agentInformedWithoutDelay ∧ (uncontested → extraFundsSentByRepresentative))

/-- E-3.3, s. 441. -/
def unelectedIndependentResidualFunds (verifiedApplicableVersion : Prop)
    (unelectedIndependent completedFiling remittedToChiefElectoralOfficer thenRemittedToFinanceMinister : Prop) : Prop :=
  verifiedApplicableVersion ∧ (unelectedIndependent → completedFiling → remittedToChiefElectoralOfficer ∧ thenRemittedToFinanceMinister)

/-- E-3.3, s. 442. -/
def lateExpenseReturnAssemblyDisqualification (verifiedApplicableVersion : Prop)
    (returnAndStatementOutstanding judicialReliefInEffect : Prop) (daysAfterDeadline : Nat) : Prop :=
  verifiedApplicableVersion ∧ (returnAndStatementOutstanding ∧ ¬ judicialReliefInEffect ∧ 10 ≤ daysAfterDeadline)

/-- E-3.3, s. 443. -/
def electionExpenseReturnCorrection (verifiedApplicableVersion : Prop)
    (withinFilingPeriod inadvertentError leaveOfChiefElectoralOfficer : Prop) : Prop :=
  verifiedApplicableVersion ∧ (withinFilingPeriod ∨ (inadvertentError ∧ leaveOfChiefElectoralOfficer))

/-- E-3.3, s. 444. -/
def electionExpenseReturnExtension (verifiedApplicableVersion : Prop)
    (qualifyingCausePreventsPreparationOrDelivery grantedByChiefElectoralOfficer : Prop) (extensionDays : Nat) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingCausePreventsPreparationOrDelivery ∧ grantedByChiefElectoralOfficer ∧ extensionDays ≤ 30)

/-- E-3.3, s. 445. -/
def discloseUndischargedExpenseClaim (verifiedApplicableVersion : Prop)
    (timelyClaim unpaidBeforeFiling listedAsContestedOrInsufficientFunds : Prop) : Prop :=
  verifiedApplicableVersion ∧ (timelyClaim → unpaidBeforeFiling → listedAsContestedOrInsufficientFunds)

/-- E-3.3, s. 446. -/
def priorityContestedExpenseClaim (verifiedApplicableVersion : Prop)
    (agentContests referredByChiefElectoralOfficer heardAndDecidedByPreference : Prop) : Prop :=
  verifiedApplicableVersion ∧ (agentContests → referredByChiefElectoralOfficer → heardAndDecidedByPreference)

/-- E-3.3, s. 447. -/
def automaticExpenseReturnCorrection (verifiedApplicableVersion : Prop)
    (qualifyingPostFilingPayment returnAutomaticallyCorrected : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingPostFilingPayment → returnAutomaticallyCorrected)

/-- E-3.3, s. 448. -/
def expenseApplicationNotice (verifiedApplicableVersion : Prop)
    (eligibleCourt properRecipientsNotified : Prop) (clearDaysNotice : Nat) : Prop :=
  verifiedApplicableVersion ∧ (eligibleCourt ∧ properRecipientsNotified ∧ 3 ≤ clearDaysNotice)

/-- E-3.3, s. 451. -/
def candidateAdvanceCalculation (verifiedApplicableVersion : Prop)
    (eligibleAndNoRenunciation : Prop) (expenseLimit advance : Nat) : Prop :=
  verifiedApplicableVersion ∧ (eligibleAndNoRenunciation ∧ 100 * advance = 35 * expenseLimit)

/-- E-3.3, s. 452. -/
def paymentToAuthorizedIndependent (verifiedApplicableVersion : Prop)
    (authorizedIndependent jointlyToCandidateAndOfficialRepresentative transferToRepresentativeAccount : Prop) : Prop :=
  verifiedApplicableVersion ∧ (authorizedIndependent → jointlyToCandidateAndOfficialRepresentative ∨ transferToRepresentativeAccount)

/-- E-3.3, s. 453. -/
def recoverCandidateAdvanceReportedOverpayment (verifiedApplicableVersion : Prop)
    (registeredClaimSent : Prop) (advance expensesReported claim : Nat) : Prop :=
  verifiedApplicableVersion ∧ (expensesReported < 2 * advance → registeredClaimSent ∧ 2 * claim + expensesReported = 2 * advance)

/-- E-3.3, s. 454. -/
def candidateAuditedReimbursementShortfall (verifiedApplicableVersion : Prop)
    (qualifyingJointPaymentOrRepresentativeAccountTransfer : Prop) (reimbursement advance additionalPayment : Nat) : Prop :=
  verifiedApplicableVersion ∧ (advance < reimbursement → qualifyingJointPaymentOrRepresentativeAccountTransfer ∧ additionalPayment = reimbursement - advance)

/-- E-3.3, s. 455. -/
def candidateAuditedAdvanceRecovery (verifiedApplicableVersion : Prop)
    (registeredClaimSent : Prop) (reimbursement advance daysAfterReceipt : Nat) : Prop :=
  verifiedApplicableVersion ∧ (reimbursement < advance → registeredClaimSent ∧ daysAfterReceipt ≤ 30)

/-- E-3.3, s. 456.1. -/
def authorizedPartyExpenseAdvance (verifiedApplicableVersion : Prop)
    (acceptedAttestation eligibleParty : Prop) (statutoryLimit estimatedExpense advance : Nat) : Prop :=
  verifiedApplicableVersion ∧ (acceptedAttestation ∧ eligibleParty ∧ 100 * advance = 35 * min statutoryLimit estimatedExpense)

/-- E-3.3, s. 457. -/
def candidateReimbursementVoteEligibility (verifiedApplicableVersion : Prop)
    (elected : Prop) (candidateVotes validVotes : Nat) : Prop :=
  verifiedApplicableVersion ∧ (elected ∨ (0 < validVotes ∧ 15 * validVotes ≤ 100 * candidateVotes))

/-- E-3.3, s. 457.1. -/
def partyReimbursementVoteEligibility (verifiedApplicableVersion : Prop)
    (partyVotes validVotes : Nat) : Prop :=
  verifiedApplicableVersion ∧ (0 < validVotes ∧ validVotes ≤ 100 * partyVotes)

/-- E-3.3, s. 457.2. -/
def ordinaryPrivateIntervenorApplicant (verifiedApplicableVersion : Prop)
    (elector qualifyingUnincorporatedGroupWithElectorMajority : Prop) : Prop :=
  verifiedApplicableVersion ∧ (elector ∨ qualifyingUnincorporatedGroupWithElectorMajority)

/-- E-3.3, s. 457.3. -/
def electorIntervenorApplication (verifiedApplicableVersion : Prop)
    (detailsAndDeclarationsProvided oath undertakingToComply : Prop) : Prop :=
  verifiedApplicableVersion ∧ (detailsAndDeclarationsProvided ∧ oath ∧ undertakingToComply)

/-- E-3.3, s. 457.4. -/
def groupIntervenorApplication (verifiedApplicableVersion : Prop)
    (submittedByDesignatedElector groupAndRepresentativeDetailsAndDeclarations oath undertaking : Prop) : Prop :=
  verifiedApplicableVersion ∧ (submittedByDesignatedElector ∧ groupAndRepresentativeDetailsAndDeclarations ∧ oath ∧ undertaking)

/-- E-3.3, s. 457.5. -/
def privateIntervenorFilingWindow (verifiedApplicableVersion : Prop)
    (filedAtProperReturningOffice : Prop) (daysBeforePoll : Nat) : Prop :=
  verifiedApplicableVersion ∧ (filedAtProperReturningOffice ∧ 13 ≤ daysBeforePoll ∧ daysBeforePoll ≤ 27)

/-- E-3.3, s. 457.6. -/
def privateIntervenorRejectionSafeguards (verifiedApplicableVersion : Prop)
    (rejecting opportunityForObservationsOrCorrection writtenReasons : Prop) : Prop :=
  verifiedApplicableVersion ∧ (rejecting → opportunityForObservationsOrCorrection ∧ writtenReasons)

/-- E-3.3, s. 457.7. -/
def privateIntervenorApplicationConsultation (verifiedApplicableVersion : Prop)
    (duringPeriod elector grantedApplication atMainOffice protectedDetailsWithheld : Prop) : Prop :=
  verifiedApplicableVersion ∧ (duringPeriod ∧ elector ∧ grantedApplication ∧ atMainOffice ∧ protectedDetailsWithheld)

/-- E-3.3, s. 457.8. -/
def privateIntervenorListTransmission (verifiedApplicableVersion : Prop)
    (sentToStatutoryRecipients requiredFieldsIncluded : Prop) (daysBeforePoll : Nat) : Prop :=
  verifiedApplicableVersion ∧ (sentToStatutoryRecipients ∧ requiredFieldsIncluded ∧ 10 ≤ daysBeforePoll)

/-- E-3.3, s. 457.9. -/
def privateIntervenorSingleAuthorization (verifiedApplicableVersion : Prop)
    (validForElectionPeriodOnly : Prop) (authorizations : Nat) : Prop :=
  verifiedApplicableVersion ∧ (validForElectionPeriodOnly ∧ authorizations ≤ 1)

/-- E-3.3, s. 457.10. -/
def resigningIntervenorRepresentativeReport (verifiedApplicableVersion : Prop)
    (writtenNoticeToLeaderAndReturningOfficer reportWithVouchersToLeader : Prop) (daysAfterResignation : Nat) : Prop :=
  verifiedApplicableVersion ∧ (writtenNoticeToLeaderAndReturningOfficer ∧ reportWithVouchersToLeader ∧ daysAfterResignation ≤ 5)

/-- E-3.3, s. 457.11. -/
def replaceIntervenorRepresentative (verifiedApplicableVersion : Prop)
    (diedResignedDismissedOrUnable leaderAppointedReplacement promptlyNotifiedReturningOfficerInWriting : Prop) : Prop :=
  verifiedApplicableVersion ∧ (diedResignedDismissedOrUnable → leaderAppointedReplacement ∧ promptlyNotifiedReturningOfficerInWriting)

/-- E-3.3, s. 457.12. -/
def intervenorPartyMembershipRestriction (verifiedApplicableVersion : Prop)
    (qualifyingElectorOrRepresentative duringPeriod becomesPartyMember : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingElectorOrRepresentative → duringPeriod → ¬ becomesPartyMember)

/-- E-3.3, s. 457.13. -/
def privateIntervenorExpensePurpose (verifiedApplicableVersion : Prop)
    (relatedToAuthorizedPurpose directlyPromotesOrOpposesCandidateOrParty : Prop) : Prop :=
  verifiedApplicableVersion ∧ (relatedToAuthorizedPurpose ∧ ¬ directlyPromotesOrOpposesCandidateOrParty)

/-- E-3.3, s. 457.14. -/
def intervenorIndependentExpenses (verifiedApplicableVersion : Prop)
    (jointExpense agreementCollusionOrAssociation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (¬ jointExpense ∧ ¬ agreementCollusionOrAssociation)

/-- E-3.3, s. 457.15. -/
def privateIntervenorExpensePayment (verifiedApplicableVersion : Prop)
    (fromPermittedElectorFunds qualifyingQuebecAccount prescribedSignedPayment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (fromPermittedElectorFunds ∧ qualifyingQuebecAccount ∧ prescribedSignedPayment)

/-- E-3.3, s. 457.16. -/
def intervenorGroupExpenseAuthority (verifiedApplicableVersion : Prop)
    (groupExpense incurredByRepresentative compliedWithSections45713Through45715 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (groupExpense → incurredByRepresentative ∧ compliedWithSections45713Through45715)

/-- E-3.3, s. 457.17. -/
def intervenorItemizedInvoice (verifiedApplicableVersion : Prop)
    (itemizedInvoice : Prop) (amountCents : Nat) : Prop :=
  verifiedApplicableVersion ∧ (2500 ≤ amountCents → itemizedInvoice)

/-- E-3.3, s. 457.18. -/
def intervenorExpenseReport (verifiedApplicableVersion : Prop)
    (filedWithChiefElectoralOfficer prescribedReportVouchersAndDeclaration : Prop) (daysAfterPoll : Nat) : Prop :=
  verifiedApplicableVersion ∧ (filedWithChiefElectoralOfficer ∧ prescribedReportVouchersAndDeclaration ∧ daysAfterPoll ≤ 30)

/-- E-3.3, s. 457.19. -/
def intervenorReportIncorporation (verifiedApplicableVersion : Prop)
    (sectionNumber : Nat) : Prop :=
  verifiedApplicableVersion ∧ (sectionNumber = 435 ∨ sectionNumber = 436 ∨ sectionNumber = 444)

/-- E-3.3, s. 457.20. -/
def privateIntervenorWithdrawalDecision (verifiedApplicableVersion : Prop)
    (qualifyingGround found opportunityForObservationsOrCorrections writtenReasons : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingGround ∧ found ∧ opportunityForObservationsOrCorrections ∧ writtenReasons)

/-- E-3.3, s. 457.21. -/
def privateIntervenorChallenge (verifiedApplicableVersion : Prop)
    (rejectedOrWithdrawn courtOfQuebec priorServiceOnProperOfficer : Prop) : Prop :=
  verifiedApplicableVersion ∧ (rejectedOrWithdrawn ∧ courtOfQuebec ∧ priorServiceOnProperOfficer)

/-- E-3.3, s. 458. -/
def provincialElectionContestation (verifiedApplicableVersion : Prop)
    (qualifiedDivisionElectorOrCandidate irregularOrCorruptPracticeGround : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifiedDivisionElectorOrCandidate ∧ irregularOrCorruptPracticeGround)

/-- E-3.3, s. 459. -/
def provincialElectionContestationForum (verifiedApplicableVersion : Prop)
    (applicationToCourtOfQuebec territorialDistrictOverlapsDivision : Prop) : Prop :=
  verifiedApplicableVersion ∧ (applicationToCourtOfQuebec ∧ territorialDistrictOverlapsDivision)

/-- E-3.3, s. 460. -/
def ordinaryProvincialContestationTimeliness (verifiedApplicableVersion : Prop)
    (applicableOrdinaryTrigger : Prop) (daysAfterTrigger : Nat) : Prop :=
  verifiedApplicableVersion ∧ (applicableOrdinaryTrigger ∧ daysAfterTrigger ≤ 30)

/-- E-3.3, s. 461. -/
def provincialContestationContentsAndParties (verifiedApplicableVersion : Prop)
    (factsStated supportingAffidavit chiefElectoralOfficerAndReturningOfficerJoined : Prop) : Prop :=
  verifiedApplicableVersion ∧ (factsStated ∧ supportingAffidavit ∧ chiefElectoralOfficerAndReturningOfficerJoined)

/-- E-3.3, s. 462. -/
def provincialContestationPanel (verifiedApplicableVersion : Prop)
    (heardByThree judgesAgreeingToJudgment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (heardByThree ∧ judgesAgreeingToJudgment)

/-- E-3.3, s. 463. -/
def provincialContestationService (verifiedApplicableVersion : Prop)
    (applicationServed onAllParties : Prop) (clearDaysBeforePresentation : Nat) : Prop :=
  verifiedApplicableVersion ∧ (applicationServed ∧ onAllParties ∧ 10 ≤ clearDaysBeforePresentation)

/-- E-3.3, s. 464. -/
def provincialContestationProcedure (verifiedApplicableVersion : Prop)
    (contentiousProcedure priorityHearingAndDecision : Prop) : Prop :=
  verifiedApplicableVersion ∧ (contentiousProcedure ∧ priorityHearingAndDecision)

/-- E-3.3, s. 465. -/
def provincialContestationEvidence (verifiedApplicableVersion : Prop)
    (appliesCivilEvidenceRules : Prop) : Prop :=
  verifiedApplicableVersion ∧ (appliesCivilEvidenceRules)

/-- E-3.3, s. 466. -/
def provincialContestationContinues (verifiedApplicableVersion : Prop)
    (coveredVacancyOrLegislativeEvent interruptionSolelyOnThatGround : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredVacancyOrLegislativeEvent → ¬ interruptionSolelyOnThatGround)

/-- E-3.3, s. 467. -/
def provincialContestationFindings (verifiedApplicableVersion : Prop)
    (determinedWhetherVoid determinedWhetherMemberDulyElected determinedWhetherOtherCandidateElectedAndIdentified : Prop) : Prop :=
  verifiedApplicableVersion ∧ (determinedWhetherVoid ∧ determinedWhetherMemberDulyElected ∧ determinedWhetherOtherCandidateElectedAndIdentified)

/-- E-3.3, s. 468. -/
def provincialCorruptPracticeVoidElection (verifiedApplicableVersion : Prop)
    (elected candidateUsedOrConsented agentOrRepresentativeOrMandataryUsed minorAndCouldNotAffectResult reasonablePrecautions : Prop) : Prop :=
  verifiedApplicableVersion ∧ elected ∧
    (candidateUsedOrConsented ∨ (agentOrRepresentativeOrMandataryUsed ∧ ¬ (minorAndCouldNotAffectResult ∧ reasonablePrecautions)))

/-- E-3.3, s. 469. -/
def provincialOffenceVoteDeduction (verifiedApplicableVersion : Prop)
    (offenceUnder557Or558Proved : Prop) (apparentVotes affectedVotes remainingVotes : Nat) : Prop :=
  verifiedApplicableVersion ∧ (offenceUnder557Or558Proved → affectedVotes ≤ apparentVotes ∧ remainingVotes = apparentVotes - affectedVotes)

/-- E-3.3, s. 470. -/
def noNullityForImmaterialNoncorruptOffence (verifiedApplicableVersion : Prop)
    (offenceNotCorruptPractice noPossibleChangeOrSignificantEffectFound : Prop) : Prop :=
  verifiedApplicableVersion ∧ (offenceNotCorruptPractice ∧ noPossibleChangeOrSignificantEffectFound)

/-- E-3.3, s. 471. -/
def noNullityForImmaterialPollDefect (verifiedApplicableVersion : Prop)
    (formalityOrOfficerDefect principlesObserved didNotAffectResult : Prop) : Prop :=
  verifiedApplicableVersion ∧ (formalityOrOfficerDefect ∧ principlesObserved ∧ didNotAffectResult)

/-- E-3.3, s. 472. -/
def noNullityForImmaterialDeadlineDefect (verifiedApplicableVersion : Prop)
    (timeLimitNotObserved noEffectOnResult : Prop) : Prop :=
  verifiedApplicableVersion ∧ (timeLimitNotObserved ∧ noEffectOnResult)

/-- E-3.3, s. 473. -/
def noNullityForNominationSignatoryDefect (verifiedApplicableVersion : Prop)
    (declaredVoidSolelyForNonElectorOrNonDomiciledSupporter : Prop) : Prop :=
  verifiedApplicableVersion ∧ (¬ declaredVoidSolelyForNonElectorOrNonDomiciledSupporter)

/-- E-3.3, s. 474. -/
def contestationCorruptPracticeDisqualification (verifiedApplicableVersion : Prop)
    (convictedOfCorruptPracticeUnderTitle disqualifiedUnder568 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (convictedOfCorruptPracticeUnderTitle → disqualifiedUnder568)

/-- E-3.3, s. 475. -/
def appealFinalProvincialContestation (verifiedApplicableVersion : Prop)
    (finalJudgment appealedToCourtOfAppeal : Prop) (daysAfterJudgment : Nat) : Prop :=
  verifiedApplicableVersion ∧ (finalJudgment ∧ appealedToCourtOfAppeal ∧ daysAfterJudgment ≤ 15)

end QuebecLaw.ProvincialElections.Provisions671To760
