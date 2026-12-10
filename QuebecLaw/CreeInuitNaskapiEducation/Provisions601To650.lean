import QuebecLaw.CreeInuitNaskapiEducation.Provisions001To050

namespace QuebecLaw.CreeInuitNaskapiEducation.Provisions601To650

open QuebecLaw.CreeInuitNaskapiEducation.Provisions001To050 (Context)

/-- Section 522. Internal election for president and vice-president after three clear days of special notice. -/
def councilOfficersElectionNotice (c : Context) (allMembersDesignatedOrAppointed directorGeneralCalled noticeProperlyNotified intraCouncilElection : Prop) (clearDays : Nat) : Prop :=
  c.sectionApplies "522" ∧
    (allMembersDesignatedOrAppointed ∧ directorGeneralCalled ∧ noticeProperlyNotified ∧ intraCouncilElection ∧ 3 ≤ clearDays)

/-- Section 523. Executive committee scope over ordinary administration and delegated powers. -/
def councilExecutiveAdministration (c : Context) (ordinaryAdministration powerDelegatedByBylaw : Prop) : Prop :=
  c.sectionApplies "523" ∧
    (ordinaryAdministration ∨ powerDelegatedByBylaw)

/-- Section 524. Five-to-seven Executive membership, designation at or within thirty days of election meeting, and concurrent terms. -/
def executiveCommitteeMembership (c : Context) (members daysAfterElectoralMeeting : Nat) (councilPresidentIncluded vicePresidentIncluded otherMembersDesignatedByCouncil concurrentTerms : Prop) : Prop :=
  c.sectionApplies "524" ∧
    (5 ≤ members ∧ members ≤ 7 ∧ daysAfterElectoralMeeting ≤ 30 ∧ councilPresidentIncluded ∧ vicePresidentIncluded ∧ otherMembersDesignatedByCouncil ∧ concurrentTerms)

/-- Section 525. President chairs both bodies and serves ex officio on their committees. -/
def councilPresidentDuties (c : Context) (presidesCouncil presidesExecutive sitsExOfficioOnEstablishedCommittees : Prop) : Prop :=
  c.sectionApplies "525" ∧
    (presidesCouncil ∧ presidesExecutive ∧ sitsExOfficioOnEstablishedCommittees)

/-- Section 526. President's additional casting vote in either body's tie. -/
def councilCastingVote (c : Context) (qualifyingCouncilOrExecutiveVote tied actingPresident : Prop) : Prop :=
  c.sectionApplies "526" ∧
    (qualifyingCouncilOrExecutiveVote ∧ tied ∧ actingPresident)

/-- Section 527. President replacement by available vice-president or Council appointee. -/
def councilPresidentialSubstitution (c : Context) (presidentUnavailable vicePresidentAvailable vicePresidentReplaces councilAppointeeReplaces : Prop) : Prop :=
  c.sectionApplies "527" ∧
    (presidentUnavailable ∧ ((vicePresidentAvailable ∧ vicePresidentReplaces) ∨ (¬ vicePresidentAvailable ∧ councilAppointeeReplaces)))

/-- Section 528. Council establishes services and appoints director-general and other staff. -/
def councilAdministrativeOrganization (c : Context) (servicesCreatedByBylaw functionsSpecified directorAndRequiredStaffAppointed : Prop) : Prop :=
  c.sectionApplies "528" ∧
    (servicesCreatedByBylaw ∧ functionsSpecified ∧ directorAndRequiredStaffAppointed)

/-- Section 529. Core management and oversight role under Council and executive committee. -/
def directorGeneralManagement (c : Context) (subjectToCouncilAndExecutive directsOperations supervisesEmployees implementsBylawsAndDecisions : Prop) : Prop :=
  c.sectionApplies "529" ∧
    (subjectToCouncilAndExecutive ∧ directsOperations ∧ supervisesEmployees ∧ implementsBylawsAndDecisions)

/-- Section 530. Metropolitan directors-general committee constitution and advisory channel. -/
def metropolitanDirectorsCommittee (c : Context) (createdByBylaw directedByDirectorGeneral schoolBoardDirectorsSit advisesDirectorAndCouncil : Prop) : Prop :=
  c.sectionApplies "530" ∧
    (createdByBylaw ∧ directedByDirectorGeneral ∧ schoolBoardDirectorsSit ∧ advisesDirectorAndCouncil)

/-- Section 531. Council bears qualifying expenses. -/
def councilBearsListedExpenses (c : Context) (expenseUnder499Or524 borneByCouncil : Prop) : Prop :=
  c.sectionApplies "531" ∧
    (expenseUnder499Or524 → borneByCouncil)

/-- Section 532. July 1 through June 30 fiscal year. -/
def councilFiscalYear (c : Context) (startYear startMonth startDay endYear endMonth endDay : Nat) : Prop :=
  c.sectionApplies "532" ∧
    (startMonth = 7 ∧ startDay = 1 ∧ endYear = startYear + 1 ∧ endMonth = 6 ∧ endDay = 30)

/-- Section 533. Public meetings at least every two months and majority of members present. -/
def councilOrdinaryMeetingAndDecision (c : Context) (membersPresent votesInFavour monthsBetweenMeetings : Nat) (publicSitting : Prop) : Prop :=
  c.sectionApplies "533" ∧
    (publicSitting ∧ monthsBetweenMeetings ≤ 2 ∧ votesInFavour ≤ membersPresent ∧ membersPresent < 2 * votesInFavour)

/-- Section 534. Authenticity of copies or extracts certified by designated officer. -/
def certifiedCouncilRecordAuthenticity (c : Context) (copyOrExtract concernsCouncilRecord certifiedByDesignatedOfficer : Prop) : Prop :=
  c.sectionApplies "534" ∧
    (copyOrExtract ∧ concernsCouncilRecord ∧ certifiedByDesignatedOfficer)

/-- Section 535. Commissioners council includes both levels of parent representation. -/
def schoolCommissionersCouncil (c : Context) (allCommissioners oneElementaryParentRep oneSecondaryParentRep : Prop) : Prop :=
  c.sectionApplies "535" ∧
    (allCommissioners ∧ oneElementaryParentRep ∧ oneSecondaryParentRep)

/-- Section 536. School elections Act applies to territorial electoral divisions and commissioner elections. -/
def schoolElectionActApplies (c : Context) (electoralDivisionOrElectionOfCommissioners : Prop) : Prop :=
  c.sectionApplies "536" ∧
    (electoralDivisionOrElectionOfCommissioners)

/-- Section 537. Parent representative election under applicable cross-reference. -/
def parentRepresentativeElection (c : Context) (electedUnder52_1 electedUnder544SecondParagraph : Prop) : Prop :=
  c.sectionApplies "537" ∧
    (electedUnder52_1 ∨ electedUnder544SecondParagraph)

/-- Section 543. Default application with modifications and exceptions. -/
def montrealBoardGeneralApplication (c : Context) (schoolBoardCovered inconsistentPartProvision listedExclusion necessaryModifications : Prop) : Prop :=
  c.sectionApplies "543" ∧
    (schoolBoardCovered ∧ ¬ inconsistentPartProvision ∧ ¬ listedExclusion ∧ necessaryModifications)

/-- Section 543.1. Officer and executive election within thirty days of general election. -/
def boardOfficerElectionDeadline (c : Context) (chairViceChairAndExecutiveElected : Prop) (daysAfterGeneralElection : Nat) : Prop :=
  c.sectionApplies "543.1" ∧
    (chairViceChairAndExecutiveElected ∧ daysAfterGeneralElection ≤ 30)

/-- Section 544. Regional and central committees replace ordinary committee when regions or districts created. -/
def regionalParentsCommittees (c : Context) (administrativeRegionsOrDistricts eachRegionHasCommittee centralCommitteeOfDelegates : Prop) : Prop :=
  c.sectionApplies "544" ∧
    (administrativeRegionsOrDistricts → eachRegionHasCommittee ∧ centralCommitteeOfDelegates)

/-- Section 545. Authorized short-term operating loan pending Council payment, with one-year ceiling. -/
def schoolBoardOperatingLoan (c : Context) (pendingCouncilPayment ministerAuthorized conformsToMinisterTerms qualifyingInstrument : Prop) (termYears : Nat) : Prop :=
  c.sectionApplies "545" ∧
    (pendingCouncilPayment ∧ ministerAuthorized ∧ conformsToMinisterTerms ∧ qualifyingInstrument ∧ termYears ≤ 1)

/-- Section 546. Ministerial approval prerequisite to budget effect. -/
def schoolBoardBudgetApproval (c : Context) (ministerApproved : Prop) : Prop :=
  c.sectionApplies "546" ∧
    (ministerApproved)

/-- Section 547. Financial statements to Council within sixty days of school year end. -/
def schoolBoardFinancialStatements (c : Context) (sentToCouncil : Prop) (daysAfterSchoolYearEnd : Nat) : Prop :=
  c.sectionApplies "547" ∧
    (sentToCouncil ∧ daysAfterSchoolYearEnd ≤ 60)

/-- Section 548. Forwarding of proposed arrangements or agreements under referenced provisions. -/
def proposedAgreementForwarding (c : Context) (proposedUnder215Or450 forwardedToCouncil : Prop) : Prop :=
  c.sectionApplies "548" ∧
    (proposedUnder215Or450 → forwardedToCouncil)

/-- Section 557. Archived levy scope, standardized basis and owner liability. -/
def historicMontrealSchoolTaxScope (c : Context) (taxableProperty withinDesignatedSchoolMunicipality basedOnStandardizedAssessment payableByOwner : Prop) : Prop :=
  c.sectionApplies "557" ∧
    (taxableProperty ∧ withinDesignatedSchoolMunicipality ∧ basedOnStandardizedAssessment ∧ payableByOwner)

/-- Section 558. Rate by Council resolution and uniform rate on taxable property. -/
def schoolTaxRateRequirements (c : Context) (councilResolution uniformRate : Prop) : Prop :=
  c.sectionApplies "558" ∧
    (councilResolution ∧ uniformRate)

/-- Section 558.1. Elector approval above six percent of net expense or a rate above $0.25 per $100. -/
def historicSchoolTaxApprovalTrigger (c : Context) (coveredExpenses netExpenses taxRateNumerator taxRateDenominator : Nat) : Prop :=
  c.sectionApplies "558.1" ∧
    (0 < taxRateDenominator ∧ (6 * netExpenses < 100 * coveredExpenses ∨ taxRateDenominator < 400 * taxRateNumerator))

/-- Section 558.2. Net expense basis and exclusion of capitalization fund debt service. -/
def schoolTaxNetExpense (c : Context) (allowableOperatingWithoutCapitalizationDebtService : Prop) : Prop :=
  c.sectionApplies "558.2" ∧
    (allowableOperatingWithoutCapitalizationDebtService)

/-- Section 558.3. Ten-day forwarding rule to municipal clerks. -/
def transmitSchoolTaxResolution (c : Context) (sentTrueCopyToEveryMunicipalClerk : Prop) (daysFromRateResolutionOrElectorApproval : Nat) : Prop :=
  c.sectionApplies "558.3" ∧
    (sentTrueCopyToEveryMunicipalClerk ∧ daysFromRateResolutionOrElectorApproval ≤ 10)

/-- Section 558.4. Application of new limit in two succeeding school years. -/
def electorApprovalNextYearsLimit (c : Context) (approvedByElectors : Prop) (approvedSchoolYear nextSchoolYear : Nat) : Prop :=
  c.sectionApplies "558.4" ∧
    (approvedByElectors ∧ (nextSchoolYear = approvedSchoolYear + 1 ∨ nextSchoolYear = approvedSchoolYear + 2))

/-- Section 558.5. Special immovable levy limited under section 567.12 after approval. -/
def electorApprovedSpecialImmovableRate (c : Context) (approvedUnder567Through567_4 qualifyingImmovable usesLimitIn567_12 : Prop) : Prop :=
  c.sectionApplies "558.5" ∧
    (approvedUnder567Through567_4 ∧ qualifyingImmovable ∧ usesLimitIn567_12)

/-- Section 559. Levy applies to the targeted school year despite different municipal school year. -/
def historicLevySchoolYear (c : Context) (leviedUnder557And558 sameSchoolYear : Prop) : Prop :=
  c.sectionApplies "559" ∧
    (leviedUnder557And558 ∧ sameSchoolYear)

/-- Section 560. Municipal collection under own property tax rules during school year. -/
def municipalSchoolTaxCollection (c : Context) (collectsUsingOwnPropertyTaxRules duringSchoolYear : Prop) : Prop :=
  c.sectionApplies "560" ∧
    (collectsUsingOwnPropertyTaxRules ∧ duringSchoolYear)

/-- Section 561. School tax remittance by April 1 irrespective of collection. -/
def municipalRemittanceDeadline (c : Context) (remittedToCouncil byAprilFirst : Prop) : Prop :=
  c.sectionApplies "561" ∧
    (remittedToCouncil ∧ byAprilFirst)

/-- Section 563. Information transmission in response to qualifying written requests. -/
def schoolTaxInformation (c : Context) (writtenRequest qualifyingMunicipalClerkOrMontrealAssessor requestedInformationDisclosed : Prop) : Prop :=
  c.sectionApplies "563" ∧
    (writtenRequest ∧ qualifyingMunicipalClerkOrMontrealAssessor → requestedInformationDisclosed)

/-- Section 564. Municipal remittance of payments in lieu of school tax within fifteen days. -/
def inLieuTaxRemittance (c : Context) (qualifyingMunicipalityReceipt paidToCouncil : Prop) (daysAfterReceipt : Nat) : Prop :=
  c.sectionApplies "564" ∧
    (qualifyingMunicipalityReceipt → paidToCouncil ∧ daysAfterReceipt ≤ 15)

/-- Section 565. Reciprocal tax adjustment remittances on next prescribed date. -/
def taxAdjustmentRemittance (c : Context) (additionalAmountOwed taxpayerReimbursement municipalityRemitsToCouncil councilRemitsToMunicipality nextAprilJulyOrNovemberFirst : Prop) : Prop :=
  c.sectionApplies "565" ∧
    (nextAprilJulyOrNovemberFirst ∧ (additionalAmountOwed → municipalityRemitsToCouncil) ∧ (taxpayerReimbursement → councilRemitsToMunicipality))

end QuebecLaw.CreeInuitNaskapiEducation.Provisions601To650
