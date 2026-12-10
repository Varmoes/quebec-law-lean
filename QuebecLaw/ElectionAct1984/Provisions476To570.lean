namespace QuebecLaw.ElectionAct1984.Provisions476To570

/-- Historical application requires the governing version, time and facts to be verified. -/
structure HistoricalApplicability where
  verified : Prop

inductive ArchiveLanguage where
  | fr | en
  deriving DecidableEq

structure FineRange where
  lower : Nat
  upper : Nat
  deriving DecidableEq, Repr

def FineRange.contains (range : FineRange) (amount : Nat) : Prop :=
  range.lower ≤ amount ∧ amount ≤ range.upper

/-- Recurrence must be legally established within the section's five-year window. -/
inductive FineHistory where
  | first | againWithinFiveYears

def section506Range (naturalPerson : Bool) : FineHistory → FineRange
  | .first => if naturalPerson then ⟨100, 1000⟩ else ⟨300, 3000⟩
  | .againWithinFiveYears => if naturalPerson then ⟨200, 2000⟩ else ⟨600, 6000⟩

/-- E-3.2, s. 469. -/
def contestationContinues (scope : HistoricalApplicability)
    (seatAbandoned incompatibleOfficeAccepted assemblyConvokedProroguedOrDissolved : Prop) : Prop :=
  scope.verified ∧ (seatAbandoned ∨ incompatibleOfficeAccepted ∨ assemblyConvokedProroguedOrDissolved)

/-- E-3.2, s. 470. -/
def contestationDetermination (scope : HistoricalApplicability)
    (courtDecided resultProperlyIdentified : Prop) : Prop :=
  scope.verified ∧ (courtDecided ∧ resultProperlyIdentified)

/-- E-3.2, s. 471. -/
def corruptPracticeVoidsElection (scope : HistoricalApplicability)
    (candidateElected candidateCommittedOrKnowinglyConsented representativeMandataryOrAgentCommitted minorGravity couldNotAffectResult goodFaithPrecautions : Prop) : Prop :=
  scope.verified ∧ ((candidateElected ∧ candidateCommittedOrKnowinglyConsented) ∨ (candidateElected ∧ representativeMandataryOrAgentCommitted ∧ ¬ (minorGravity ∧ couldNotAffectResult ∧ goodFaithPrecautions)))

/-- E-3.2, s. 472. -/
def votesRemainingAfterSubtraction (scope : HistoricalApplicability)
    (candidateOffence497Or498 provedAffectedVotersActuallyVoted : Prop) (apparentVotes affectedVoters remainingVotes : Nat) : Prop :=
  scope.verified ∧ (candidateOffence497Or498 ∧ provedAffectedVotersActuallyVoted ∧ remainingVotes + affectedVoters = apparentVotes)

/-- E-3.2, s. 473. -/
def ordinaryOffenceDoesNotVoid (scope : HistoricalApplicability)
    (offenceAgainstActOrRegulations notCorruptPractice courtFoundNoPotentialMaterialEffect : Prop) : Prop :=
  scope.verified ∧ (offenceAgainstActOrRegulations ∧ notCorruptPractice ∧ courtFoundNoPotentialMaterialEffect)

/-- E-3.2, s. 474. -/
def formalityOrOfficerDefectDoesNotVoid (scope : HistoricalApplicability)
    (coveredFormalityOrOfficerDefect principlesObserved didNotAffectResult : Prop) : Prop :=
  scope.verified ∧ (coveredFormalityOrOfficerDefect ∧ principlesObserved ∧ didNotAffectResult)

/-- E-3.2, s. 475. -/
def timeLimitFailureDoesNotVoid (scope : HistoricalApplicability)
    (prescribedTimeLimitMissed didNotAffectResult : Prop) : Prop :=
  scope.verified ∧ (prescribedTimeLimitMissed ∧ didNotAffectResult)

/-- E-3.2, s. 476. -/
def ineligibleNominationSupportDoesNotVoid (scope : HistoricalApplicability)
    (supportsNomination notAnElector notDomiciledInDivision : Prop) : Prop :=
  scope.verified ∧ (supportsNomination ∧ (notAnElector ∨ notDomiciledInDivision))

/-- E-3.2, s. 477. -/
def contestationDisqualification (scope : HistoricalApplicability)
    (convictedOfCorruptPracticeUnderTitle : Prop) : Prop :=
  scope.verified ∧ (convictedOfCorruptPracticeUnderTitle)

/-- E-3.2, s. 478. -/
def finalContestationAppeal (scope : HistoricalApplicability)
    (finalJudgmentOnMotion : Prop) (daysSinceJudgment : Nat) : Prop :=
  scope.verified ∧ (finalJudgmentOnMotion ∧ daysSinceJudgment ≤ 15)

/-- E-3.2, s. 479. -/
def appealProcedure (scope : HistoricalApplicability)
    (ordinaryCivilProcedureApplied heardByPreference judgmentFinal : Prop) : Prop :=
  scope.verified ∧ (ordinaryCivilProcedureApplied ∧ heardByPreference ∧ judgmentFinal)

/-- E-3.2, s. 480. -/
def certifiedDecisionTransmission (scope : HistoricalApplicability)
    (judgmentResJudicata sentCertifiedCopyToPresidentOrSecretaryGeneral membersImmediatelyInformed changesResult procedure289And290Followed : Prop) : Prop :=
  scope.verified ∧ (judgmentResJudicata → sentCertifiedCopyToPresidentOrSecretaryGeneral ∧ membersImmediatelyInformed ∧ (changesResult → procedure289And290Followed))

/-- E-3.2, s. 481. -/
def electoralRegulationCommencement (scope : HistoricalApplicability)
    (outsideSection482 chiefElectoralOfficerDraft committeeApproved gazettePublished : Prop) (publicationDay : Nat) (laterFixedDay : Option Nat) (relevantDay : Nat) : Prop :=
  scope.verified ∧ (outsideSection482 ∧ chiefElectoralOfficerDraft ∧ committeeApproved ∧ gazettePublished ∧ publicationDay ≤ laterFixedDay.getD publicationDay ∧ laterFixedDay.getD publicationDay ≤ relevantDay)

/-- E-3.2, s. 482. -/
def governmentTariffCommencement (scope : HistoricalApplicability)
    (coveredRecountOfficerOrSection25Tariff validGovernmentRegulation gazettePublished : Prop) (publicationDay : Nat) (laterFixedDay : Option Nat) (relevantDay : Nat) : Prop :=
  scope.verified ∧ (coveredRecountOfficerOrSection25Tariff ∧ validGovernmentRegulation ∧ gazettePublished ∧ publicationDay ≤ laterFixedDay.getD publicationDay ∧ laterFixedDay.getD publicationDay ≤ relevantDay)

/-- E-3.2, s. 483. -/
def electoralCostsPublicFund (scope : HistoricalApplicability)
    (requiredForAdministrationOfAct requiredForChiefElectoralOfficerUnderE22OrC641 : Prop) : Prop :=
  scope.verified ∧ (requiredForAdministrationOfAct ∨ requiredForChiefElectoralOfficerUnderE22OrC641)

/-- E-3.2, s. 484. -/
def annualChiefElectoralOfficerReport (scope : HistoricalApplicability)
    (submittedBySeptember30 precedingFiscalYear submittedToAssemblyPresident includedComplaintTreatment includedInformationAndTraining includedFinancialReport : Prop) : Prop :=
  scope.verified ∧ (submittedBySeptember30 ∧ precedingFiscalYear ∧ submittedToAssemblyPresident ∧ includedComplaintTreatment ∧ includedInformationAndTraining ∧ includedFinancialReport)

/-- E-3.2, s. 485. -/
def budgetEstimates (scope : HistoricalApplicability)
    (annualSentToPresidentBeforeApril1 foreseesOverrunOutside488 supplementaryEstimatesSentToPresident : Prop) : Prop :=
  scope.verified ∧ (annualSentToPresidentBeforeApril1 ∧ (foreseesOverrunOutside488 → supplementaryEstimatesSentToPresident))

/-- E-3.2, s. 486. -/
def budgetReferredToCommittee (scope : HistoricalApplicability)
    (coveredEstimates referredToParliamentaryCommittee : Prop) : Prop :=
  scope.verified ∧ (coveredEstimates → referredToParliamentaryCommittee)

/-- E-3.2, s. 487. -/
def preliminaryFinancialReport (scope : HistoricalApplicability)
    (precedingFiscalYear chiefElectoralOfficerSubmittedToCommittee : Prop) : Prop :=
  scope.verified ∧ (precedingFiscalYear ∧ chiefElectoralOfficerSubmittedToCommittee)

/-- E-3.2, s. 488. -/
def additionalCommitteeSpendingReview (scope : HistoricalApplicability)
    (pollingExpenditure assemblyMandateExpenditureImpossibleToBudget : Prop) : Prop :=
  scope.verified ∧ (pollingExpenditure ∨ assemblyMandateExpenditureImpossibleToBudget)

/-- E-3.2, s. 489. -/
def budgetApprovalAndTabling (scope : HistoricalApplicability)
    (committeeApproved estimatesReportTabledInAssembly : Prop) : Prop :=
  scope.verified ∧ (committeeApproved ∧ estimatesReportTabledInAssembly)

/-- E-3.2, s. 490. -/
def knowingListPreparationOffence (scope : HistoricalApplicability)
    (preparingList knowinglyIncludedIneligibleName knowinglyOmittedRequiredName : Prop) : Prop :=
  scope.verified ∧ (preparingList ∧ (knowinglyIncludedIneligibleName ∨ knowinglyOmittedRequiredName))

/-- E-3.2, s. 491. -/
def enumerationDutyNeglect (scope : HistoricalApplicability)
    (enumerationOrPreparationOrRevisionDuty omissionNeglectOrRefusal : Prop) : Prop :=
  scope.verified ∧ (enumerationOrPreparationOrRevisionDuty ∧ omissionNeglectOrRefusal)

/-- E-3.2, s. 492. -/
def ineligibleNomination (scope : HistoricalApplicability)
    (offeredAsCandidate knewDisqualified : Prop) : Prop :=
  scope.verified ∧ (offeredAsCandidate ∧ knewDisqualified)

/-- E-3.2, s. 493. -/
def multipleVotingAtSameElection (scope : HistoricalApplicability)
    (sameElection : Prop) (votesCastByPerson : Nat) : Prop :=
  scope.verified ∧ (sameElection ∧ 1 < votesCastByPerson)

/-- E-3.2, s. 494. -/
def ballotAndResultOffence (scope : HistoricalApplicability)
    (falsifiedPollOrVotesStatement knowinglyDestroyedBallotBeforeContestDeadline returningOfficerMadeOrIssuedFraudulentDeclaration : Prop) : Prop :=
  scope.verified ∧ (falsifiedPollOrVotesStatement ∨ knowinglyDestroyedBallotBeforeContestDeadline ∨ returningOfficerMadeOrIssuedFraudulentDeclaration)

/-- E-3.2, s. 495. -/
def unauthorizedElectionOfficerDuties (scope : HistoricalApplicability)
    (performedReservedDuties lackedQualification lackedOfficialAppointment lackedRequiredOath : Prop) : Prop :=
  scope.verified ∧ (performedReservedDuties ∧ (lackedQualification ∨ lackedOfficialAppointment ∨ lackedRequiredOath))

/-- E-3.2, s. 496. -/
def employerElectionOffence (scope : HistoricalApplicability)
    (employer contravenedListedProvision usedAuthorityOrInfluenceToInciteRefusalOrAbandonment : Prop) : Prop :=
  scope.verified ∧ (employer ∧ (contravenedListedProvision ∨ usedAuthorityOrInfluenceToInciteRefusalOrAbandonment))

/-- E-3.2, s. 497. -/
def interferenceWithVoting (scope : HistoricalApplicability)
    (knowingly secrecyFreedomProcedureOrResultInterferenceOrAttempt : Prop) : Prop :=
  scope.verified ∧ (knowingly ∧ secrecyFreedomProcedureOrResultInterferenceOrAttempt)

/-- E-3.2, s. 498. -/
def prohibitedElectorInducement (scope : HistoricalApplicability)
    (coveredCandidateInducement benefitLinkedVoteAgreementOrIncitement applicableFoodOrBeverageException : Prop) : Prop :=
  scope.verified ∧ ((coveredCandidateInducement ∨ benefitLinkedVoteAgreementOrIncitement) ∧ ¬ applicableFoodOrBeverageException)

/-- E-3.2, s. 499. -/
def falseIdentityVoting (scope : HistoricalApplicability)
    (votedOrAttemptedVoting falselyAssumedElectorOrFictitiousOrDeceasedName : Prop) : Prop :=
  scope.verified ∧ (votedOrAttemptedVoting ∧ falselyAssumedElectorOrFictitiousOrDeceasedName)

/-- E-3.2, s. 500. -/
def agentExpenseOffence (scope : HistoricalApplicability)
    (officialAgent excessiveOrAuthorizedExcessExpense falseFiling falsifiedVoucher postReportPaymentContraryTo447 : Prop) : Prop :=
  scope.verified ∧ (officialAgent ∧ (excessiveOrAuthorizedExcessExpense ∨ falseFiling ∨ falsifiedVoucher ∨ postReportPaymentContraryTo447))

/-- E-3.2, s. 501. -/
def candidateLeaderExpenseOffence (scope : HistoricalApplicability)
    (candidateOrPartyLeader incurredPaidOrAuthorizedExpense contraryToChapterIIIOfTitleVIII : Prop) : Prop :=
  scope.verified ∧ (candidateOrPartyLeader ∧ incurredPaidOrAuthorizedExpense ∧ contraryToChapterIIIOfTitleVIII)

/-- E-3.2, s. 502. -/
def unauthorizedPartyOrCandidateFinance (scope : HistoricalApplicability)
    (coveredPartyAuthorityOrIndependentCandidate solicitedOrCollectedContributionsOrIncurredExpenses holdsRequiredChiefElectoralOfficerAuthorization : Prop) : Prop :=
  scope.verified ∧ (coveredPartyAuthorityOrIndependentCandidate ∧ solicitedOrCollectedContributionsOrIncurredExpenses ∧ ¬ holdsRequiredChiefElectoralOfficerAuthorization)

/-- E-3.2, s. 503. -/
def unlawfulAssemblySittingFine (scope : HistoricalApplicability)
    (satOrVotedContraryTo402_404_444 : Prop) (coveredDays amount : Nat) : Prop :=
  scope.verified ∧ (satOrVotedContraryTo402_404_444 ∧ amount = 500 * coveredDays)

/-- E-3.2, s. 504. -/
def lateReturnOrClaimFine (scope : HistoricalApplicability)
    (coveredOverdueTitleVIIIReturnOrClaim : Prop) (daysLate amount : Nat) : Prop :=
  scope.verified ∧ (coveredOverdueTitleVIIIReturnOrClaim ∧ amount = 50 * daysLate)

/-- E-3.2, s. 505. -/
def partyToOffence (scope : HistoricalApplicability)
    (knowingActOrOmissionAids coveredAdviceEncouragementIncitementToleranceOrPermission : Prop) : Prop :=
  scope.verified ∧ (knowingActOrOmissionAids ∨ coveredAdviceEncouragementIncitementToleranceOrPermission)

/-- E-3.2, s. 506. -/
def enumerationAndAdministrationFine (scope : HistoricalApplicability)
    (establishedOffence490Through496 : Prop) (naturalPerson : Bool) (history : FineHistory) (amount : Nat) : Prop :=
  scope.verified ∧ (establishedOffence490Through496 ∧ (section506Range naturalPerson history).contains amount)

/-- E-3.2, s. 507. -/
def interferenceAndFinanceFine (scope : HistoricalApplicability)
    (establishedOffence497Through502 : Prop) (naturalPerson : Bool) (amount : Nat) : Prop :=
  scope.verified ∧ (establishedOffence497Through502 ∧ (if naturalPerson then FineRange.mk 1000 10000 else FineRange.mk 3000 25000).contains amount)

/-- E-3.2, s. 508. -/
def listedContraventionFine (scope : HistoricalApplicability)
    (contravenedListedProvision : Prop) (amount : Nat) : Prop :=
  scope.verified ∧ (contravenedListedProvision ∧ 100 ≤ amount ∧ amount ≤ 10000)

/-- E-3.2, s. 509. -/
def residualContraventionFine (scope : HistoricalApplicability)
    (actOrRegulationContravention noOtherPenalty : Prop) (amount : Nat) : Prop :=
  scope.verified ∧ (actOrRegulationContravention ∧ noOtherPenalty ∧ amount ≤ 500)

/-- E-3.2, s. 510. -/
def corruptPracticeClassification (scope : HistoricalApplicability)
    (offenceInSection510List qualifyingDiscretionaryJudgmentExempts : Prop) : Prop :=
  scope.verified ∧ (offenceInSection510List ∧ ¬ qualifyingDiscretionaryJudgmentExempts)

/-- E-3.2, s. 511. -/
def corruptPracticeRightsLoss (scope : HistoricalApplicability)
    (convictedOfCorruptPractice withinFiveYearsFromJudgment : Prop) : Prop :=
  scope.verified ∧ (convictedOfCorruptPractice ∧ withinFiveYearsFromJudgment)

/-- E-3.2, s. 512. -/
def historicalProsecutionEligibility (scope : HistoricalApplicability)
    (againstChiefElectoralOfficer byAttorneyGeneral byChiefElectoralOfficerOrAuthorizedPerson withinTwoYearsOfOffence documentRequiredAndRevealsOffence withinTwoYearsOfDocumentFiling : Prop) : Prop :=
  scope.verified ∧ (((againstChiefElectoralOfficer ∧ byAttorneyGeneral) ∨ (¬ againstChiefElectoralOfficer ∧ byChiefElectoralOfficerOrAuthorizedPerson)) ∧ (withinTwoYearsOfOffence ∨ (documentRequiredAndRevealsOffence ∧ withinTwoYearsOfDocumentFiling)))

/-- E-3.2, s. 513. -/
def lateElectionProcedureDuty (scope : HistoricalApplicability)
    (coveredProcedureLate canStillBeEffective performedAsSoonAsPossible : Prop) : Prop :=
  scope.verified ∧ (coveredProcedureLate ∧ canStillBeEffective → performedAsSoonAsPossible)

/-- E-3.2, s. 514. -/
def revisionUsesLastPollList (scope : HistoricalApplicability)
    (electionInDivision pollSinceAnnualEnumeration : Prop) : Prop :=
  scope.verified ∧ (electionInDivision ∧ pollSinceAnnualEnumeration)

/-- E-3.2, s. 515. -/
def pollingDayWarrantBar (scope : HistoricalApplicability)
    (electionOfficer pollingDay : Prop) : Prop :=
  scope.verified ∧ (electionOfficer ∧ pollingDay)

/-- E-3.2, s. 516. -/
def pollingDayWitnessExcused (scope : HistoricalApplicability)
    (qualifiedElector pollingDay : Prop) : Prop :=
  scope.verified ∧ (qualifiedElector ∧ pollingDay)

/-- E-3.2, s. 517. -/
def superiorCourtJurisdictionBar (scope : HistoricalApplicability)
    (arisesUnderAct damagesSuit : Prop) : Prop :=
  scope.verified ∧ (arisesUnderAct ∧ ¬ damagesSuit)

/-- E-3.2, s. 518. -/
def extraordinaryRemedyBar (scope : HistoricalApplicability)
    (coveredOfficer exercisingFunctions extraordinaryOrProvisionalRemedy : Prop) : Prop :=
  scope.verified ∧ (coveredOfficer ∧ exercisingFunctions ∧ extraordinaryOrProvisionalRemedy)

/-- E-3.2, s. 520. -/
def incumbentContinuance (scope : HistoricalApplicability)
    (edition : ArchiveLanguage) (inOfficeDecember211984 inOfficeMarch131985 : Prop) : Prop :=
  scope.verified ∧ ((match edition with | .fr => inOfficeMarch131985 | .en => inOfficeDecember211984))

/-- E-3.2, s. 521. -/
def temporaryStaffBecomePermanent (scope : HistoricalApplicability)
    (temporaryChiefElectoralOfficerStaffDecember131984 holdsPermanentNatureOffice : Prop) : Prop :=
  scope.verified ∧ (temporaryChiefElectoralOfficerStaffDecember131984 ∧ holdsPermanentNatureOffice)

/-- E-3.2, s. 522. -/
def returningOfficerContinuance (scope : HistoricalApplicability)
    (appointedUnderE31BeforeMarch131985 inOriginalDivision unexpiredTerm : Prop) : Prop :=
  scope.verified ∧ (appointedUnderE31BeforeMarch131985 ∧ inOriginalDivision ∧ unexpiredTerm)

/-- E-3.2, s. 523. -/
def predecessorRegulationContinues (scope : HistoricalApplicability)
    (instrumentUnderE31_L41_orF2 notRepealedReplacedOrAmendedUnderThisAct : Prop) : Prop :=
  scope.verified ∧ (instrumentUnderE31_L41_orF2 ∧ notRepealedReplacedOrAmendedUnderThisAct)

/-- E-3.2, s. 524. -/
def earlierFinanceAuthorizationDeemed (scope : HistoricalApplicability)
    (eligiblePartyAuthorityOrIndependentCandidate formerF2AuthorizationBeforeMarch131985 : Prop) : Prop :=
  scope.verified ∧ (eligiblePartyAuthorityOrIndependentCandidate ∧ formerF2AuthorizationBeforeMarch131985)

/-- E-3.2, s. 562. -/
def historicalCharterOverrideScope (scope : HistoricalApplicability)
    (charterSection : Nat) : Prop :=
  scope.verified ∧ (charterSection = 2 ∨ (7 ≤ charterSection ∧ charterSection ≤ 15))

/-- E-3.2, s. 492(2). FR uses disjunction; EN uses conjunction. -/
def ineligibleNominationSupportOffence (scope : HistoricalApplicability) (edition : ArchiveLanguage)
    (supportsNomination notAnElector notDomiciledInDivision : Prop) : Prop :=
  scope.verified ∧ supportsNomination ∧
    (match edition with
    | .fr => notAnElector ∨ notDomiciledInDivision
    | .en => notAnElector ∧ notDomiciledInDivision)

/-- E-3.2, s. 510. Qualifying circumstances allow but do not determine a ruling. -/
def corruptPracticeJudicialException (scope : HistoricalApplicability)
    (coveredSection500Paragraph1Offence excessAfterSection447Judgment
      contestedExpenseUnpaidFromGoodFaithError : Prop) : Prop :=
  scope.verified ∧ coveredSection500Paragraph1Offence ∧ excessAfterSection447Judgment ∧
    contestedExpenseUnpaidFromGoodFaithError

/-- E-3.2, s. 511. Election voiding separate from five-year rights loss. -/
def memberElectionVoid (scope : HistoricalApplicability)
    (memberOfNationalAssembly convictedUnder497Or498 : Prop) : Prop :=
  scope.verified ∧ memberOfNationalAssembly ∧ convictedUnder497Or498

end QuebecLaw.ElectionAct1984.Provisions476To570
