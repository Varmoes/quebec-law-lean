namespace QuebecLaw.MunicipalCode.Provisions721To765

/-- C-27.1, s. 583.3. Deemed approval after second regular sitting without decision. -/
def municipalityDeemedToApproveExpenditureBylaw (authenticatedCopyReceived secondRegularSittingElapsed decisionMadeByDeadline : Prop) : Prop := authenticatedCopyReceived ∧ secondRegularSittingElapsed ∧ ¬ decisionMadeByDeadline

/-- C-27.1, s. 583.4. Principal notice contents. -/
def expenditureBylawNoticeCoreContents (identifiesBylaw amountAndProjectedExpense objectionRights : Prop) : Prop := identifiesBylaw ∧ amountAndProjectedExpense ∧ objectionRights

/-- C-27.1, s. 583.5. Discretion after timely request. -/
def ministerMayRequireExpenditureVoterApproval (requestReceivedWithinArticle583_4Period : Prop) : Prop := requestReceivedWithinArticle583_4Period

/-- C-27.1, s. 584. Jurisdiction over participating municipal territory. -/
def managementBoardTerritorialJurisdiction (municipalityPartyToAgreement : Prop) : Prop := municipalityPartyToAgreement

/-- C-27.1, s. 585. Council membership criterion. -/
def managementBoardDelegateEligible (councillorOfRepresentedMunicipality : Prop) : Prop := councillorOfRepresentedMunicipality

/-- C-27.1, s. 586. First meeting within 60 days after order comes into force. -/
def firstBoardMeetingTimely (daysAfterConstitutingOrder : Nat) : Prop := daysAfterConstitutingOrder ≤ 60

/-- C-27.1, s. 587. Separate or combined officer appointments at first meeting. -/
def firstBoardMeetingOfficerAppointmentsComplete (secretaryAndTreasurerAppointed singleSecretaryTreasurerAppointed : Prop) : Prop := secretaryAndTreasurerAppointed ∨ singleSecretaryTreasurerAppointed

/-- C-27.1, s. 588. Membership majority quorum. -/
def managementBoardQuorum (present total : Nat) : Prop := total < 2 * present ∧ present ≤ total

/-- C-27.1, s. 589. Majority of votes. -/
def managementBoardMajority (support votes : Nat) : Prop := votes < 2 * support ∧ support ≤ votes

/-- C-27.1, s. 590. Chair exemption and conflicts/ethics gates. -/
def boardMemberMustVote (isChair interestPreventsVote ethicsViolationPossible : Prop) : Prop := ¬ isChair ∧ ¬ interestPreventsVote ∧ ¬ ethicsViolationPossible

/-- C-27.1, s. 592. Continuity exception after re-election and timely oath. -/
def boardMemberContinuesAfterCouncilTerm (reelectedAfterTerm requiredOathTimely : Prop) : Prop := reelectedAfterTerm ∧ requiredOathTimely

/-- C-27.1, s. 593. Effective upon written remittance to secretary. -/
def boardResignationEffective (writtenResignationRemittedToSecretary : Prop) : Prop := writtenResignationRemittedToSecretary

/-- C-27.1, s. 594. Thirty-day vacancy filling period. -/
def boardVacancyFilledTimely (daysSinceVacancy : Nat) : Prop := daysSinceVacancy ≤ 30

/-- C-27.1, s. 595. Adapted T-11.001 application for specified compensation. -/
def municipalRemunerationActAppliesToBoard (managementBoardRemunerationAllowanceOrReimbursement : Prop) : Prop := managementBoardRemunerationAllowanceOrReimbursement

/-- C-27.1, s. 596. Appointments for operation. -/
def managementBoardMayAppointOfficers (considersNecessaryForOperation deemsAppointmentAdvisable : Prop) : Prop := considersNecessaryForOperation ∧ deemsAppointmentAdvisable

/-- C-27.1, s. 596.1. Board code adoption and scope. -/
def boardEthicsCodeDutySatisfied (codeAdopted appliesToOfficersAndEmployees : Prop) : Prop := codeAdopted ∧ appliesToOfficersAndEmployees

/-- C-27.1, s. 597. Requested meeting gate. -/
def boardMeetingRequestGate (written addressedToSecretary statesSubjects chairRequested oneThirdOfMembersRequested : Prop) : Prop := written ∧ addressedToSecretary ∧ statesSubjects ∧ (chairRequested ∨ oneThirdOfMembersRequested)

/-- C-27.1, s. 597.1. Remote participation, territory and separate budget-meeting exception gate. Health, safety, disability, pregnancy and parenthood facts, minutes and recording duties remain open. -/
def boardRemoteParticipationAllowed (memberWishes realtimeMutualSightAndHearing inQuebecOrBorderingProvince budgetMeeting budgetMeetingExceptionApplies : Prop) : Prop := memberWishes ∧ realtimeMutualSightAndHearing ∧ inQuebecOrBorderingProvince ∧ (budgetMeeting → budgetMeetingExceptionApplies)

/-- C-27.1, s. 598. Internal management bylaw subject matter. -/
def managementBoardInternalBylawAuthority (concernsInternalManagement : Prop) : Prop := concernsInternalManagement

/-- C-27.1, s. 598.1. Resolution and Québec location. -/
def managementBoardHeadOfficeChangeAllowed (resolution destinationInQuebec : Prop) : Prop := resolution ∧ destinationInQuebec

/-- C-27.1, s. 599. Evidentiary status of approved minutes and certified copies or extracts. -/
def managementBoardMinutesEvidence (minutesMadeBySecretary approvedByBoard certifiedCopyOrExtractOfApprovedMinutesByAuthorizedPerson : Prop) : Prop := (minutesMadeBySecretary ∧ approvedByBoard) ∨ certifiedCopyOrExtractOfApprovedMinutesByAuthorizedPerson

/-- C-27.1, s. 600. Public inspection branch. -/
def managementBoardArchiveInspection (coveredRecordsOrAccounts duringRegularWorkingHours : Prop) : Prop := coveredRecordsOrAccounts ∧ duringRegularWorkingHours

/-- C-27.1, s. 601. Legal acquisition outside jurisdiction for specified water or airport purposes. -/
def outsideTerritoryAcquisitionAuthority (qualifyingWaterOrAirportObject withinOutsideRadiusOf50km agreementOrExpropriation : Prop) : Prop := qualifyingWaterOrAirportObject ∧ withinOutsideRadiusOf50km ∧ agreementOrExpropriation

/-- C-27.1, s. 601.1. Notice trigger for value above $50,000. -/
def nonAuctionAlienationNoticeRequired (notAuctionOrPublicTender : Prop) (valueDollars : Nat) : Prop := notAuctionOrPublicTender ∧ 50000 < valueDollars

/-- C-27.1, s. 601.2. Default prohibition on property mainly for leasing. -/
def mayAcquireOrBuildForPrincipalLeasePurpose (exceptionProvided : Prop) : Prop := exceptionProvided

/-- C-27.1, s. 602. Nonnegative remaining contributions after classified reduction. -/
def municipalContributionAfterSubsidyGiftLegacy (gross eligibleReduction : Nat) : Nat := gross - eligibleReduction

/-- C-27.1, s. 603. Two-thirds adoption threshold. -/
def boardBudgetAdoptedByRequiredMunicipalShare (adopting total : Nat) : Prop := 0 < total ∧ adopting ≤ total ∧ 2 * total ≤ 3 * adopting

/-- C-27.1, s. 604. Deemed prior-year quarter at start of each quarter while current budget is outstanding. Calculation remains open. -/
def priorBudgetQuarterApplies (budgetNotInForceAfterJanuaryFirst startOfThreeMonthPeriod : Prop) : Prop := budgetNotInForceAfterJanuaryFirst ∧ startOfThreeMonthPeriod

/-- C-27.1, s. 605. Submission to each municipality within 15 days. -/
def supplementaryBudgetSubmittedTimely (sentToAllParticipatingMunicipalities : Prop) (elapsedDays : Nat) : Prop := sentToAllParticipatingMunicipalities ∧ elapsedDays ≤ 15

/-- C-27.1, s. 605.1. At least half relative-value approval gate. -/
def boardCoOwnershipBudgetApprovalRequired (ownedRelativeValue allRelativeValue : Nat) : Prop := 0 < allRelativeValue ∧ ownedRelativeValue ≤ allRelativeValue ∧ allRelativeValue ≤ 2 * ownedRelativeValue

/-- C-27.1, s. 606. Competence, bylaw and dual approval for borrowing. -/
def managementBoardBorrowingAllowed (withinCompetence bylaw ministerApproved participatingMunicipalitiesApproved : Prop) : Prop := withinCompetence ∧ bylaw ∧ ministerApproved ∧ participatingMunicipalitiesApproved

/-- C-27.1, s. 607. Required notice items, including written objection rights. -/
def managementBoardBorrowingNoticeCoreContents (identifiesBylaw loanAmountAndUse thirtyDayWrittenObjectionRight : Prop) : Prop := identifiesBylaw ∧ loanAmountAndUse ∧ thirtyDayWrittenObjectionRight

/-- C-27.1, s. 608. Submission once all municipalities approve. -/
def boardMustSendApprovedBorrowingBylaw (allMunicipalitiesApproved : Prop) : Prop := allMunicipalitiesApproved

/-- C-27.1, s. 609. Joint and several capital and interest liability to debt instrument holders. Liability amount remains external. -/
def jointAndSeveralDebtResponsibility (coveredMunicipality holderOfBoardDebtSecurity : Prop) : Prop := coveredMunicipality ∧ holderOfBoardDebtSecurity

/-- C-27.1, s. 610. Both required signatures for management board debt instruments. -/
def boardDebtSignaturesPresent (signedByChair signedByTreasurer : Prop) : Prop := signedByChair ∧ signedByTreasurer

/-- C-27.1, s. 611. Either statutory time for signatories’ offices. -/
def boardDebtSignaturesDeemedValid (chairAndTreasurerInOfficeOnInstrumentDate chairAndTreasurerInOfficeWhenSigned signaturesFromThoseOfficials : Prop) : Prop := signaturesFromThoseOfficials ∧ (chairAndTreasurerInOfficeOnInstrumentDate ∨ chairAndTreasurerInOfficeWhenSigned)

/-- C-27.1, s. 612. Dual cheque signatures. -/
def boardChequeSignaturesPresent (signedByChair signedByTreasurer : Prop) : Prop := signedByChair ∧ signedByTreasurer

/-- C-27.1, s. 613. Reproduced signature authority for listed instruments. -/
def boardSignatureMayBeReproduced (bondNoteDebtSecurityOrCheque : Prop) : Prop := bondNoteDebtSecurityOrCheque

/-- C-27.1, s. 614. Two-thirds vote route for use of surplus subject to applicable agreement. -/
def boardMayUseSurplusForJurisdictionalPurpose (withinBoardJurisdiction industrialAgreementAllows : Prop) (support votesCast : Nat) : Prop := withinBoardJurisdiction ∧ industrialAgreementAllows ∧ 0 < votesCast ∧ support ≤ votesCast ∧ 2 * votesCast ≤ 3 * support

/-- C-27.1, s. 614.1. Reserve bylaw principal contents. -/
def managementBoardReserveBylawCoreContents (purpose amount financing durationIfSpecified surplusAllocation : Prop) : Prop := purpose ∧ amount ∧ financing ∧ durationIfSpecified ∧ surplusAllocation

/-- C-27.1, s. 614.2. Enumerated reserve principal funding sources. -/
def allowableBoardReserveAllocationSource (eligibleSurplus beneficiaryMunicipalityContribution eligibleTariffExcess : Prop) : Prop := eligibleSurplus ∨ beneficiaryMunicipalityContribution ∨ eligibleTariffExcess

/-- C-27.1, s. 614.3. Adapted arts. 606–608 apply except for reserve established to meet a government requirement under legislation. Application details remain external. -/
def borrowingApprovalProceduresApplyToReserve (reserveBylaw governmentRequirementUnderActOrRegulation : Prop) : Prop := reserveBylaw ∧ ¬ governmentRequirementUnderActOrRegulation

/-- C-27.1, s. 614.4. Expenditures before or at reserve closure. -/
def boardReserveExpendituresTimely (forReservePurpose madeByDateReserveCeased : Prop) : Prop := forReservePurpose ∧ madeByDateReserveCeased

end QuebecLaw.MunicipalCode.Provisions721To765
