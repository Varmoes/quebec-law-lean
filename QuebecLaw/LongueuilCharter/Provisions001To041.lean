namespace QuebecLaw.LongueuilCharter.Provisions001To041

def predecessorMunicipalities : List String :=
  ["Ville de Boucherville", "Ville de Brossard", "Ville de Greenfield Park",
   "Ville de LeMoyne", "Ville de Longueuil", "Ville de Saint-Bruno-de-Montarville",
   "Ville de Saint-Hubert", "Ville de Saint-Lambert", "Municipalité régionale de comté de Champlain"]

/-- Section 1. Charter constitutes the named city. -/
def isConstitutedCityName
    (name : String) : Prop :=
  name = "Ville de Longueuil"

/-- Section 2. The constituted city is a legal person. -/
def hasMunicipalLegalPersonality
    (isConstitutedCity : Prop) : Prop :=
  isConstitutedCity

/-- Section 3. Schedule A determines city territory. -/
def withinCharterTerritory
    (withinScheduleABoundary : Prop) : Prop :=
  withinScheduleABoundary

/-- Section 4. General Cities and Towns Act applies subject to charter or authorized order provisions. -/
def citiesAndTownsActDefault
    (cityMatter conflictingCharterOrSection9Order : Prop) : Prop :=
  cityMatter ∧ ¬ conflictingCharterOrSection9Order

/-- Section 5. Names the nine predecessors as they existed on 31 December 2001. -/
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

/-- Section 10. Publication or an indicated subsequent date governs commencement of name-related order. -/
def nameOrderEffectiveDate
    (published effective : Nat) (laterSpecified : Option Nat) : Prop :=
  effective = max published (laterSpecified.getD published)

/-- Section 11. Three boroughs for specified functions; territories come from Schedule B. -/
def statutoryBoroughCount
    (count : Nat) : Prop :=
  count = 3

/-- Section 12. Greenfield Park deemed recognized until either statutory withdrawal route applies. -/
def greenfieldParkRecognitionContinues
    (governmentWithdrawalOnRequest withdrawalBySection29_2 : Prop) : Prop :=
  ¬ governmentWithdrawalOnRequest ∧ ¬ withdrawalBySection29_2

/-- Section 13. Recognizes three administering bodies subject to statutory apportionment. -/
def authorizedAdministratingBody
    (cityCouncil executiveCommittee boroughCouncil : Prop) : Prop :=
  cityCouncil ∨ executiveCommittee ∨ boroughCouncil

/-- Section 14. Cities and Towns Act council rules apply to borough jurisdiction subject to exceptions, including open meetings rule. -/
def boroughCouncilDefaultRules
    (boroughJurisdiction charterOrOrderException : Prop) : Prop :=
  boroughJurisdiction ∧ ¬ charterOrOrderException

/-- Section 15. Council comprises mayor and 18 city councillors. -/
def cityCouncilComposition
    (mayorPresent : Prop) (cityCouncillorSeats : Nat) : Prop :=
  mayorPresent ∧ cityCouncillorSeats = 18

/-- Section 17. Each borough has the city-councillor representation assigned by Schedule B. -/
def boroughRepresentationMatchesSchedule
    (councillorSeats scheduleBSeats : Nat) : Prop :=
  councillorSeats = scheduleBSeats

/-- Section 18. Ordinary borough council consists of its city councillors, subject to section 18.1. -/
def ordinaryBoroughComposition
    (greenfieldPark allAndOnlyRepresentingCityCouncillors : Prop) : Prop :=
  ¬ greenfieldPark ∧ allAndOnlyRepresentingCityCouncillors

/-- Section 18.1. Greenfield Park borough council seat counts. -/
def greenfieldParkBoroughComposition
    (citySeats boroughSeats : Nat) : Prop :=
  citySeats = 1 ∧ boroughSeats = 2

/-- Section 18.2. Borough councillor can sit on a council committee if appointed by city council. -/
def boroughCouncillorCommitteeAppointment
    (boroughCouncillor appointedByCityCouncil : Prop) : Prop :=
  boroughCouncillor ∧ appointedByCityCouncil

/-- Section 19. Greenfield Park city councillor chairs by office; other boroughs designate from among members. -/
def boroughChairAllocation
    (greenfieldPark : Bool) (isCityCouncillor designatedFromCouncilMembers : Prop) : Prop :=
  if greenfieldPark then isCityCouncillor else designatedFromCouncilMembers

/-- Section 20. City council fallback if borough misses its first regular meeting deadline. -/
def cityCouncilMayDesignateChair
    (firstRegularMeetingAfterElectionOrVacancyPassed noBoroughDesignation : Prop) : Prop :=
  firstRegularMeetingAfterElectionOrVacancyPassed ∧ noBoroughDesignation

/-- Section 20.1. Renewable term of two years. -/
def boroughChairTerm
    (years : Nat) : Prop :=
  years = 2

/-- Section 22. Mayor plus five mayor-designated council members. -/
def executiveCommitteeComposition
    (mayorMember : Prop) (mayorDesignatedCouncilMembers : Nat) : Prop :=
  mayorMember ∧ mayorDesignatedCouncilMembers = 5

/-- Section 23. Mayor or mayor-designated member may chair the executive committee. -/
def executiveChairAllocation
    (isMayor mayorDesignatesCommitteeMember : Prop) : Prop :=
  isMayor ∨ mayorDesignatesCommitteeMember

/-- Section 24. Signed written resignation to clerk takes effect on receipt or specified later date. -/
def executiveResignationEffectiveDate
    (coveredMember signedWrittenNotice clerkReceipt : Prop) (receiptDate effectiveDate : Nat) (laterSpecified : Option Nat) : Prop :=
  coveredMember ∧ signedWrittenNotice ∧ clerkReceipt ∧ effectiveDate = max receiptDate (laterSpecified.getD receiptDate)

/-- Section 25. Regular meeting fixed by by-laws; special meeting fixed by chair. -/
def executiveMeetingScheduling
    (regular : Bool) (scheduleByCouncilBylaw scheduleByChair : Prop) : Prop :=
  if regular then scheduleByCouncilBylaw else scheduleByChair

/-- Section 26. Chair convenes, presides and ensures proper meeting conduct. -/
def chairMeetingDuties
    (convenes presides ensuresProperConduct : Prop) : Prop :=
  convenes ∧ presides ∧ ensuresProperConduct

/-- Section 27. Vice-chair may preside in inability, vacancy or at request; first two invoke replacement. -/
def viceChairPresidingGate
    (chairUnable vacancy chairRequests : Prop) : Prop :=
  chairUnable ∨ vacancy ∨ chairRequests

/-- Section 28. Remote executive member counted present if communication satisfies hearing standard. -/
def remoteMemberDeemedPresent
    (remote participationByEquipment universallyClearlyAudibleAndIntelligible : Prop) : Prop :=
  remote ∧ participationByEquipment ∧ universallyClearlyAudibleAndIntelligible

/-- Section 29. Public sitting only in by-law cases or when committee so decides for all or part. -/
def executiveSitsPublicly
    (requiredByManagementBylaw committeeDecides : Prop) : Prop :=
  requiredByManagementBylaw ∨ committeeDecides

/-- Section 30. Strict majority of membership forms quorum. -/
def executiveCommitteeQuorum
    (present members : Nat) : Prop :=
  present ≤ members ∧ members < 2 * present

/-- Section 31. Each member present has one vote. -/
def memberHasVote
    (member present : Prop) (votes : Nat) : Prop :=
  member ∧ present ∧ votes = 1

/-- Section 32. Decision by simple majority of affirmative and negative votes. -/
def simpleMajorityApproved
    (favor opposed : Nat) : Prop :=
  opposed < favor


end QuebecLaw.LongueuilCharter.Provisions001To041
