namespace QuebecLaw.MontrealCharter.Provisions001To050

def predecessorMunicipalities : List String :=
  ["Ville d’Anjou", "Ville de Baie-d’Urfé", "Ville de Beaconsfield", "Cité de Côte-Saint-Luc",
   "Ville de Dollard-des-Ormeaux", "Cité de Dorval", "Ville de Hampstead", "Ville de Kirkland",
   "Ville de Lachine", "Ville de LaSalle", "Ville de L’Île-Bizard", "Ville de L’Île-Dorval",
   "Ville de Montréal", "Ville de Montréal-Est", "Ville de Montréal-Nord", "Ville de Montréal-Ouest",
   "Ville de Mont-Royal", "Ville d’Outremont", "Ville de Pierrefonds", "Ville de Pointe-Claire",
   "Ville de Roxboro", "Ville de Sainte-Anne-de-Bellevue", "Ville de Sainte-Geneviève",
   "Ville de Saint-Laurent", "Ville de Saint-Léonard", "Village de Senneville",
   "Ville de Verdun", "Ville de Westmount"]

/-- Section 1. Charter constitutes the named city and identifies it as French-speaking and as Québec’s metropolis. -/
def isConstitutedCityName
    (name : String) : Prop :=
  name = "Ville de Montréal"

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

/-- Section 5. Lists the urban community and 28 municipalities as predecessor bodies. The 31 December 2001 reference date concerns municipal predecessors. -/
def citySucceedsToPredecessor
    (predecessorName : String) (referenceDate : Nat) : Prop :=
  predecessorName = "Communauté urbaine de Montréal" ∨ (predecessorName ∈ predecessorMunicipalities ∧ referenceDate = 20011231)

/-- Section 6. Compatible legacy acts continue in original territory until object attained, replacement or repeal. -/
def predecessorActContinues
    (coveredPredecessorAct sameTerritory charterAndOrdersConsistent objectAttained replaced repealed : Prop) : Prop :=
  coveredPredecessorAct ∧ sameTerritory ∧ charterAndOrdersConsistent ∧ ¬ objectAttained ∧ ¬ replaced ∧ ¬ repealed

/-- Section 7. Staff hired by cutoff are protected against dismissal or layoff solely due to constitution. -/
def mergerAloneCannotGroundDismissal
    (coveredStaff : Prop) (employmentStart : Nat) : Prop :=
  coveredStaff ∧ employmentStart ≤ 20001115

/-- Section 8. Territorial financing requirement for predecessor debt. -/
def legacyDebtTerritorialFinancing
    (coveredDebt revenuesFromPredecessorTerritoryOrPart : Prop) : Prop :=
  coveredDebt ∧ revenuesFromPredecessorTerritoryOrPart

/-- Section 8.1. Covered agreement ends and its board dissolves on 31 December 2001, subject to section 203 exception. -/
def exclusiveBoardAgreementEnded
    (establishesManagementBoard onlySection5Municipalities section203Agreement : Prop) (endDate : Nat) : Prop :=
  establishesManagementBoard ∧ onlySection5Municipalities ∧ ¬ section203Agreement ∧ endDate = 20011231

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

/-- Section 8.6. Seven operative revenue categories feed the section 8 division. Subparagraph 8 is repealed. -/
def divisionRevenueSubparagraph
    (number : Nat) : Prop :=
  1 ≤ number ∧ number ≤ 7

/-- Section 9. Government special-rule orders under section 9 must predate 4 November 2001. -/
def specialRulesOrderDateGate
    (madeDate : Nat) : Prop :=
  madeDate < 20011104

/-- Section 10. City territory divided into 19 boroughs for specified jurisdiction. -/
def statutoryBoroughCount
    (count : Nat) : Prop :=
  count = 19

/-- Section 10.1. Joint request, consultation in each affected borough by authorized chairs, and minimum eight clear days of notice. -/
def boroughBoundaryRequestGate
    (cityCouncil allAffectedBoroughCouncils allAffectedMeetings authorizedMeetingChairs noticesHaveRequiredContents : Prop) (clearDaysNotice : Nat) : Prop :=
  cityCouncil ∧ allAffectedBoroughCouncils ∧ allAffectedMeetings ∧ authorizedMeetingChairs ∧ noticesHaveRequiredContents ∧ 8 ≤ clearDaysNotice

/-- Section 11. Deemed recognition persists until government withdrawal on request or operation of section 29.2. -/
def pierrefondsRoxboroRecognitionContinues
    (governmentWithdrawalOnRequest withdrawalBySection29_2 : Prop) : Prop :=
  ¬ governmentWithdrawalOnRequest ∧ ¬ withdrawalBySection29_2

/-- Section 12. City or appropriate borough council administers under allocation of powers. -/
def authorizedAdministratingCouncil
    (cityCouncil appropriateBoroughCouncil : Prop) : Prop :=
  cityCouncil ∨ appropriateBoroughCouncil

/-- Section 13. Cities and Towns Act council rules apply to borough jurisdiction subject to exceptions, including open meetings rule. -/
def boroughCouncilDefaultRules
    (boroughJurisdiction charterOrOrderException : Prop) : Prop :=
  boroughJurisdiction ∧ ¬ charterOrOrderException

/-- Section 14. Council comprises mayor and 64 city councillors. -/
def cityCouncilComposition
    (mayorPresent : Prop) (cityCouncillorSeats : Nat) : Prop :=
  mayorPresent ∧ cityCouncillorSeats = 64

/-- Section 16. Each borough has the city-councillor representation assigned by Schedule B. -/
def boroughRepresentationMatchesSchedule
    (councillorSeats scheduleBSeats : Nat) : Prop :=
  councillorSeats = scheduleBSeats

/-- Section 17. At least ten regular borough council meetings per year. -/
def minimumRegularBoroughMeetings
    (annualMeetingCount : Nat) : Prop :=
  10 ≤ annualMeetingCount

/-- Section 17.1. Borough councillor can sit on a council committee if appointed by city council. -/
def boroughCouncillorCommitteeAppointment
    (boroughCouncillor appointedByCityCouncil : Prop) : Prop :=
  boroughCouncillor ∧ appointedByCityCouncil

/-- Section 20. Local municipal mayor powers, rights and duties extend to borough mayor within borough jurisdiction. -/
def boroughMayorOrdinaryPowers
    (withinBoroughCouncilJurisdiction equivalentMunicipalMayoralPowerRightOrDuty : Prop) : Prop :=
  withinBoroughCouncilJurisdiction ∧ equivalentMunicipalMayoralPowerRightOrDuty

/-- Section 20.1. Borough mayor’s vote becomes casting vote if cast and a part of the tie. -/
def boroughMayorCastingVote
    (tie mayorVoteCastAndPartOfTie : Prop) : Prop :=
  tie ∧ mayorVoteCastAndPartOfTie

/-- Section 20.2. Acting borough mayor can be selected from council members. -/
def actingBoroughMayorDesignation
    (designatedByBoroughCouncil councilMember : Prop) : Prop :=
  designatedByBoroughCouncil ∧ councilMember

/-- Section 22. Executive committee includes mayor and council members designated by mayor. -/
def executiveCommitteeComposition
    (mayorMember onlyMayorDesignatedCouncilMembersBesidesMayor : Prop) : Prop :=
  mayorMember ∧ onlyMayorDesignatedCouncilMembersBesidesMayor

/-- Section 23. Mayor designates chair and two vice-chairs from committee members. -/
def executiveOfficersDesignated
    (chairDesignatedByMayor allViceChairsDesignatedByMayor allSelectedFromCommittee : Prop) (viceChairs : Nat) : Prop :=
  chairDesignatedByMayor ∧ allViceChairsDesignatedByMayor ∧ allSelectedFromCommittee ∧ viceChairs = 2

/-- Section 24. Signed written resignation to clerk takes effect on receipt or specified later date. -/
def executiveResignationEffectiveDate
    (coveredMember signedWrittenNotice clerkReceipt : Prop) (receiptDate effectiveDate : Nat) (laterSpecified : Option Nat) : Prop :=
  coveredMember ∧ signedWrittenNotice ∧ clerkReceipt ∧ effectiveDate = max receiptDate (laterSpecified.getD receiptDate)

/-- Section 25. Executive chair fixes meeting place, days and times. -/
def executiveMeetingScheduling
    (placeFixedByChair daysFixedByChair timesFixedByChair : Prop) : Prop :=
  placeFixedByChair ∧ daysFixedByChair ∧ timesFixedByChair

/-- Section 26. Chair convenes, presides and ensures proper meeting conduct. -/
def chairMeetingDuties
    (convenes presides ensuresProperConduct : Prop) : Prop :=
  convenes ∧ presides ∧ ensuresProperConduct

/-- Section 27. Designated vice-chair replaces chair in inability or vacancy. -/
def viceChairReplacementGate
    (designatedViceChair chairUnable chairVacancy : Prop) : Prop :=
  designatedViceChair ∧ (chairUnable ∨ chairVacancy)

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

/-- Section 33. Numbered annual budget and other submission categories; subparagraph 10 is repealed. -/
def executiveReportCategory
    (number : Nat) : Prop :=
  1 ≤ number ∧ number ≤ 9

/-- Section 34. Internal by-law delegation only for eligible council functions. Subparagraph 5 in the exceptions list is repealed. -/
def delegatedExecutivePowerGate
    (withinCouncilJurisdiction delegatedInInternalBylaw statutoryExclusion : Prop) : Prop :=
  withinCouncilJurisdiction ∧ delegatedInInternalBylaw ∧ ¬ statutoryExclusion

/-- Section 34.1. Open-procedure award within amount made available, with one-conforming-tender exception. -/
def executiveOpenContractAwardGate
    (openProcedure withinCityCouncilJurisdiction onlyOneConformingTender : Prop) (price availableAmount : Nat) : Prop :=
  openProcedure ∧ withinCityCouncilJurisdiction ∧ ¬ onlyOneConformingTender ∧ price ≤ availableAmount

/-- Section 34.2. Annual invitation to each borough council for advice and recommendations. -/
def annualBoroughAdviceInvitationGate
    (invitedEveryBoroughCouncil : Prop) (invitationsThisYear : Nat) : Prop :=
  invitedEveryBoroughCouncil ∧ 1 ≤ invitationsThisYear

/-- Section 35. Executive internal by-law can subdelegate statutory powers and eligible city-delegated powers to staff. -/
def executiveSubdelegationGate
    (internalBylaw officerOrEmployee section34_1OrScheduleC cityDelegatedUnder34 cityBylawPermits : Prop) : Prop :=
  internalBylaw ∧ officerOrEmployee ∧ (section34_1OrScheduleC ∨ (cityDelegatedUnder34 ∧ cityBylawPermits))

/-- Section 38. District division applies to a borough whose council members besides borough mayor are all city councillors. -/
def boroughDistrictDivisionRequired
    (allOtherCouncilMembersAreCityCouncillors : Prop) : Prop :=
  allOtherCouncilMembersAreCityCouncillors

/-- Section 17. In Ville-Marie, the city mayor serves as borough mayor. -/
def villeMarieMayoralRule (villeMarie cityMayor : Prop) : Prop :=
  villeMarie ∧ cityMayor

/-- Section 34.1. Inclusive dollar limit for the assistance and property powers in
    subparagraphs 2 and 3. -/
def withinExecutiveAssistanceOrPropertyLimit (amountOrValue : Nat) : Prop :=
  amountOrValue ≤ 150000

end QuebecLaw.MontrealCharter.Provisions001To050
