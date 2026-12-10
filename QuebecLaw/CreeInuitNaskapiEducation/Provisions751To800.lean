import Std

namespace QuebecLaw.CreeInuitNaskapiEducation.Provisions751To800

/-- I-14, s. 637. -/
def pollRoomOccupantScope (verifiedApplicableVersion : Prop)
    (presidingOfficer electionOfficer candidate dulyAppointedAgentWithinLimit : Prop) : Prop :=
  verifiedApplicableVersion ∧ (presidingOfficer ∨ electionOfficer ∨ candidate ∨ dulyAppointedAgentWithinLimit)

/-- I-14, s. 638. -/
def singleSecretBallot (verifiedApplicableVersion : Prop)
    (secretBallot : Prop) (votesCast : Nat) : Prop :=
  verifiedApplicableVersion ∧ (secretBallot ∧ votesCast = 1)

/-- I-14, s. 639. -/
def assistedMarking (verifiedApplicableVersion : Prop)
    (requested cannotReadOrPhysicallyUnable markedAsDirected inRequiredPresence : Prop) : Prop :=
  verifiedApplicableVersion ∧ (requested → cannotReadOrPhysicallyUnable → markedAsDirected ∧ inRequiredPresence)

/-- I-14, s. 640. -/
def pollBookEntry (verifiedApplicableVersion : Prop)
    (depositedBallot immediatelyMarkedVotedByName : Prop) : Prop :=
  verifiedApplicableVersion ∧ (depositedBallot → immediatelyMarkedVotedByName)

/-- I-14, s. 641. -/
def electionLeave (verifiedApplicableVersion : Prop)
    (employedElector salaryUnreduced : Prop) (hoursApartFromMeal : Nat) : Prop :=
  verifiedApplicableVersion ∧ (employedElector → 4 ≤ hoursApartFromMeal ∧ salaryUnreduced)

/-- I-14, s. 642. -/
def pollClosingAndCount (verifiedApplicableVersion : Prop)
    (closedAtApplicableTime openedBoxesAfterClose countedAndListedEachCandidate : Prop) : Prop :=
  verifiedApplicableVersion ∧ (closedAtApplicableTime ∧ openedBoxesAfterClose ∧ countedAndListedEachCandidate)

/-- I-14, s. 643. -/
def electedCandidate (verifiedApplicableVersion : Prop)
    (hasUniqueHighestCount tiedForHighest winsPublicDrawing : Prop) : Prop :=
  verifiedApplicableVersion ∧ (hasUniqueHighestCount ∨ (tiedForHighest ∧ winsPublicDrawing))

/-- I-14, s. 644. -/
def pollOfficialsBallotSecrecy (verifiedApplicableVersion : Prop)
    (coveredParticipantAtPoll maintainedAndAidedSecrecy : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredParticipantAtPoll → maintainedAndAidedSecrecy)

/-- I-14, s. 645. -/
def ballotMarkingNoninterference (verifiedApplicableVersion : Prop)
    (interferedOrAttemptedToInterfere soughtVoteChoiceAtPoll : Prop) : Prop :=
  verifiedApplicableVersion ∧ (¬ interferedOrAttemptedToInterfere ∧ ¬ soughtVoteChoiceAtPoll)

/-- I-14, s. 646. -/
def nonDisclosureOfVoteChoice (verifiedApplicableVersion : Prop)
    (informationObtainedAtPoll identifiesElectorVoteChoice communicated : Prop) : Prop :=
  verifiedApplicableVersion ∧ (informationObtainedAtPoll → identifiesElectorVoteChoice → ¬ communicated)

/-- I-14, s. 647. -/
def countingBallotSecrecy (verifiedApplicableVersion : Prop)
    (coveredParticipantAtCount maintainedSecrecy soughtOrCommunicatedVoteChoice : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredParticipantAtCount → maintainedSecrecy ∧ ¬ soughtOrCommunicatedVoteChoice)

/-- I-14, s. 648. -/
def nominationSignatoryDefect (verifiedApplicableVersion : Prop)
    (invalidatedSolelyForUnqualifiedNominationSignatory : Prop) : Prop :=
  verifiedApplicableVersion ∧ (¬ invalidatedSolelyForUnqualifiedNominationSignatory)

/-- I-14, s. 649. -/
def immaterialElectionDefect (verifiedApplicableVersion : Prop)
    (courtFindsPrinciplesObserved courtFindsNoImpactOnResult : Prop) : Prop :=
  verifiedApplicableVersion ∧ (courtFindsPrinciplesObserved ∧ courtFindsNoImpactOnResult)

/-- I-14, s. 650. -/
def electionContestationNotice (verifiedApplicableVersion : Prop)
    (elector statutoryGround filedNoticeWithRegionalGovernment : Prop) (daysFromElection : Nat) : Prop :=
  verifiedApplicableVersion ∧ (elector ∧ statutoryGround ∧ filedNoticeWithRegionalGovernment ∧ daysFromElection ≤ 30)

/-- I-14, s. 651. -/
def electionContestationService (verifiedApplicableVersion : Prop)
    (ordinaryAction servedInterestedParties : Prop) (daysFromElection : Nat) : Prop :=
  verifiedApplicableVersion ∧ (ordinaryAction ∧ servedInterestedParties ∧ daysFromElection ≤ 45)

/-- I-14, s. 652. -/
def commissionerTermEnds (verifiedApplicableVersion : Prop)
    (signedResignationDeliveredToDirectorGeneral died electionAnnulled lostEligibilityOrQualification : Prop) (consecutiveRegularSittingsMissed : Nat) : Prop :=
  verifiedApplicableVersion ∧ (signedResignationDeliveredToDirectorGeneral ∨ died ∨ electionAnnulled ∨ lostEligibilityOrQualification ∨ 3 ≤ consecutiveRegularSittingsMissed)

/-- I-14, s. 653. -/
def councilVacancyElectionScope (verifiedApplicableVersion : Prop)
    (vacancy candidateQualifiedUnder615 secretBallot : Prop) (monthsLeft : Nat) : Prop :=
  verifiedApplicableVersion ∧ (vacancy ∧ candidateQualifiedUnder615 ∧ secretBallot ∧ monthsLeft ≤ 6)

/-- I-14, s. 654. -/
def newVacancyElectionTrigger (verifiedApplicableVersion : Prop)
    (priorElectionUntimely lessThanQuorum councilDidNotUseSection653 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (priorElectionUntimely ∨ lessThanQuorum ∨ councilDidNotUseSection653)

/-- I-14, s. 655. -/
def lateVacancyElectionNotice (verifiedApplicableVersion : Prop)
    (section654ElectionUntimely regionalGovernmentNotifiedImmediately recommendationsPromptlySentToMinister : Prop) : Prop :=
  verifiedApplicableVersion ∧ (section654ElectionUntimely → regionalGovernmentNotifiedImmediately ∧ recommendationsPromptlySentToMinister)

/-- I-14, s. 656. -/
def replacementTerm (verifiedApplicableVersion : Prop)
    (replacesPreviousMember : Prop) (predecessorEnd replacementEnd : Nat) : Prop :=
  verifiedApplicableVersion ∧ (replacesPreviousMember → replacementEnd = predecessorEnd)

/-- I-14, s. 657. -/
def ordinaryEducationCommittee (verifiedApplicableVersion : Prop)
    (residentParents biennialElection : Prop) (parents : Nat) : Prop :=
  verifiedApplicableVersion ∧ (residentParents ∧ biennialElection ∧ 3 ≤ parents ∧ parents ≤ 8)

/-- I-14, s. 658. -/
def educationCommitteeExpenses (verifiedApplicableVersion : Prop)
    (attendsOutsideMunicipality travelReimbursed dailyAllowance : Prop) : Prop :=
  verifiedApplicableVersion ∧ (attendsOutsideMunicipality → travelReimbursed ∧ dailyAllowance)

/-- I-14, s. 659. -/
def conscienceExemption (verifiedApplicableVersion : Prop)
    (parentsRequestForConscience childExempted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (parentsRequestForConscience → childExempted)

/-- I-14, s. 660. -/
def languageOfInstructionRule (verifiedApplicableVersion : Prop)
    (languageAuthorizedByCharterSection88 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (languageAuthorizedByCharterSection88)

/-- I-14, s. 661. -/
def schoolBoardEducationAgreement (verifiedApplicableVersion : Prop)
    (eligibleCounterparty educationalPurpose governingLawsMet : Prop) : Prop :=
  verifiedApplicableVersion ∧ (eligibleCounterparty ∧ educationalPurpose ∧ governingLawsMet)

/-- I-14, s. 662. -/
def schoolBoardPowerDelegationForm (verifiedApplicableVersion : Prop)
    (delegationUnder185Or187 ordinanceAdopted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (delegationUnder185Or187 → ordinanceAdopted)

/-- I-14, s. 663. -/
def curriculumCentreFunctions (verifiedApplicableVersion : Prop)
    (selectsEvaluatesMaterials developsInuttituutMaterials agreementsForCurriculum : Prop) : Prop :=
  verifiedApplicableVersion ∧ (selectsEvaluatesMaterials ∧ developsInuttituutMaterials ∧ agreementsForCurriculum)

/-- I-14, s. 664. -/
def inuitCurriculumOrdinance (verifiedApplicableVersion : Prop)
    (bySchoolBoardOrdinance basedOnInuitCultureAndInuttituut : Prop) : Prop :=
  verifiedApplicableVersion ∧ (bySchoolBoardOrdinance ∧ basedOnInuitCultureAndInuttituut)

/-- I-14, s. 665. -/
def schoolOrdinanceCommencement (verifiedApplicableVersion : Prop)
    (disallowed authorisedEarlierDateReached : Prop) (daysAfterPassage : Nat) : Prop :=
  verifiedApplicableVersion ∧ (¬ disallowed ∧ (40 ≤ daysAfterPassage ∨ authorisedEarlierDateReached))

/-- I-14, s. 666. -/
def commissionerFamilyVotingRule (verifiedApplicableVersion : Prop)
    (questionRegardsFamilyMember voted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (questionRegardsFamilyMember → ¬ voted)

/-- I-14, s. 667. -/
def shortSchoolCalendar (verifiedApplicableVersion : Prop)
    (adoptedByOrdinance unchangedInstructionTime : Prop) (schoolDays : Nat) : Prop :=
  verifiedApplicableVersion ∧ (adoptedByOrdinance ∧ (schoolDays < 180 → unchangedInstructionTime))

/-- I-14, s. 668. -/
def employmentNegotiationLevel (verifiedApplicableVersion : Prop)
    (concernsBasicSalaryBenefitsOrWorkload negotiatedProvincially negotiatedByBoardWithMinisterConsultation : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((concernsBasicSalaryBenefitsOrWorkload → negotiatedProvincially) ∧ (¬ concernsBasicSalaryBenefitsOrWorkload → negotiatedByBoardWithMinisterConsultation))

/-- I-14, s. 669. -/
def teacherTrainingOrdinance (verifiedApplicableVersion : Prop)
    (adoptedByOrdinance coveredLanguageCourse : Prop) : Prop :=
  verifiedApplicableVersion ∧ (adoptedByOrdinance ∧ coveredLanguageCourse)

/-- I-14, s. 670. -/
def actingDirectorGeneral (verifiedApplicableVersion : Prop)
    (directorGeneralAbsentOrUnable assistantExercisesPowersAndFunctions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (directorGeneralAbsentOrUnable → assistantExercisesPowersAndFunctions)

/-- I-14, s. 671. -/
def commissionerExpenseIndemnity (verifiedApplicableVersion : Prop)
    (qualifyingCommissionerExpenses satisfiesAgreement17071 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingCommissionerExpenses ∧ satisfiesAgreement17071)

/-- I-14, s. 672. -/
def localPupilTransportAuthority (verifiedApplicableVersion : Prop)
    (childAttendsSchoolUnderBoard budgetApproved : Prop) : Prop :=
  verifiedApplicableVersion ∧ (childAttendsSchoolUnderBoard ∧ budgetApproved)

/-- I-14, s. 673. -/
def boardNonrenewalNotice (verifiedApplicableVersion : Prop)
    (coveredEmployee nonrenewalResolutionAtRegularMeeting writtenNotice : Prop) (daysBeforeApplicableEnd : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredEmployee → nonrenewalResolutionAtRegularMeeting → writtenNotice ∧ 60 ≤ daysBeforeApplicableEnd)

/-- I-14, s. 674. -/
def inuitTeacherCriteriaScope (verifiedApplicableVersion : Prop)
    (inuitTeacher teachesInuitCultureAndInuttituut criteriaEstablishedByOrdinance : Prop) : Prop :=
  verifiedApplicableVersion ∧ (inuitTeacher ∧ teachesInuitCultureAndInuttituut ∧ criteriaEstablishedByOrdinance)

/-- I-14, s. 675. -/
def educationalBuildingExpenditure (verifiedApplicableVersion : Prop)
    (coveredEducationalBuildingWork withinApprovedCapitalAssetsBudget : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredEducationalBuildingWork ∧ withinApprovedCapitalAssetsBudget)

/-- I-14, s. 676. -/
def newQuebecSchoolAssetTransfer (verifiedApplicableVersion : Prop)
    (eligibleNewQuebecBoardAsset agreementTermsMet nominalCost : Prop) : Prop :=
  verifiedApplicableVersion ∧ (eligibleNewQuebecBoardAsset ∧ agreementTermsMet ∧ nominalCost)

/-- I-14, s. 677. -/
def valuationAndTaxDiscretion (verifiedApplicableVersion : Prop)
    (assertsDutyToPrepareValuationRoll assertsDutyToLevyPropertyTaxForOperatingOrConstructionCosts : Prop) : Prop :=
  verifiedApplicableVersion ∧ (¬ assertsDutyToPrepareValuationRoll ∧ ¬ assertsDutyToLevyPropertyTaxForOperatingOrConstructionCosts)

/-- I-14, s. 678. -/
def annualCensusProcedure (verifiedApplicableVersion : Prop)
    (mannerSetBySchoolBoardOrdinance : Prop) : Prop :=
  verifiedApplicableVersion ∧ (mannerSetBySchoolBoardOrdinance)

/-- I-14, s. 679. -/
def familyMaintenanceAttendanceExemption (verifiedApplicableVersion : Prop)
    (childMaintainsOrHelpsMaintainFamily schoolBoardDeclaresExempt : Prop) : Prop :=
  verifiedApplicableVersion ∧ (childMaintainsOrHelpsMaintainFamily ∧ schoolBoardDeclaresExempt)

/-- I-14, s. 680. -/
def noticeForm (verifiedApplicableVersion : Prop)
    (postedPubliclyInCommunity methodAuthorizedByCouncilOrdinance statesObject timely : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((postedPubliclyInCommunity ∨ methodAuthorizedByCouncilOrdinance) ∧ statesObject ∧ timely)

/-- I-14, s. 681. -/
def schoolGrantsActExcluded (verifiedApplicableVersion : Prop)
    (appliesChapterS36 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (¬ appliesChapterS36)

/-- I-14, s. 682. -/
def outOfTerritoryStudentAid (verifiedApplicableVersion : Prop)
    (budgetApproved studiesOutsideTerritory courseNotOfferedByBoard : Prop) : Prop :=
  verifiedApplicableVersion ∧ (budgetApproved ∧ studiesOutsideTerritory ∧ courseNotOfferedByBoard)

/-- I-14, s. 683. -/
def fundingForHistoricalEducationServices (verifiedApplicableVersion : Prop)
    (availableOnNovember11_1975 maintainedPerAgreement17084 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (availableOnNovember11_1975 → maintainedPerAgreement17084)

/-- I-14, s. 684. -/
def annualCapitalOperatingBudget (verifiedApplicableVersion : Prop)
    (includesCapitalAndOperatingCosts fundedPerAgreement17085 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (includesCapitalAndOperatingCosts ∧ fundedPerAgreement17085)

/-- I-14, s. 685. -/
def schoolBoardRegulationRecommendation (verifiedApplicableVersion : Prop)
    (regulationEnactedUnderAct recommendationToGovernment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (regulationEnactedUnderAct ∧ recommendationToGovernment)

/-- I-14, s. 686. -/
def naskapiBeneficiaryDefinition (verifiedApplicableVersion : Prop)
    (qualifiesAsNaskapiBeneficiaryUnderA331 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifiesAsNaskapiBeneficiaryUnderA331)

end QuebecLaw.CreeInuitNaskapiEducation.Provisions751To800
