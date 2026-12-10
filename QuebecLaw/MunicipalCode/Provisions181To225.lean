namespace QuebecLaw.MunicipalCode.Provisions181To225

/-- C-27.1, s. 133: Jurisdiction, occasion and summons formalities for board sitting. -/
def DelegateBoardMaySitOnMatter (matterWithinJurisdiction requiredToSit deemsSittingNecessary summonsFormalitiesSatisfied : Prop) : Prop :=
  matterWithinJurisdiction ∧ (requiredToSit ∨ deemsSittingNecessary) ∧ summonsFormalitiesSatisfied

/-- C-27.1, s. 134: Board meets at noticed time and place. -/
def DelegateBoardSittingMatchesNotice (timeMatchesNotice placeMatchesNotice : Prop) : Prop :=
  timeMatchesNotice ∧ placeMatchesNotice

/-- C-27.1, s. 135: Convening routes after written requisition. -/
def DelegateBoardMeetingConveningAuthoritySatisfied (writtenRequisition convenedByTwoBoardMembers convenedByConcernedClerkTreasurer : Prop) : Prop :=
  writtenRequisition ∧ (convenedByTwoBoardMembers ∨ convenedByConcernedClerkTreasurer)

/-- C-27.1, s. 136: Interested person may request meeting if one has not been called. -/
def InterestedPersonMayRequestDelegateBoardMeeting (interestedInPendingOrProposedMatter meetingAlreadyConvened : Prop) : Prop :=
  interestedInPendingOrProposedMatter ∧ ¬ meetingAlreadyConvened

/-- C-27.1, s. 137: Convening clerk-treasurer acts ex officio as secretary. -/
def ConveningRegionalClerkIsDelegateBoardSecretary (regionalCountyClerkTreasurerCalledMeeting : Prop) : Prop :=
  regionalCountyClerkTreasurerCalledMeeting

/-- C-27.1, s. 138: Four summoned delegates form a quorum. -/
def DelegateBoardQuorumSatisfied (summonedDelegatesPresent : Nat) : Prop :=
  4 ≤ summonedDelegatesPresent

/-- C-27.1, s. 139: Tie on choosing chair resolved by lot. -/
def DelegateBoardChairChosenByLotOnTie (votesEquallyDividedInChoosingChair : Prop) : Prop :=
  votesEquallyDividedInChoosingChair

/-- C-27.1, s. 140: Tie referred to Minister for appointment of arbitrator. -/
def DelegateBoardDisputeTieReferredToMinister (disputedQuestion voteTied : Prop) : Prop :=
  disputedQuestion ∧ voteTied

/-- C-27.1, s. 141: Applies articles 88 and 689–692 to board material. -/
def DelegateBoardDocumentRulesApply (coveredDocumentOrderOrProceeding : Prop) : Prop :=
  coveredDocumentOrderOrProceeding

/-- C-27.1, s. 142: Head exercises oversight, investigation and control over municipal affairs and officers. -/
def MunicipalCouncilHeadOversightDutyApplies (matterConcernsMunicipalAffairsOrOfficers : Prop) : Prop :=
  matterConcernsMunicipalAffairsOrOfficers

/-- C-27.1, s. 142.1: By-law may authorize suspension until next sitting. -/
def MunicipalCouncilHeadInterimSuspensionAuthority (bylawConfersAuthority coveredMunicipalOfficerOrEmployee : Prop) : Prop :=
  bylawConfersAuthority ∧ coveredMunicipalOfficerOrEmployee

/-- C-27.1, s. 144: Original statutory venue or venue fixed by resolution. -/
def RegionalCountyCouncilVenuePermitted (venuesChangedByResolution atResolvedVenue atStatutoryFirstSittingVenue : Prop) : Prop :=
  (venuesChangedByResolution ∧ atResolvedVenue) ∨ (¬ venuesChangedByResolution ∧ atStatutoryFirstSittingVenue)

/-- C-27.1, s. 145: Local choice of alternate venue by resolution subject to location condition. -/
def LocalCouncilAlternateVenueCondition (fixedByResolution mostPublicPlaceAsNearlyAsMayBe : Prop) : Prop :=
  fixedByResolution ∧ mostPublicPlaceAsNearlyAsMayBe

/-- C-27.1, s. 145.1: Clerk-treasurer gives public notice of location change. -/
def MunicipalCouncilVenueChangeNoticeRequired (sittingLocationChanged : Prop) : Prop :=
  sittingLocationChanged

/-- C-27.1, s. 146: Québec flag to be displayed at municipal building used by council. -/
def MunicipalCouncilBuildingQuebecFlagDisplayed (onOrInFrontOfCouncilBuilding : Prop) : Prop :=
  onOrInFrontOfCouncilBuilding

/-- C-27.1, s. 147: Majority of local council constitutes quorum. -/
def LocalMunicipalCouncilQuorumSatisfied (members present : Nat) : Prop :=
  members < 2 * present

/-- C-27.1, s. 148: Two-month regional interval and one-month local interval. -/
def MunicipalRegularSittingFrequencySatisfied (isRegionalCountyCouncil : Prop) (monthsBetweenSittings : Nat) : Prop :=
  monthsBetweenSittings ≤ 2 ∧ (¬ isRegionalCountyCouncil → monthsBetweenSittings ≤ 1)

/-- C-27.1, s. 148.0.1: Notice of schedule and notice of updates. -/
def MunicipalRegularSittingNoticeDutiesSatisfied (schedulePubliclyNoticed regularSittingChanged noticeOfChangeGiven : Prop) : Prop :=
  schedulePubliclyNoticed ∧ (regularSittingChanged → noticeOfChangeGiven)

/-- C-27.1, s. 148.0.2: Ordinary November sitting adoption of next year's budget. -/
def RegionalCountyBudgetOrdinaryAdoptionSittingSatisfied (adoptedNextFiscalYearBudget atRegularNovemberSitting : Prop) : Prop :=
  adoptedNextFiscalYearBudget ∧ atRegularNovemberSitting

/-- C-27.1, s. 148.1: Agenda or full presence of voting members for off-agenda decision. -/
def RegionalCountyRegularSittingMatterDecisionAvailable (onAgenda allMembersEligibleToVoteOnMatterPresent : Prop) : Prop :=
  onAgenda ∨ allMembersEligibleToVoteOnMatterPresent

/-- C-27.1, s. 149: Public, audible and intelligible proceedings. -/
def MunicipalCouncilSittingPublicAndIntelligible (public proceedingsAudible proceedingsIntelligible : Prop) : Prop :=
  public ∧ proceedingsAudible ∧ proceedingsIntelligible

/-- C-27.1, s. 149.1: Conditions for prohibition on personal recording, including five-year availability. -/
def MunicipalCouncilRecordingProhibitionAvailable (everySittingVideoPublished authorizedWebsite freeOfCharge startsNextWorkingDay : Prop) (yearsAvailable : Nat) : Prop :=
  everySittingVideoPublished ∧ authorizedWebsite ∧ freeOfCharge ∧ startsNextWorkingDay ∧ 5 ≤ yearsAvailable

/-- C-27.1, s. 150: Question period with oral questions from attendees. -/
def MunicipalCouncilQuestionPeriodDutySatisfied (periodProvided attendingPersonsMayAskOralQuestions : Prop) : Prop :=
  periodProvided ∧ attendingPersonsMayAskOralQuestions

/-- C-27.1, s. 152: Allowed conveners and written notice to nonconveners. -/
def MunicipalSpecialSittingConvocationAuthoritySatisfied (byHead byClerkTreasurer byTwoCouncilMembers writtenNoticeToEveryNonConvener : Prop) : Prop :=
  (byHead ∨ byClerkTreasurer ∨ byTwoCouncilMembers) ∧ writtenNoticeToEveryNonConvener

/-- C-27.1, s. 153: Unanimous exception for unlisted business at special sitting. -/
def MunicipalSpecialSittingOffNoticeMatterAllowed (allCouncilMembersPresent allCouncilMembersConsent : Prop) : Prop :=
  allCouncilMembersPresent ∧ allCouncilMembersConsent

/-- C-27.1, s. 154: Ordinary adjournment without notice to absent members. -/
def MunicipalCouncilAdjournmentNoticeGenerallyUnnecessary (councilAdjournedToAnotherHourOrDay noQuorumProcedureUnder155 : Prop) : Prop :=
  councilAdjournedToAnotherHourOrDay ∧ ¬ noQuorumProcedureUnder155

/-- C-27.1, s. 155: Two members may adjourn after one hour without quorum. -/
def MunicipalNoQuorumAdjournmentAvailable (noQuorumPresent : Prop) (membersActing minutesSinceNoQuorumEstablished : Nat) : Prop :=
  noQuorumPresent ∧ 2 ≤ membersActing ∧ 60 ≤ minutesSinceNoQuorumEstablished

/-- C-27.1, s. 156: Covered notice given by authorized actor at least 24 hours before sitting or resumption. -/
def MunicipalSpecialSittingOrAdjournmentNoticeSatisfied (relevantNotice givenToEachMember notifiedByEligibleActor : Prop) (hoursBefore : Nat) : Prop :=
  relevantNotice ∧ givenToEachMember ∧ notifiedByEligibleActor ∧ 24 ≤ hoursBefore

/-- C-27.1, s. 158: Head or acting mayor presides, with selected councillor fallback. -/
def MunicipalCouncilSittingPresiderEligible (head actingMayor bothAbsent memberChosenFromPresentCouncillors : Prop) : Prop :=
  head ∨ actingMayor ∨ (bothAbsent ∧ memberChosenFromPresentCouncillors)

/-- C-27.1, s. 159: Chair may order removal of person disturbing sitting. -/
def MunicipalCouncilPresiderMayOrderRemoval (personDisturbsSitting : Prop) : Prop :=
  personDisturbsSitting

/-- C-27.1, s. 159.1: Mandatory internal by-laws on order, respect and civility. -/
def MunicipalCouncilInternalManagementBylawDutySatisfied (internalManagementBylawsAdopted maintainsOrderRespectAndCivility : Prop) : Prop :=
  internalManagementBylawsAdopted ∧ maintainsOrderRespectAndCivility

/-- C-27.1, s. 160: Ordinary majority of votes of members present, subject to higher threshold. -/
def MunicipalCouncilOrdinaryDisputedVoteCarries (greaterThresholdApplies : Prop) (affirmativeVotes votesCast : Nat) : Prop :=
  ¬ greaterThresholdApplies ∧ votesCast < 2 * affirmativeVotes

/-- C-27.1, s. 161: Tied vote is deemed negative. -/
def MunicipalCouncilTiedDecisionDeemedNegative (voteTied : Prop) : Prop :=
  voteTied

/-- C-27.1, s. 163: Refer to regional county council where a majority has a personal interest. -/
def MunicipalCouncilInterestedMajorityReferralRequired (localCouncilMembers interestedMembers : Nat) : Prop :=
  localCouncilMembers < 2 * interestedMembers

/-- C-27.1, s. 164: Voting duty for members present, subject to listed exceptions. -/
def MunicipalCouncilMemberOrdinarilyMustVote (memberPresent exemptedOrDebarredForInterest ethicsRuleWouldBeViolated : Prop) : Prop :=
  memberPresent ∧ ¬ exemptedOrDebarredForInterest ∧ ¬ ethicsRuleWouldBeViolated

/-- C-27.1, s. 164.1: Special-sitting remote attendance with technical and geographic gates. -/
def MunicipalRemoteParticipationSpecialSittingAvailable (memberWishesToParticipate specialSitting audiovisualConnectionInRealTime locatedInQuebecOrBorderingProvince : Prop) : Prop :=
  memberWishesToParticipate ∧ specialSitting ∧ audiovisualConnectionInRealTime ∧ locatedInQuebecOrBorderingProvince

/-- C-27.1, s. 165: Additional appointment authority to carry out ordinances and law. -/
def MunicipalDiscretionaryOfficerAppointmentAvailable (neededToExecuteOrdinancesOrLaw : Prop) : Prop :=
  neededToExecuteOrdinancesOrLaw

/-- C-27.1, s. 165.1: Qualifying delegate and hire classes under Labour Code. -/
def MunicipalHiringDelegationWorkforceGate (delegateIsOfficerOrEmployee delegateIsLabourCodeEmployee hireIsLabourCodeEmployee : Prop) : Prop :=
  delegateIsOfficerOrEmployee ∧ ¬ delegateIsLabourCodeEmployee ∧ hireIsLabourCodeEmployee

/-- C-27.1, s. 165.2: Deeming for sections 20 and 26 of French Language Charter. -/
def RecognizedBoroughOfficerOrEmployeeDeemingApplies (dutiesWithinRecognizedBoroughCouncilPowers : Prop) : Prop :=
  dutiesWithinRecognizedBoroughCouncilPowers

/-- C-27.1, s. 166: Council fills municipal office vacancy within 30 days. -/
def MunicipalVacantOfficeFilledTimely (vacantMunicipalOffice filledByCouncil : Prop) (elapsedDays : Nat) : Prop :=
  vacantMunicipalOffice ∧ filledByCouncil ∧ elapsedDays ≤ 30

end QuebecLaw.MunicipalCode.Provisions181To225
