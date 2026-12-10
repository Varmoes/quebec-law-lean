namespace QuebecLaw.QuebecCityCharter.Provisions001To050

def predecessorMunicipalities : List String :=
  ["Communauté urbaine de Québec", "Ville de Beauport", "Ville de Cap-Rouge",
   "Ville de Charlesbourg", "Ville de Lac-Saint-Charles", "Ville de L’Ancienne-Lorette",
   "Ville de Loretteville", "Ville de Québec", "Municipalité de Saint-Augustin-de-Desmaures",
   "Ville de Sainte-Foy", "Ville de Saint-Émile", "Ville de Sillery", "Ville de Val-Bélair",
   "Ville de Vanier"]

/-- Section 1. Charter constitutes the named city. -/
def isConstitutedCityName
    (name : String) : Prop :=
  name = "Ville de Québec"

/-- Section 2. The constituted city is a legal person. -/
def hasMunicipalLegalPersonality
    (isConstitutedCity : Prop) : Prop :=
  isConstitutedCity

/-- Section 3. Schedule A determines city territory. -/
def withinCharterTerritory
    (withinScheduleABoundary : Prop) : Prop :=
  withinScheduleABoundary

/-- Section 4. Statute identifies Québec as the national capital and its territory as the preferred setting for listed events. -/
def preferredCapitalSetting
    (welcomingDignitaries diplomaticMeetingOrSummit majorPoliticalMeetingOrNationalCelebration : Prop) : Prop :=
  welcomingDignitaries ∨ diplomaticMeetingOrSummit ∨ majorPoliticalMeetingOrNationalCelebration

/-- Section 4.1. New premier to receive invitation to city hall to become honorary mayor as soon as possible after swearing in. -/
def honoraryMayoralInvitationDue
    (newPremier swornIntoOffice : Prop) : Prop :=
  newPremier ∧ swornIntoOffice

/-- Section 4.2. General Cities and Towns Act applies subject to charter or authorized order provisions. -/
def citiesAndTownsActDefault
    (cityMatter conflictingCharterOrSection9Order : Prop) : Prop :=
  cityMatter ∧ ¬ conflictingCharterOrSection9Order

/-- Section 5. Names the urban community and 13 municipalities as they existed on 31 December 2001. -/
def citySucceedsToPredecessor
    (predecessorName : String) (referenceDate : Nat) : Prop :=
  predecessorName ∈ predecessorMunicipalities ∧ referenceDate = 20011231

/-- Section 6. Compatible legacy acts continue in original territory until object attained, replacement or repeal. -/
def predecessorActContinues
    (coveredPredecessorAct sameTerritory charterAndOrdersConsistent objectAttained replaced repealed : Prop) : Prop :=
  coveredPredecessorAct ∧ sameTerritory ∧ charterAndOrdersConsistent ∧ ¬ objectAttained ∧ ¬ replaced ∧ ¬ repealed

/-- Section 7. Staff hired by cutoff are protected against dismissal or layoff solely due to constitution. -/
def mergerAloneCannotGroundDismissal
    (coveredStaff : Prop) (employmentStart : Nat) : Prop :=
  coveredStaff ∧ employmentStart ≤ 20001115

/-- Section 8. Default territorial financing rule for covered municipal debt, subject to section 8.6. The archived text includes a nested repealed paragraph. -/
def legacyDebtTerritorialFinancing
    (coveredDebt splitFinancingUnder8_6 : Prop) : Prop :=
  coveredDebt ∧ ¬ splitFinancingUnder8_6

/-- Section 8.1. Exclusive management board agreement terminates and board dissolves on 31 December 2001. -/
def exclusiveBoardAgreementEnded
    (establishesManagementBoard onlySection5Municipalities : Prop) (endDate : Nat) : Prop :=
  establishesManagementBoard ∧ onlySection5Municipalities ∧ endDate = 20011231

/-- Section 8.2. City succeeds to dissolved board rights, obligations and charges. -/
def boardSuccessorGate
    (dissolvedBoardUnder8_1 : Prop) : Prop :=
  dissolvedBoardUnder8_1

/-- Section 8.3. City may request alternative termination date for mixed management board agreement. -/
def mixedBoardTerminationRequest
    (establishesBoard includesSection5Municipality includesOtherMunicipality : Prop) : Prop :=
  establishesBoard ∧ includesSection5Municipality ∧ includesOtherMunicipality

/-- Section 8.4. Distinct termination dates for exclusive and mixed non-board agreements, with municipal-court exception for mixed agreements. -/
def nonboardAgreementTermination
    (otherMode exclusivelySection5 mixedWithOther courtAgreementException : Prop) (endDate : Nat) : Prop :=
  otherMode ∧ ((exclusivelySection5 ∧ endDate = 20011231) ∨ (mixedWithOther ∧ ¬ courtAgreementException ∧ endDate = 20021231))

/-- Section 8.5. Qualifying industrial immovable proceeds must discharge covered engagements. -/
def industrialProceedsMustDischargeCommitments
    (qualifyingNetProceedsOrAlienation predecessorCommitmentRegardingProperty : Prop) : Prop :=
  qualifyingNetProceedsOrAlienation ∧ predecessorCommitmentRegardingProperty

/-- Section 8.6. Authority to split covered debt financing between predecessor territory and entire city, excluding deemed and specified 2001 expenditures. -/
def legacyDebtSplitFinancingGate
    (coveredDebt cityProvidesForSplit deemedExpenditure excluded2001Class : Prop) : Prop :=
  coveredDebt ∧ cityProvidesForSplit ∧ ¬ deemedExpenditure ∧ ¬ excluded2001Class

/-- Section 9. Government special-rule orders under section 9 must predate 4 November 2001. -/
def specialRulesOrderDateGate
    (madeDate : Nat) : Prop :=
  madeDate < 20011104

/-- Section 10. Six boroughs for specified functions; territories come from Schedule B. -/
def statutoryBoroughCount
    (count : Nat) : Prop :=
  count = 6

/-- Section 11. City or appropriate borough council administers according to allocation of powers. -/
def authorizedAdministratingCouncil
    (cityCouncil appropriateBoroughCouncil : Prop) : Prop :=
  cityCouncil ∨ appropriateBoroughCouncil

/-- Section 12. Cities and Towns Act council rules apply to borough jurisdiction subject to exceptions, including open meetings rule. -/
def boroughCouncilDefaultRules
    (boroughJurisdiction charterOrOrderException : Prop) : Prop :=
  boroughJurisdiction ∧ ¬ charterOrOrderException

/-- Section 12.1. City council must maintain an office in each borough. -/
def boroughOfficeMaintenance
    (inEachBorough maintainedByCityCouncil : Prop) : Prop :=
  inEachBorough ∧ maintainedByCityCouncil

/-- Section 13. Council comprises mayor and 21 city councillors. -/
def cityCouncilComposition
    (mayorPresent : Prop) (cityCouncillorSeats : Nat) : Prop :=
  mayorPresent ∧ cityCouncillorSeats = 21

/-- Section 15. Each borough has the city-councillor representation assigned by Schedule B. -/
def boroughRepresentationMatchesSchedule
    (councillorSeats scheduleBSeats : Nat) : Prop :=
  councillorSeats = scheduleBSeats

/-- Section 16. Borough council consists of its city council representatives. -/
def boroughCouncilComposition
    (allAndOnlyRepresentingCityCouncillors : Prop) : Prop :=
  allAndOnlyRepresentingCityCouncillors

/-- Section 17. Borough council designates chair from its membership. -/
def boroughChairDesignation
    (byBoroughCouncil fromItsMembers : Prop) : Prop :=
  byBoroughCouncil ∧ fromItsMembers

/-- Section 18. City council fallback if borough misses its first regular meeting deadline. -/
def cityCouncilMayDesignateChair
    (firstRegularMeetingAfterElectionOrVacancyPassed noBoroughDesignation : Prop) : Prop :=
  firstRegularMeetingAfterElectionOrVacancyPassed ∧ noBoroughDesignation

/-- Section 18.1. Renewable term of two years. -/
def boroughChairTerm
    (years : Nat) : Prop :=
  years = 2

/-- Section 20. Mayor plus five to nine designated council members. -/
def executiveCommitteeComposition
    (includesMayor : Prop) (membersDesignatedByMayor : Nat) : Prop :=
  includesMayor ∧ 5 ≤ membersDesignatedByMayor ∧ membersDesignatedByMayor ≤ 9

/-- Section 21. Chair is mayor or designated committee member; mayor designates two committee vice-chairs. -/
def executiveChairAndViceChairs
    (chairIsMayorOrDesignatedCommitteeMember viceChairsChosenFromCommitteeByMayor : Prop) (viceChairCount : Nat) : Prop :=
  chairIsMayorOrDesignatedCommitteeMember ∧ viceChairsChosenFromCommitteeByMayor ∧ viceChairCount = 2

/-- Section 22. Signed written resignation to clerk takes effect on receipt or specified later date. -/
def executiveResignationEffectiveDate
    (coveredMember signedWrittenNotice clerkReceipt : Prop) (receiptDate effectiveDate : Nat) (laterSpecified : Option Nat) : Prop :=
  coveredMember ∧ signedWrittenNotice ∧ clerkReceipt ∧ effectiveDate = max receiptDate (laterSpecified.getD receiptDate)

/-- Section 23. Committee fixes regular meeting time/place; chair fixes special meeting time/place. -/
def executiveMeetingScheduling
    (regular : Bool) (scheduledByCommittee scheduledByChair : Prop) : Prop :=
  if regular then scheduledByCommittee else scheduledByChair

/-- Section 24. Chair convenes, presides and ensures proper meeting conduct. -/
def chairMeetingDuties
    (convenes presides ensuresProperConduct : Prop) : Prop :=
  convenes ∧ presides ∧ ensuresProperConduct

/-- Section 25. Mayor replaces absent or vacant chair or designates a vice-chair. -/
def executiveChairReplacementGate
    (vacancy unableToAct mayorReplaces mayorDesignatesViceChair : Prop) : Prop :=
  (vacancy ∨ unableToAct) ∧ (mayorReplaces ∨ mayorDesignatesViceChair)

/-- Section 26. Remote executive member counted present if communication satisfies hearing standard. -/
def remoteMemberDeemedPresent
    (remote participationByEquipment universallyClearlyAudibleAndIntelligible : Prop) : Prop :=
  remote ∧ participationByEquipment ∧ universallyClearlyAudibleAndIntelligible

/-- Section 27. Closed meetings except where committee considers public proceedings in city's interest. -/
def executiveSitsPublicly
    (committeeConsidersPublicProceedingsInCityInterest : Prop) : Prop :=
  committeeConsidersPublicProceedingsInCityInterest

/-- Section 28. Strict majority of membership forms quorum. -/
def executiveCommitteeQuorum
    (present members : Nat) : Prop :=
  present ≤ members ∧ members < 2 * present

/-- Section 29. Each member present has one vote. -/
def memberHasVote
    (member present : Prop) (votes : Nat) : Prop :=
  member ∧ present ∧ votes = 1

/-- Section 30. Decision by simple majority of affirmative and negative votes. -/
def simpleMajorityApproved
    (favor opposed : Nat) : Prop :=
  opposed < favor

/-- Section 31. Executive award limb uses strict threshold under C-65.01 section 29. -/
def executiveContractThresholdGate
    (expenditure municipalContractingThreshold : Nat) : Prop :=
  expenditure < municipalContractingThreshold

/-- Section 32. Ordinary and specified agglomeration-delegated acts may be included by internal by-law, subject to exclusions. Subparagraph 5 of exclusions is repealed. -/
def delegatedExecutivePowerGate
    (withinOrdinaryCouncilPower delegatedAgglomerationAct assignedInInternalBylaw statutoryExclusion : Prop) : Prop :=
  (withinOrdinaryCouncilPower ∨ delegatedAgglomerationAct) ∧ assignedInInternalBylaw ∧ ¬ statutoryExclusion

/-- Section 33. Committee by-law can delegate an existing executive power to city staff. -/
def executiveSubdelegationGate
    (executiveAlreadyHoldsPower officerOrEmployee internalManagementBylaw : Prop) : Prop :=
  executiveAlreadyHoldsPower ∧ officerOrEmployee ∧ internalManagementBylaw

/-- Section 34. Council needs support of two-thirds of members to delegate or withdraw power. -/
def twoThirdsForDelegationChange
    (favorable councilMembers : Nat) : Prop :=
  0 < councilMembers ∧ favorable ≤ councilMembers ∧ 2 * councilMembers ≤ 3 * favorable

/-- Section 35. Consult affected ward councils before modifying boundaries. -/
def wardBoundaryModificationGate
    (consultedAllAffectedWardCouncils : Prop) : Prop :=
  consultedAllAffectedWardCouncils

/-- Section 35.1. At least 300 qualifying persons with compliant application to clerk. -/
def wardCouncilApplicationGate
    (qualifyingApplicants : Nat) (bylawCompliant filedWithClerk : Prop) : Prop :=
  300 ≤ qualifyingApplicants ∧ bylawCompliant ∧ filedWithClerk

/-- Section 35.2. Clerk verifies prima facie qualification, numbers and by-law compliance within 30 days. -/
def clerkApplicationVerificationTimely
    (daysSinceReceipt : Nat) : Prop :=
  daysSinceReceipt ≤ 30

/-- Section 35.3. Executive calls public meeting and publishes required notices when application satisfies both rules. -/
def publicMeetingMustBeCalled
    (compliesWith35_1 compliesWith35_12Bylaw : Prop) : Prop :=
  compliesWith35_1 ∧ compliesWith35_12Bylaw

/-- Section 35.4. Voter entitlement routes for adults residing in ward with required city residence, or local institutional representatives. -/
def wardPollVoterGate
    (fullAge currentlyInWard cityResidenceMeets12Months representsLocalCoveredInstitution : Prop) : Prop :=
  fullAge ∧ ((currentlyInWard ∧ cityResidenceMeets12Months) ∨ representsLocalCoveredInstitution)

/-- Section 35.5. Individual failure to receive or learn of notice alone does not invalidate meeting or poll. -/
def noticeNonReceiptDoesNotInvalidate
    (onlyObjectionIsNonReceiptOrLackOfAwareness : Prop) : Prop :=
  onlyObjectionIsNonReceiptOrLackOfAwareness


end QuebecLaw.QuebecCityCharter.Provisions001To050
