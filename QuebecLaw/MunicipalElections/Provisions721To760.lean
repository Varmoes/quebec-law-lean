namespace QuebecLaw.MunicipalElections.Provisions721To760

/-- E-2.2, s. 559. -/
def MayWithdrawBeforeReferendum559
    (councilResolution referendumNoticeAlreadyPublished : Prop) : Prop :=
  councilResolution ∧ ¬ referendumNoticeAlreadyPublished

/-- E-2.2, s. 560. -/
def ReuseReferendumList560
    (relevantPriorListInForce earlierReferenceDate listDepositedAtOffice : Prop) (referenceDaysApart daysDepositedBeforePoll : Nat) : Prop :=
  relevantPriorListInForce ∧
    earlierReferenceDate ∧ listDepositedAtOffice ∧ referenceDaysApart < 90 ∧ 25 ≤ daysDepositedBeforePoll

/-- E-2.2, s. 561. -/
def RedundantElectorListRequest561
    (section546RequestAlreadyMade sameReferenceDate coversReferendumTerritory : Prop) : Prop :=
  section546RequestAlreadyMade ∧ sameReferenceDate ∧ coversReferendumTerritory

/-- E-2.2, s. 562. -/
def ReferendumRevisorAppointment562 (selectedAndAppointedByClerkOrClerkTreasurer : Prop) : Prop :=
  selectedAndAppointedByClerkOrClerkTreasurer

/-- E-2.2, s. 563. -/
def RevisorOath563
    (memberSecretaryOrRevisingOfficer lawfulPerformanceOathBeforeTakingOffice : Prop) : Prop :=
  memberSecretaryOrRevisingOfficer ∧ lawfulPerformanceOathBeforeTakingOffice

/-- E-2.2, s. 564. -/
def FreeReferendumListCopies564
    (designatedYesOrNoRepresentative requestedCopies : Prop) (copies : Nat) : Prop :=
  designatedYesOrNoRepresentative ∧ requestedCopies ∧ copies ≤ 5

/-- E-2.2, s. 565. -/
def LowerReferendumTariffPermitted565
    (ministerialApproval : Prop) (municipalAmountCents ministerialAmountCents : Nat) : Prop :=
  ministerialAmountCents ≤ municipalAmountCents ∨ ministerialApproval

/-- E-2.2, s. 566. -/
def ReferendumChapterApplies566
    (requiredFollowingChapterIVRegistration requiredUnderAuthorizingAct requiredUnder517Paragraph3 : Prop) : Prop :=
  requiredFollowingChapterIVRegistration ∨ requiredUnderAuthorizingAct ∨ requiredUnder517Paragraph3

/-- E-2.2, s. 567. -/
def AdvancePollingApplicable567
    (referendumOnlyForPartOfQualifiedVoters councilOrdersAdvancePolling : Prop) : Prop :=
  ¬ referendumOnlyForPartOfQualifiedVoters ∨ councilOrdersAdvancePolling

/-- E-2.2, s. 568. -/
def OrdinaryDateOfReferendum568
    (fixedByCouncil isSunday : Prop) (daysAfterReferenceDate : Nat) : Prop :=
  fixedByCouncil ∧ isSunday ∧ 0 < daysAfterReferenceDate ∧ daysAfterReferenceDate ≤ 120

/-- E-2.2, s. 569. -/
def ReferendumOfficerAppointment569
    (appointedByClerkOrClerkTreasurer toCoveredReferendumPosition : Prop) : Prop :=
  appointedByClerkOrClerkTreasurer ∧ toCoveredReferendumPosition

/-- E-2.2, s. 570. -/
def ReferendumRepresentativeAppointment570
    (writtenApplication clerkSignedAppointment presentedToDeputyReturningOfficer : Prop) : Prop :=
  writtenApplication ∧ clerkSignedAppointment ∧ presentedToDeputyReturningOfficer

/-- E-2.2, s. 571. -/
def ReferendumListUsed571 (inForceForMunicipalityOrConcernedSector : Prop) : Prop :=
  inForceForMunicipalityOrConcernedSector

/-- E-2.2, s. 572. -/
def PublicReferendumNotice572
    (issuedByClerkForListedPersons containsApplicableStatutoryParticulars : Prop) (daysBeforePoll : Nat) : Prop :=
  issuedByClerkForListedPersons ∧ containsApplicableStatutoryParticulars ∧ 10 ≤ daysBeforePoll

/-- E-2.2, s. 573. -/
def ReminderMandatory573 (population : Nat) : Prop :=
  20000 ≤ population

/-- E-2.2, s. 575. -/
def ReferendumBallot575
    (questionMeetsStatutoryForm yesAboveNoToRight votingCircleOppositeEach : Prop) : Prop :=
  questionMeetsStatutoryForm ∧ yesAboveNoToRight ∧ votingCircleOppositeEach

/-- E-2.2, s. 576. -/
def OrdinaryReferendumApproval576 (differentApprovalRule : Prop) (affirmative negative : Nat) : Prop :=
  ¬ differentApprovalRule ∧ negative < affirmative

/-- E-2.2, s. 577. -/
def TieBreakingVoiceVote577
    (judgeCertifiedTieAfterRecountOrReaddition mayorOrWardenAtNextSitting affirmativeVoteCouldApprove : Prop) : Prop :=
  judgeCertifiedTieAfterRecountOrReaddition ∧
    mayorOrWardenAtNextSitting ∧ affirmativeVoteCouldApprove

/-- E-2.2, s. 578. -/
def ReferendumResultReport578
    (finalStatementPrepared tabledAtNextCouncilSitting chiefElectoralOfficerInformedInWritingOfTablingDate : Prop) : Prop :=
  finalStatementPrepared ∧
    tabledAtNextCouncilSitting ∧ chiefElectoralOfficerInformedInWritingOfTablingDate

/-- E-2.2, s. 579. -/
def UsedBallotExamination579 (courtOrJudgeRequiresExamination : Prop) : Prop :=
  courtOrJudgeRequiresExamination

/-- E-2.2, s. 580. -/
def MinisterialTariffDuty580 (performsCoveredDuties temporaryOfficerServicesUnder84 : Prop) : Prop :=
  performsCoveredDuties ∧ ¬ temporaryOfficerServicesUnder84

/-- E-2.2, s. 580.1. -/
def TariffSubjectToIndexation580_1
    (establishedUnder580 returningOfficerClerkOrTreasurer : Prop) : Prop :=
  establishedUnder580 ∧ returningOfficerClerkOrTreasurer

/-- E-2.2, s. 580.2. -/
def PositiveCPIIndexation580_2
    (priorAmountNumerator priorAmountDenominator thirdDecemberIndex secondDecemberIndex resultNumerator resultDenominator : Nat) : Prop :=
  0 < priorAmountDenominator ∧
    0 < resultDenominator ∧ 0 < thirdDecemberIndex ∧ thirdDecemberIndex < secondDecemberIndex ∧ resultNumerator * priorAmountDenominator * thirdDecemberIndex = priorAmountNumerator * secondDecemberIndex * resultDenominator

/-- E-2.2, s. 580.3. -/
def TariffNoIncrease580_3 (increaseNotPossible : Prop) (previousAmount currentAmount : Nat) : Prop :=
  increaseNotPossible ∧ previousAmount = currentAmount

/-- E-2.2, s. 580.4. -/
def TariffGazetteNotice580_4
    (inGazetteBeforeFiscalYear statesIncreaseOrNoIncrease statesApplicableAmount : Prop) : Prop :=
  inGazetteBeforeFiscalYear ∧ statesIncreaseOrNoIncrease ∧ statesApplicableAmount

/-- E-2.2, s. 581. -/
def MunicipalBodyDesignation581
    (designatedByMinisterialRegulation forSections304Through306 : Prop) : Prop :=
  designatedByMinisterialRegulation ∧ forSections304Through306

/-- E-2.2, s. 582. -/
def DocumentRegulationAuthority582
    (isChiefElectoralOfficer documentFromChapterXIIIOfTitleI : Bool) : Prop :=
  isChiefElectoralOfficer = documentFromChapterXIIIOfTitleI

/-- E-2.2, s. 582.1. -/
def MailVotingRegulation582_1
    (listedElectorOrQualifiedVoter nonDomiciliaryCapacity consultedChiefBeforePublication : Prop) : Prop :=
  listedElectorOrQualifiedVoter ∧ nonDomiciliaryCapacity ∧ consultedChiefBeforePublication

/-- E-2.2, s. 584. -/
def RecountCostsRegulation584
    (governmentRegulation coversJudgeRecountOrReadditionCosts : Prop) : Prop :=
  governmentRegulation ∧ coversJudgeRecountOrReadditionCosts

/-- E-2.2, s. 585. -/
def RegulatoryCategories585
    (establishedByRegulation municipalityOrCaseCategories rulesForCategoryOrCombination : Prop) : Prop :=
  establishedByRegulation ∧ municipalityOrCaseCategories ∧ rulesForCategoryOrCombination

/-- E-2.2, s. 586. -/
def RepeatVoteOffence586 (votesCast actualVotingEntitlements : Nat) : Prop :=
  actualVotingEntitlements < votesCast

/-- E-2.2, s. 587. -/
def KnowingReadmissionOffence587
    (deputyAdmitsToVote knowsAlreadyVoted knowsNoOtherVotingRight : Prop) : Prop :=
  deputyAdmitsToVote ∧ knowsAlreadyVoted ∧ knowsNoOtherVotingRight

/-- E-2.2, s. 588. -/
def KnowingResultsMisstatement588
    (coveredOfficerMakesListedAnnouncementDeclarationCertificateOrStatement knowsInconsistentWithActualOrFinalResults : Prop) : Prop :=
  coveredOfficerMakesListedAnnouncementDeclarationCertificateOrStatement ∧
    knowsInconsistentWithActualOrFinalResults

/-- E-2.2, s. 588.1. -/
def DefectiveDeclarationFiled588_1
    (filedDocumentUnder162_1Or512_4_1 incompleteOrContainsFalseInformation : Prop) : Prop :=
  filedDocumentUnder162_1Or512_4_1 ∧ incompleteOrContainsFalseInformation

/-- E-2.2, s. 589. -/
def VotingInterferenceOffence589 (knowing coveredInterferenceOrAttempt : Prop) : Prop :=
  knowing ∧ coveredInterferenceOrAttempt

/-- E-2.2, s. 590. -/
def CouncilCandidacyInducement590
    (inducesOrAttemptsCoveredCandidacyDecision throughPromisedOrGivenBenefitOrThreat : Prop) : Prop :=
  inducesOrAttemptsCoveredCandidacyDecision ∧ throughPromisedOrGivenBenefitOrThreat

/-- E-2.2, s. 591. -/
def ElectorInducement591
    (purposeToInfluenceElectorVote obtainsAttemptsOrIncitesAbstention throughPromisedOrGivenBenefitOrThreat lawfulPrivateAssemblyFoodException : Prop) : Prop :=
  purposeToInfluenceElectorVote ∧
    obtainsAttemptsOrIncitesAbstention ∧ throughPromisedOrGivenBenefitOrThreat ∧ ¬ lawfulPrivateAssemblyFoodException

/-- E-2.2, s. 591.1. -/
def LeadershipOrNominationInducement591_1
    (leadershipCampaignOrCandidateSelection purposeToInfluenceVote obtainsAttemptsOrIncitesAbstention throughPromisedOrGivenBenefitOrThreat lawfulPrivateAssemblyFoodException : Prop) : Prop :=
  leadershipCampaignOrCandidateSelection ∧
    purposeToInfluenceVote ∧ obtainsAttemptsOrIncitesAbstention ∧ throughPromisedOrGivenBenefitOrThreat ∧ ¬ lawfulPrivateAssemblyFoodException

end QuebecLaw.MunicipalElections.Provisions721To760
