import Std

namespace QuebecLaw.SchoolElections.Provisions271To360

/-- E-2.3, s. 171. -/
def staffPartisanWorkRestriction (verifiedApplicableVersion : Prop)
    (employee worksPartisanCampaignForCentreSeat : Prop) : Prop :=
  verifiedApplicableVersion ∧ (employee → ¬ worksPartisanCampaignForCentreSeat)

/-- E-2.3, s. 172. -/
def excludedPartisanActivity (verifiedApplicableVersion : Prop)
    (attendsRecognizedTicketMeeting contributes signsNominationOrAuthorizationApplication : Prop) : Prop :=
  verifiedApplicableVersion ∧ (attendsRecognizedTicketMeeting ∨ contributes ∨ signsNominationOrAuthorizationApplication)

/-- E-2.3, s. 173. -/
def candidateElectionChallenge (verifiedApplicableVersion : Prop)
    (candidate fiveElectors irregularElectionOrDeclaration corruptPracticeCausingNullity : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((candidate ∨ fiveElectors) ∧ (irregularElectionOrDeclaration ∨ corruptPracticeCausingNullity))

/-- E-2.3, s. 175. -/
def electionChallengeVenue (verifiedApplicableVersion : Prop)
    (applicationToSuperiorCourt districtOverlapsCentreTerritory : Prop) : Prop :=
  verifiedApplicableVersion ∧ (applicationToSuperiorCourt ∧ districtOverlapsCentreTerritory)

/-- E-2.3, s. 176. -/
def challengePresentationDeadline (verifiedApplicableVersion : Prop)
    (presented : Prop) (daysAfterDeclaration : Nat) : Prop :=
  verifiedApplicableVersion ∧ (presented ∧ daysAfterDeclaration ≤ 30)

/-- E-2.3, s. 177. -/
def returningOfficerParty (verifiedApplicableVersion : Prop)
    (returningOfficerMadeParty : Prop) : Prop :=
  verifiedApplicableVersion ∧ (returningOfficerMadeParty)

/-- E-2.3, s. 178. -/
def challengeSummons (verifiedApplicableVersion : Prop)
    (applicationUnder175Served : Prop) : Prop :=
  verifiedApplicableVersion ∧ (applicationUnder175Served)

/-- E-2.3, s. 179. -/
def priorityChallengeProcedure (verifiedApplicableVersion : Prop)
    (contentiousProcedure followedPriorityHearingAndDecision : Prop) : Prop :=
  verifiedApplicableVersion ∧ (contentiousProcedure ∧ followedPriorityHearingAndDecision)

/-- E-2.3, s. 180. -/
def challengeProofRules (verifiedApplicableVersion : Prop)
    (civilRulesOfProofApply : Prop) : Prop :=
  verifiedApplicableVersion ∧ (civilRulesOfProofApply)

/-- E-2.3, s. 181. -/
def electionChallengeContinues (verifiedApplicableVersion : Prop)
    (seatAbandonedOrDisqualifyingOfficeAccepted applicationOrHearingBlockedSolelyOnThatBasis : Prop) : Prop :=
  verifiedApplicableVersion ∧ (seatAbandonedOrDisqualifyingOfficeAccepted → ¬ applicationOrHearingBlockedSolelyOnThatBasis)

/-- E-2.3, s. 182. -/
def electoralCourtDetermination (verifiedApplicableVersion : Prop)
    (determinedWhetherNull determinedWhetherIncumbentDulyElected determinedWhetherAnotherElectedAndIdentifiedIfSo : Prop) : Prop :=
  verifiedApplicableVersion ∧ (determinedWhetherNull ∧ determinedWhetherIncumbentDulyElected ∧ determinedWhetherAnotherElectedAndIdentifiedIfSo)

/-- E-2.3, s. 183. -/
def corruptPracticeNullity (verifiedApplicableVersion : Prop)
    (elected candidateCommittedOrKnowinglyConsented candidateRepresentativeCommitted minorAndCouldNotAffectResult goodFaithReasonablePrecautions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (elected ∧ (candidateCommittedOrKnowinglyConsented ∨ (candidateRepresentativeCommitted ∧ ¬ (minorAndCouldNotAffectResult ∧ goodFaithReasonablePrecautions))))

/-- E-2.3, s. 184. -/
def voteDeduction (verifiedApplicableVersion : Prop)
    (offenceUnder217Or219Established : Prop) (apparentVotes affectedVoters netVotes : Nat) : Prop :=
  verifiedApplicableVersion ∧ (offenceUnder217Or219Established → affectedVoters ≤ apparentVotes ∧ netVotes = apparentVotes - affectedVoters)

/-- E-2.3, s. 185. -/
def minorNoncorruptOffenceBar (verifiedApplicableVersion : Prop)
    (noncorruptOffence courtConcludesNoPossibleChangeOrSignificantEffect : Prop) : Prop :=
  verifiedApplicableVersion ∧ (noncorruptOffence ∧ courtConcludesNoPossibleChangeOrSignificantEffect)

/-- E-2.3, s. 186. -/
def pollDefectNullityBar (verifiedApplicableVersion : Prop)
    (coveredFormalityFailureOrOfficerDisqualification principlesFollowed noEffectOnOutcome : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredFormalityFailureOrOfficerDisqualification ∧ principlesFollowed ∧ noEffectOnOutcome)

/-- E-2.3, s. 187. -/
def lateProcedureNullityBar (verifiedApplicableVersion : Prop)
    (timeLimitBreach noEffectOnOutcome : Prop) : Prop :=
  verifiedApplicableVersion ∧ (timeLimitBreach ∧ noEffectOnOutcome)

/-- E-2.3, s. 188. -/
def nominationSignatoryNullityBar (verifiedApplicableVersion : Prop)
    (invalidatedSolelyForNonElectorSignatory : Prop) : Prop :=
  verifiedApplicableVersion ∧ (¬ invalidatedSolelyForNonElectorSignatory)

/-- E-2.3, s. 189. -/
def superiorCourtDecisionNoAppeal (verifiedApplicableVersion : Prop)
    (appealLiesFromDecision : Prop) : Prop :=
  verifiedApplicableVersion ∧ (¬ appealLiesFromDecision)

/-- E-2.3, s. 190. -/
def annulmentWithoutReplacement (verifiedApplicableVersion : Prop)
    (annulled noReplacementDeclared newElectionOrdered nominationAndPollDatesSet : Prop) : Prop :=
  verifiedApplicableVersion ∧ (annulled → noReplacementDeclared → newElectionOrdered ∧ nominationAndPollDatesSet)

/-- E-2.3, s. 191. -/
def boardTermEndByDirectEvent (verifiedApplicableVersion : Prop)
    (died resigned oathNotMade : Prop) : Prop :=
  verifiedApplicableVersion ∧ (died ∨ resigned ∨ oathNotMade)

/-- E-2.3, s. 192. -/
def boardResignationEffectiveDate (verifiedApplicableVersion : Prop)
    (signedWritingTransmittedToSecretary : Prop) (transmittedDate endDate : Nat) (laterSpecifiedDate : Option Nat) : Prop :=
  verifiedApplicableVersion ∧ (signedWritingTransmittedToSecretary ∧ endDate = laterSpecifiedDate.getD transmittedDate ∧ transmittedDate ≤ endDate)

/-- E-2.3, s. 193. -/
def absenceTerminationDefault (verifiedApplicableVersion : Prop)
    (attendedFollowingSitting graceOrExceptionApplies : Prop) (missedConsecutiveRegularSittings : Nat) : Prop :=
  verifiedApplicableVersion ∧ (3 ≤ missedConsecutiveRegularSittings ∧ ¬ attendedFollowingSitting ∧ ¬ graceOrExceptionApplies)

/-- E-2.3, s. 194. -/
def judgmentEndsBoardTerm (verifiedApplicableVersion : Prop)
    (ineligibilityOrDisqualificationJudgment finalAndBinding : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ineligibilityOrDisqualificationJudgment ∧ finalAndBinding)

/-- E-2.3, s. 195. -/
def positionBasedDisqualification (verifiedApplicableVersion : Prop)
    (tookCoveredOfficeUnder21 : Prop) (startedOffice endedBoardTerm : Nat) : Prop :=
  verifiedApplicableVersion ∧ (tookCoveredOfficeUnder21 ∧ endedBoardTerm = startedOffice)

/-- E-2.3, s. 196. -/
def finalConvictionEndsTerm (verifiedApplicableVersion : Prop)
    (convictedOfDisqualifyingOffence judgmentFinal : Prop) : Prop :=
  verifiedApplicableVersion ∧ (convictedOfDisqualifyingOffence ∧ judgmentFinal)

/-- E-2.3, s. 197. -/
def finalAnnulmentOrOusterEndsTerm (verifiedApplicableVersion : Prop)
    (judgmentAnnulledOrOusted finalAndBinding : Prop) : Prop :=
  verifiedApplicableVersion ∧ (judgmentAnnulledOrOusted ∧ finalAndBinding)

/-- E-2.3, s. 198. -/
def secretaryVacancyNotice (verifiedApplicableVersion : Prop)
    (ascertainedFactUnder191Through197 notifiedBoardAtNextSitting : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ascertainedFactUnder191Through197 → notifiedBoardAtNextSitting)

/-- E-2.3, s. 199. -/
def mandatoryVacancyAppointment (verifiedApplicableVersion : Prop)
    (electedSeatVacancy afterParentsCommitteeConsultation qualifiedAppointee : Prop) (monthsBeforeNextPoll daysFromVacancy : Nat) : Prop :=
  verifiedApplicableVersion ∧ (electedSeatVacancy → 4 < monthsBeforeNextPoll → monthsBeforeNextPoll ≤ 12 → afterParentsCommitteeConsultation ∧ qualifiedAppointee ∧ daysFromVacancy ≤ 30)

/-- E-2.3, s. 200. -/
def vacancyByElection (verifiedApplicableVersion : Prop)
    (electedSeatVacancy setSundayWithinFourMonths : Prop) (monthsBeforeNextPoll daysToSetDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (electedSeatVacancy → 12 < monthsBeforeNextPoll → setSundayWithinFourMonths ∧ daysToSetDate ≤ 30)

/-- E-2.3, s. 200.2. -/
def lackOfQuorumNotice (verifiedApplicableVersion : Prop)
    (vacanciesCauseLossOfQuorum directorGeneralNotifiesMinisterInWriting : Prop) : Prop :=
  verifiedApplicableVersion ∧ (vacanciesCauseLossOfQuorum → directorGeneralNotifiesMinisterInWriting)

/-- E-2.3, s. 201. -/
def candidateUnpaidLeave (verifiedApplicableVersion : Prop)
    (employeeCandidate requestsInWriting unpaidLeaveGranted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (employeeCandidate → requestsInWriting → unpaidLeaveGranted)

/-- E-2.3, s. 202. -/
def candidateLeaveDates (verifiedApplicableVersion : Prop)
    (candidateDate requestedStart declarationOfElection startDate endDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (startDate = max candidateDate requestedStart ∧ endDate = declarationOfElection)

/-- E-2.3, s. 203. -/
def officerUnpaidLeave (verifiedApplicableVersion : Prop)
    (employeeElectionOfficer requestsInWriting unpaidLeaveGranted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (employeeElectionOfficer → requestsInWriting → unpaidLeaveGranted)

/-- E-2.3, s. 203.1. -/
def electedMemberUnpaidLeave (verifiedApplicableVersion : Prop)
    (employeeDeclaredElected requestsInWriting withinLongerOfSixYearsOrTwoTerms unpaidLeaveGranted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (employeeDeclaredElected → requestsInWriting → withinLongerOfSixYearsOrTwoTerms → unpaidLeaveGranted)

/-- E-2.3, s. 204. -/
def electionLeaveEmploymentProtection (verifiedApplicableVersion : Prop)
    (adverseActionByReasonOfLeave continuousServicePreserved : Prop) : Prop :=
  verifiedApplicableVersion ∧ (¬ adverseActionByReasonOfLeave ∧ continuousServicePreserved)

/-- E-2.3, s. 205. -/
def employmentLeaveComplaint (verifiedApplicableVersion : Prop)
    (employeeBelievesChapterContravened complaintFiledWithLabourTribunal : Prop) : Prop :=
  verifiedApplicableVersion ∧ (employeeBelievesChapterContravened ∧ complaintFiledWithLabourTribunal)

/-- E-2.3, s. 206. -/
def electionLeaveGrievance (verifiedApplicableVersion : Prop)
    (coveredEmployeeOrCertifiedAssociation invokedGrievance simultaneousTribunalComplaint : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredEmployeeOrCertifiedAssociation ∧ invokedGrievance ∧ ¬ simultaneousTribunalComplaint)

/-- E-2.3, s. 206.1. -/
def financingElectionPeriod (verifiedApplicableVersion : Prop)
    (daysBeforePollingDay : Nat) (pollsAlreadyClosed : Prop) : Prop :=
  verifiedApplicableVersion ∧ (daysBeforePollingDay ≤ 44 ∧ ¬ pollsAlreadyClosed)

/-- E-2.3, s. 206.2. -/
def officerFinancingStudyAuthority (verifiedApplicableVersion : Prop)
    (chiefElectoralOfficer financingOrElectionExpensesStudy : Prop) : Prop :=
  verifiedApplicableVersion ∧ (chiefElectoralOfficer ∧ financingOrElectionExpensesStudy)

/-- E-2.3, s. 206.3. -/
def candidateFinancialInformationDeadline (verifiedApplicableVersion : Prop)
    (requiredInformationRequested provided : Prop) (daysAfterRequest : Nat) : Prop :=
  verifiedApplicableVersion ∧ (requiredInformationRequested → provided ∧ daysAfterRequest ≤ 30)

/-- E-2.3, s. 206.4. -/
def returningOfficerSubdelegation (verifiedApplicableVersion : Prop)
    (authorizationPowerDelegated recipientCentreEmployee inWriting chiefElectoralOfficerAdvised : Prop) : Prop :=
  verifiedApplicableVersion ∧ (authorizationPowerDelegated ∧ recipientCentreEmployee ∧ inWriting ∧ chiefElectoralOfficerAdvised)

/-- E-2.3, s. 206.5. -/
def centreDirectorFinancingAuthority (verifiedApplicableVersion : Prop)
    (carryingOutFinancingChapter underChiefElectoralOfficer : Prop) : Prop :=
  verifiedApplicableVersion ∧ (carryingOutFinancingChapter → underChiefElectoralOfficer)

/-- E-2.3, s. 206.6. -/
def candidateFinancingAuthorizationRequirement (verifiedApplicableVersion : Prop)
    (solicitsCollectsIncursOrBorrows authorized : Prop) : Prop :=
  verifiedApplicableVersion ∧ (solicitsCollectsIncursOrBorrows → authorized)

/-- E-2.3, s. 206.7. -/
def candidateAuthorizationApplication (verifiedApplicableVersion : Prop)
    (written containsRequiredInformation beforeNomination : Prop) (supportingElectors : Nat) : Prop :=
  verifiedApplicableVersion ∧ (written ∧ containsRequiredInformation ∧ (beforeNomination → 10 ≤ supportingElectors))

/-- E-2.3, s. 206.8. -/
def candidatePostPollContributionPurpose (verifiedApplicableVersion : Prop)
    (postPollOrEarlyWithdrawalOrDeclaration contributionsForEligibleExpenseDebt : Prop) : Prop :=
  verifiedApplicableVersion ∧ (postPollOrEarlyWithdrawalOrDeclaration → contributionsForEligibleExpenseDebt)

/-- E-2.3, s. 206.9. -/
def authorizationExpiryExtension (verifiedApplicableVersion : Prop)
    (elected candidateDebtOutstandingByAugust2FollowingElection : Prop) : Prop :=
  verifiedApplicableVersion ∧ (elected ∧ candidateDebtOutstandingByAugust2FollowingElection)

/-- E-2.3, s. 206.10. -/
def candidateRequestedWithdrawal (verifiedApplicableVersion : Prop)
    (writtenRequest closingReportsProvided electionDebtsPaid : Prop) : Prop :=
  verifiedApplicableVersion ∧ (writtenRequest ∧ closingReportsProvided ∧ electionDebtsPaid)

/-- E-2.3, s. 206.11. -/
def mandatoryWithdrawal (verifiedApplicableVersion : Prop)
    (candidateDied prospectiveCandidateMissedNominationDeadline withdrawn : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((candidateDied ∨ prospectiveCandidateMissedNominationDeadline) → withdrawn)

/-- E-2.3, s. 206.12. -/
def withdrawalAssetsRemittance (verifiedApplicableVersion : Prop)
    (authorizationWithdrawn holderRemitsToChiefElectoralOfficer : Prop) (daysAfterWithdrawalNotice : Nat) : Prop :=
  verifiedApplicableVersion ∧ (authorizationWithdrawn → holderRemitsToChiefElectoralOfficer ∧ daysAfterWithdrawalNotice ≤ 10)

/-- E-2.3, s. 206.13. -/
def withdrawalReports (verifiedApplicableVersion : Prop)
    (authorizationWithdrawn financialReportsSent creditorListSent : Prop) (daysAfterWithdrawal : Nat) : Prop :=
  verifiedApplicableVersion ∧ (authorizationWithdrawn → financialReportsSent ∧ creditorListSent ∧ daysAfterWithdrawal ≤ 60)

/-- E-2.3, s. 206.14. -/
def authorizationLiquidation (verifiedApplicableVersion : Prop)
    (assetsLiquidated debtsPaidProRataFromAvailableProceeds : Prop) : Prop :=
  verifiedApplicableVersion ∧ (assetsLiquidated ∧ debtsPaidProRataFromAvailableProceeds)

/-- E-2.3, s. 206.15. -/
def discretionaryAuthorizationHearing (verifiedApplicableVersion : Prop)
    (intendedRefusalOrWithdrawal mandatoryOrRequestedWithdrawal reasonsGiven hearingOpportunity : Prop) : Prop :=
  verifiedApplicableVersion ∧ (intendedRefusalOrWithdrawal → ¬ mandatoryOrRequestedWithdrawal → reasonsGiven ∧ hearingOpportunity)

/-- E-2.3, s. 206.16. -/
def authorizationPublication (verifiedApplicableVersion : Prop)
    (grantOrWithdrawal : Prop) (publiclyAvailable directorGeneralNotified newspaperNotice : Prop) : Prop :=
  verifiedApplicableVersion ∧ (grantOrWithdrawal → publiclyAvailable ∧ directorGeneralNotified ∧ newspaperNotice)

/-- E-2.3, s. 206.17. -/
def discountedGoodsContribution (verifiedApplicableVersion : Prop)
    (providedToAuthorizedCandidateForElection : Prop) (marketValue price contributionAmount : Nat) : Prop :=
  verifiedApplicableVersion ∧ (providedToAuthorizedCandidateForElection ∧ price < marketValue ∧ contributionAmount = marketValue - price)

/-- E-2.3, s. 206.18. -/
def entranceFeeContributionExclusion (verifiedApplicableVersion : Prop)
    (candidateChoosesExclusion appliedEqually oneAdmissionPerPerson : Prop) (feeCents totalFees totalContributions : Nat) : Prop :=
  verifiedApplicableVersion ∧ (candidateChoosesExclusion ∧ appliedEqually ∧ oneAdmissionPerPerson ∧ feeCents ≤ 6000 ∧ 100 * totalFees ≤ 3 * totalContributions)

/-- E-2.3, s. 206.19. -/
def territorialContributionEligibility (verifiedApplicableVersion : Prop)
    (centreElector candidateAuthorizedInSameCentre : Prop) : Prop :=
  verifiedApplicableVersion ∧ (centreElector ∧ candidateAuthorizedInSameCentre)

/-- E-2.3, s. 206.20. -/
def electorOwnPropertyContribution (verifiedApplicableVersion : Prop)
    (byElector fromOwnProperty voluntary compensationOrConsideration reimbursed : Prop) : Prop :=
  verifiedApplicableVersion ∧ (byElector ∧ fromOwnProperty ∧ voluntary ∧ ¬ compensationOrConsideration ∧ ¬ reimbursed)

/-- E-2.3, s. 206.21. -/
def ordinaryAndSelfContributionCaps (verifiedApplicableVersion : Prop)
    (ordinaryAnnualCents extraCandidateSelfContributionCents : Nat) (authorizedCandidateElectionYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ordinaryAnnualCents ≤ 30000 ∧ extraCandidateSelfContributionCents ≤ 70000 ∧ (0 < extraCandidateSelfContributionCents → authorizedCandidateElectionYear))

/-- E-2.3, s. 206.22. -/
def contributionCollection (verifiedApplicableVersion : Prop)
    (solicitorIsAuthorizedCandidateOrWrittenDesignee requiredReceiptIssued : Prop) : Prop :=
  verifiedApplicableVersion ∧ (solicitorIsAuthorizedCandidateOrWrittenDesignee ∧ requiredReceiptIssued)

/-- E-2.3, s. 206.23. -/
def largeMonetaryContribution (verifiedApplicableVersion : Prop)
    (qualifyingSignedPaymentOrder : Prop) (amountCents : Nat) : Prop :=
  verifiedApplicableVersion ∧ (10000 ≤ amountCents → qualifyingSignedPaymentOrder)

/-- E-2.3, s. 206.24. -/
def contributionDeemedPaidAndReceived (verifiedApplicableVersion : Prop)
    (cashed : Prop) : Prop :=
  verifiedApplicableVersion ∧ (cashed)

/-- E-2.3, s. 206.25. -/
def contributionDeposit (verifiedApplicableVersion : Prop)
    (obtainedAsAuthorizedCandidate depositedAtQuebecBranch : Prop) : Prop :=
  verifiedApplicableVersion ∧ (obtainedAsAuthorizedCandidate → depositedAtQuebecBranch)

/-- E-2.3, s. 206.26. -/
def improperContributionRemittance (verifiedApplicableVersion : Prop)
    (candidateKnowsContributionContravenesChapter promptlyRemittedToDirectorGeneral paidIntoCentreGeneralFund : Prop) : Prop :=
  verifiedApplicableVersion ∧ (candidateKnowsContributionContravenesChapter → promptlyRemittedToDirectorGeneral ∧ paidIntoCentreGeneralFund)

/-- E-2.3, s. 206.26.0.1. -/
def noticeOfPrescribedImproperContribution (verifiedApplicableVersion : Prop)
    (candidateHoldsImproperContribution prescriptionExpired writtenNotice : Prop) : Prop :=
  verifiedApplicableVersion ∧ (candidateHoldsImproperContribution ∧ prescriptionExpired ∧ writtenNotice)

/-- E-2.3, s. 206.26.1. -/
def eventRevenueExcessRemittance (verifiedApplicableVersion : Prop)
    (remitsExcessToDirectorGeneral : Prop) (fees contributions daysAfterReport : Nat) : Prop :=
  verifiedApplicableVersion ∧ (3 * contributions < 100 * fees → remitsExcessToDirectorGeneral ∧ daysAfterReport ≤ 30)

/-- E-2.3, s. 206.28. -/
def candidateOnlyExpenseAuthority (verifiedApplicableVersion : Prop)
    (incursOrAuthorizesElectionExpense authorizedCandidate : Prop) : Prop :=
  verifiedApplicableVersion ∧ (incursOrAuthorizesElectionExpense → authorizedCandidate)

/-- E-2.3, s. 206.29. -/
def electionLoanDocumentation (verifiedApplicableVersion : Prop)
    (electionLoan requiredWrittenTerms recordedElectorSurety requiredSuretyParticulars : Prop) : Prop :=
  verifiedApplicableVersion ∧ (electionLoan → requiredWrittenTerms ∧ (recordedElectorSurety → requiredSuretyParticulars))

/-- E-2.3, s. 206.30. -/
def electorLoanAndSuretyLimit (verifiedApplicableVersion : Prop)
    (unpaidLoanPrincipalCents outstandingSuretyCents : Nat) : Prop :=
  verifiedApplicableVersion ∧ (unpaidLoanPrincipalCents + outstandingSuretyCents ≤ 1000000)

/-- E-2.3, s. 206.31. -/
def candidateAnnualLoanInterest (verifiedApplicableVersion : Prop)
    (interestDue paidAtLeastAnnually : Prop) : Prop :=
  verifiedApplicableVersion ∧ (interestDue → paidAtLeastAnnually)

/-- E-2.3, s. 206.32. -/
def candidateLoanPaymentSource (verifiedApplicableVersion : Prop)
    (loanUsedForElectoralFundOrElectionExpenses paymentFromLawfullyCollectedSums : Prop) : Prop :=
  verifiedApplicableVersion ∧ (loanUsedForElectoralFundOrElectionExpenses → paymentFromLawfullyCollectedSums)

/-- E-2.3, s. 206.33. -/
def broadenedExpenseDefinitionSections (verifiedApplicableVersion : Prop)
    (statutorySectionSuffix : Nat) : Prop :=
  verifiedApplicableVersion ∧ (statutorySectionSuffix = 35 ∨ (41 ≤ statutorySectionSuffix ∧ statutorySectionSuffix ≤ 44))

/-- E-2.3, s. 206.34. -/
def electionExpenseClassification (verifiedApplicableVersion : Prop)
    (goodsOrServicesUsedDuringElectionPeriod servesListedElectoralPurpose : Prop) : Prop :=
  verifiedApplicableVersion ∧ (goodsOrServicesUsedDuringElectionPeriod ∧ servesListedElectoralPurpose)

/-- E-2.3, s. 206.35. -/
def mixedUseExpenseAllocation (verifiedApplicableVersion : Prop)
    (duringUses priorUses fullCost electionExpense : Nat) : Prop :=
  verifiedApplicableVersion ∧ (0 < duringUses ∧ 0 < priorUses ∧ electionExpense * (priorUses + duringUses) = fullCost * duringUses)

/-- E-2.3, s. 206.36. -/
def publicationExpenseExclusionScope (verifiedApplicableVersion : Prop)
    (coveredPublishedContent meetsStatutoryExclusionRequirements : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredPublishedContent ∧ meetsStatutoryExclusionRequirements)

/-- E-2.3, s. 206.37. -/
def personalCostExpenseExclusion (verifiedApplicableVersion : Prop)
    (reasonableTransportOrPersonalExpense candidateReimbursed includesPublicity : Prop) : Prop :=
  verifiedApplicableVersion ∧ (reasonableTransportOrPersonalExpense ∧ ¬ candidateReimbursed ∧ ¬ includesPublicity)

/-- E-2.3, s. 206.38. -/
def electionPeriodExpenseAuthority (verifiedApplicableVersion : Prop)
    (duringElectionPeriod incursOrAuthorizesElectionExpense authorizedCandidate : Prop) : Prop :=
  verifiedApplicableVersion ∧ (duringElectionPeriod → incursOrAuthorizesElectionExpense → authorizedCandidate)

/-- E-2.3, s. 206.39. -/
def payElectionExpenseFromFund (verifiedApplicableVersion : Prop)
    (candidateElectionExpense paidOutOfFund deemedPaidUnderSection20635 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (candidateElectionExpense → paidOutOfFund ∨ deemedPaidUnderSection20635)

/-- E-2.3, s. 206.40. -/
def electionFundDepositConditions (verifiedApplicableVersion : Prop)
    (lawfullyCollected exclusivelyCandidateOwnContributions depositedInQuebecAccount : Prop) : Prop :=
  verifiedApplicableVersion ∧ (lawfullyCollected ∧ (¬ exclusivelyCandidateOwnContributions → depositedInQuebecAccount))

/-- E-2.3, s. 206.41. -/
def mixedUseGoodsDuringElection (verifiedApplicableVersion : Prop)
    (duringPeriod mixedUseGoodsOrServices usedByAuthorizedCandidate : Prop) : Prop :=
  verifiedApplicableVersion ∧ (duringPeriod → mixedUseGoodsOrServices → usedByAuthorizedCandidate)

/-- E-2.3, s. 206.42. -/
def authorizeExpenseOrders (verifiedApplicableVersion : Prop)
    (acceptsOrExecutesOrder candidateGaveOrAuthorized : Prop) : Prop :=
  verifiedApplicableVersion ∧ (acceptsOrExecutesOrder → candidateGaveOrAuthorized)

/-- E-2.3, s. 206.43. -/
def marketRateForElectionExpenses (verifiedApplicableVersion : Prop)
    (coveredExpenseService voluntaryWorkUnder20618 regularPrice paymentAccepted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredExpenseService → ¬ voluntaryWorkUnder20618 → regularPrice ∧ paymentAccepted)

/-- E-2.3, s. 206.44. -/
def printedElectionAdvertisingDisclosure (verifiedApplicableVersion : Prop)
    (printedElectionCopyObjectMaterial printerOrManufacturerNamed authorizedCandidateNamed : Prop) : Prop :=
  verifiedApplicableVersion ∧ (printedElectionCopyObjectMaterial → printerOrManufacturerNamed ∧ authorizedCandidateNamed)

/-- E-2.3, s. 206.45. -/
def privateIntervenorIdentification (verifiedApplicableVersion : Prop)
    (privateIntervenorOrRepresentativeNamed includesAuthorizationNumber namesOnlyAuthorizedCandidate : Prop) (costCents : Nat) : Prop :=
  verifiedApplicableVersion ∧ ((privateIntervenorOrRepresentativeNamed → includesAuthorizationNumber) ∧ (30000 < costCents → namesOnlyAuthorizedCandidate))

/-- E-2.3, s. 206.46. -/
def equitableFreeElectionMedia (verifiedApplicableVersion : Prop)
    (duringPeriod freeMediaOfferedEquitablyForSameOffice : Prop) : Prop :=
  verifiedApplicableVersion ∧ (duringPeriod ∧ freeMediaOfferedEquitablyForSameOffice)

/-- E-2.3, s. 206.47. -/
def parentSeatBaseExpenseCap (verifiedApplicableVersion : Prop)
    (electorsListed expensesCents : Nat) : Prop :=
  verifiedApplicableVersion ∧ (expensesCents ≤ 189000 + 30 * electorsListed)

/-- E-2.3, s. 206.48. -/
def electionExpenseInvoiceRequirement (verifiedApplicableVersion : Prop)
    (regularInvoice itemizedInvoice : Prop) (amountCents : Nat) : Prop :=
  verifiedApplicableVersion ∧ (regularInvoice ∧ (10000 ≤ amountCents → itemizedInvoice))

/-- E-2.3, s. 206.49. -/
def lateExpenseClaimPresentation (verifiedApplicableVersion : Prop)
    (candidateClaimLate presentedToDirectorGeneral : Prop) (daysAfterInitialDeadline : Nat) : Prop :=
  verifiedApplicableVersion ∧ (candidateClaimLate → presentedToDirectorGeneral ∧ daysAfterInitialDeadline ≤ 120)

end QuebecLaw.SchoolElections.Provisions271To360
