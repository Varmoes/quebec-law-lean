/-! Partial models for E-2.1 archive positions 49–96. -/

namespace QuebecLaw.HistoricalMunicipalElections.Provisions049To096

/-- Verify the historical edition separately from the repeal date and any saving. -/
def historicalApplicability (verifiedVersion : Prop) (eventDate : Nat)
    (verifiedSaving : Prop) : Prop :=
  verifiedVersion ∧ (eventDate < 19880101 ∨ verifiedSaving)


/-- Section 21.2. Leave starts at later of eligibility and requested date. -/
def leaveStartDate (candidacyOrMembershipDate requestedStart : Nat) : Nat :=
  max candidacyOrMembershipDate requestedStart

/-- Section 21.3. Part-time leave request must specify days or hours. -/
def leaveRequestDetailsMet (applies : Prop) (partTime daysOrHoursSpecified : Prop) : Prop :=
  applies ∧ (partTime → daysOrHoursSpecified)

/-- Section 21.4. Reinstatement on request with prior or better terms. -/
def reinstatementRequired (applies : Prop) (lastLeaveExpired requestedByEmployee : Prop) : Prop :=
  applies ∧ (lastLeaveExpired ∧ requestedByEmployee)

/-- Section 21.5. Prohibited adverse employment action and employer burden for cause. -/
def leaveRetaliationProhibited (applies : Prop) (usedSection211Leave disadvantageBecauseOfLeave provedJustAndSufficientCause : Prop) : Prop :=
  applies ∧ (usedSection211Leave ∧ disadvantageBecauseOfLeave ∧ ¬ provedJustAndSufficientCause)

/-- Section 21.6. Forum differs by collective agreement status. -/
def labourCommissionerRouteAvailable (applies : Prop) (breachOfReinstatementOrRetaliationRule collectiveAgreementApplies : Prop) : Prop :=
  applies ∧ (breachOfReinstatementOrRetaliationRule ∧ ¬ collectiveAgreementApplies)

/-- Section 21.6. Forum differs by collective agreement status. -/
def collectiveAgreementGrievanceAvailable (applies : Prop) (breachOfReinstatementOrRetaliationRule collectiveAgreementApplies : Prop) : Prop :=
  applies ∧ (breachOfReinstatementOrRetaliationRule ∧ collectiveAgreementApplies)

/-- Section 21.7. Up to $1,000 per day for enumerated employer offence, plus costs. -/
def leaveOffenceDailyFineWithinCap (applies : Prop) (qualifyingEmployerOffence : Prop) (dollars : Nat) : Prop :=
  applies ∧ (qualifyingEmployerOffence ∧ dollars ≤ 1000)

/-- Section 23. Official agent and party name. -/
def nominationPartyAndAgentInformationMet (applies : Prop) (partyCandidate authorizedPartyNameIndicated officialAgentNamed : Prop) : Prop :=
  applies ∧ (officialAgentNamed ∧ (partyCandidate → authorizedPartyNameIndicated))

/-- Section 25. Official representative declaration accompanies nomination. -/
def partyCandidateCertificationCompliant (applies : Prop) (authorizedPartyCandidate filedWithNomination affidavitOrAffirmationByOfficialRepresentative certifiesOffice : Prop) : Prop :=
  applies ∧ (authorizedPartyCandidate ∧ filedWithNomination ∧ affidavitOrAffirmationByOfficialRepresentative ∧ certifiesOffice)

/-- Section 28. Party or independent identification, subject to §30. -/
def pollNoticePartyIdentificationMet (applies : Prop) (allCandidatesIndependent partyCandidate partyNamed independentIdentified : Prop) : Prop :=
  applies ∧ (allCandidatesIndependent ∨ ((partyCandidate ∧ partyNamed) ∨ (¬ partyCandidate ∧ independentIdentified)))

/-- Section 30. Exception to §28 for entirely independent slate. -/
def allIndependentPollNoticeException (applies : Prop) (allCandidatesForPollIndependent : Prop) : Prop :=
  applies ∧ (allCandidatesForPollIndependent)

/-- Section 31. Expanded statutory personnel and election definitions for covered regional entity. -/
def regionalEmployeeElectionWithinDivision (applies : Prop) (coveredRegionalEntity officerOrEmployee electionInIncludedMunicipality : Prop) : Prop :=
  applies ∧ (coveredRegionalEntity ∧ officerOrEmployee ∧ electionInIncludedMunicipality)

/-- Section 32. Partisan work ban on covered municipal employees and officers. -/
def municipalPartisanWorkProhibited (applies : Prop) (coveredMunicipalOfficerOrEmployee partisanWorkConnectedToCoveredElection : Prop) : Prop :=
  applies ∧ (coveredMunicipalOfficerOrEmployee ∧ partisanWorkConnectedToCoveredElection)

/-- Section 33. Meeting, contribution and membership exceptions. -/
def section32ParticipationException (applies : Prop) (attendsMeeting lawfulContribution partyMembership : Prop) : Prop :=
  applies ∧ (attendsMeeting ∨ lawfulContribution ∨ partyMembership)

/-- Section 33.1. Offence routes and $5,000 cap excluding costs. -/
def partisanWorkOffenceFineWithinCap (applies : Prop) (section32Contravention qualifyingIntimidationOrThreats : Prop) (dollars : Nat) : Prop :=
  applies ∧ ((section32Contravention ∨ qualifyingIntimidationOrThreats) ∧ dollars ≤ 5000)

/-- Section 33.2. Initial filing deadline and nonfinancial loan disclosure threshold. -/
def initialInterestsStatementTimely (applies : Prop) (writtenFiledWithCouncil : Prop) (daysAfterElectionOrAppointment : Nat) : Prop :=
  applies ∧ (writtenFiledWithCouncil ∧ daysAfterElectionOrAppointment ≤ 60)

/-- Section 33.2. Initial filing deadline and nonfinancial loan disclosure threshold. -/
def loanMustBeDisclosed (applies : Prop) (nonFinancialLender : Prop) (dollars : Nat) : Prop :=
  applies ∧ (nonFinancialLender ∧ 2000 < dollars)

/-- Section 33.3. Annual duty and next sitting disclosure of newly acquired conflicts. -/
def annualInterestsStatementTimely (applies : Prop) (updatedStatementFiled : Prop) (daysAfterAnniversary : Nat) : Prop :=
  applies ∧ (updatedStatementFiled ∧ daysAfterAnniversary ≤ 60)

/-- Section 33.3. Annual duty and next sitting disclosure of newly acquired conflicts. -/
def newInterestNextMeetingDisclosureRequired (applies : Prop) (newInterestCreatesConflict : Prop) : Prop :=
  applies ∧ (newInterestCreatesConflict)

/-- Section 33.4. Temporary bar until filing. -/
def participationSuspendedForLateStatement (applies : Prop) (statementLate filedSince : Prop) : Prop :=
  applies ∧ (statementLate ∧ ¬ filedSince)

/-- Section 33.5. Five years from last-instance judgment. -/
def falseStatementDisqualificationActive (applies : Prop) (knowingFalseOrIncompleteStatement finalDisqualificationJudgment : Prop) (yearsAfterJudgment : Nat) : Prop :=
  applies ∧ (knowingFalseOrIncompleteStatement ∧ finalDisqualificationJudgment ∧ yearsAfterJudgment < 5)

/-- Section 33.6. Return due to Minister after changes. -/
def clerkMustSendCouncilCompositionReturn (applies : Prop) (electionOrOtherCompositionChange : Prop) : Prop :=
  applies ∧ (electionOrOtherCompositionChange)

/-- Section 33.7. Eight-day election notice for vacancy more than 12 months before fixed date. -/
def earlyVacancyElectionNoticeTimely (applies : Prop) (mayorOrCouncillorVacancy requiredNoticePublished : Prop) (monthsUntilFixedElection daysSinceVacancy : Nat) : Prop :=
  applies ∧ (mayorOrCouncillorVacancy ∧ requiredNoticePublished ∧ 12 < monthsUntilFixedElection ∧ daysSinceVacancy ≤ 8)

/-- Section 33.8. Fifteen-day referral to internal council procedure. -/
def mayoralFallbackTimely (applies : Prop) (noMayoralNomination proceededUnder339 : Prop) (daysAfterNominationCutoff : Nat) : Prop :=
  applies ∧ (noMayoralNomination ∧ proceededUnder339 ∧ daysAfterNominationCutoff ≤ 15)

/-- Section 33.9. Internal mayoral vote by secret ballot within 15 days. -/
def internalMayoralElectionTimely (applies : Prop) (mayoralVacancy withinTwelveMonths secretBallot electsCouncillor : Prop) (daysAfterVacancy : Nat) : Prop :=
  applies ∧ (mayoralVacancy ∧ withinTwelveMonths ∧ secretBallot ∧ electsCouncillor ∧ daysAfterVacancy ≤ 15)

/-- Section 33.10. Notice triggers. -/
def clerkMustNotifyMinisterOfElectionFailure (applies : Prop) (requiredPollOmitted requiredNoticeOmitted insufficientMembers lackOfQuorumDueToVacancies : Prop) : Prop :=
  applies ∧ (requiredPollOmitted ∨ requiredNoticeOmitted ∨ insufficientMembers ∨ lackOfQuorumDueToVacancies)

/-- Section 33.11. General loss-of-office grounds remain applicable. -/
def replacementSubjectToGeneralTenureRules (applies : Prop) (electedOrAppointedForRemainingTerm : Prop) : Prop :=
  applies ∧ (electedOrAppointedForRemainingTerm)

/-- Section 33.12. Applies §§33.7–33.11. -/
def annulmentVacancyUsesReplacementRules (applies : Prop) (vacancyCausedByJudgmentAnnullingElection : Prop) : Prop :=
  applies ∧ (vacancyCausedByJudgmentAnnullingElection)

/-- Section 34. Contribution definition and French §34(e) definition of director general as chief electoral officer. -/
def politicalContributionDefinition (applies : Prop) (moneyDonated orFreeServiceOrGoods politicalPurpose toPartyOrCandidate : Prop) : Prop :=
  applies ∧ ((moneyDonated ∨ orFreeServiceOrGoods) ∧ politicalPurpose ∧ toPartyOrCandidate)

/-- Section 34. Contribution definition and French §34(e) definition of director general as chief electoral officer. -/
def frenchDirectorGeneralDefinitionApplies (applies : Prop) (frenchProvisionApplicable : Prop) : Prop :=
  applies ∧ (frenchProvisionApplicable)

/-- Section 34.1. Adapted E-3.2 sections 9, 10 and 12–15 apply. -/
def formerElectionActRulesApply (applies : Prop) (chapterContext listedFormerE32Provision : Prop) : Prop :=
  applies ∧ (chapterContext ∧ listedFormerE32Provision)

/-- Section 34.2. General power to delegate and publication. -/
def generalDelegationPublicationCompliant (applies : Prop) (directorGeneralDelegation delegateDesignated gazettePublished : Prop) : Prop :=
  applies ∧ (directorGeneralDelegation ∧ delegateDesignated ∧ gazettePublished)

/-- Section 35. Two fee categories excluded from contributions. -/
def naturalPersonMembershipPaymentExcluded (applies : Prop) (annualMembershipPayment naturalPerson : Prop) (dollars : Nat) : Prop :=
  applies ∧ (annualMembershipPayment ∧ naturalPerson ∧ dollars ≤ 25)

/-- Section 35. Two fee categories excluded from contributions. -/
def congressOrPoliticalEventFeeExcluded (applies : Prop) (congressRegistrationOrPoliticalEventAdmission : Prop) (dollars : Nat) : Prop :=
  applies ∧ (congressRegistrationOrPoliticalEventAdmission ∧ dollars ≤ 25)

/-- Section 36. Authorization required for solicitation, collection or expenditure. -/
def campaignFinancialActivityProhibited (applies : Prop) (politicalPartyOrCandidate solicitsCollectsOrExpends authorized : Prop) : Prop :=
  applies ∧ (politicalPartyOrCandidate ∧ solicitsCollectsOrExpends ∧ ¬ authorized)

/-- Section 37. Authorization from director general or properly authorized delegate. -/
def directorGeneralAuthorizationRequired (applies : Prop) (partyOrIndependentCandidate plansCoveredFinancialActivity : Prop) : Prop :=
  applies ∧ (partyOrIndependentCandidate ∧ plansCoveredFinancialActivity)

/-- Section 38. Representative designated by party leader or independent candidate. -/
def officialRepresentativeRequiredForAuthorization (applies : Prop) (partyOrIndependentCandidate seeksAuthorization : Prop) : Prop :=
  applies ∧ (partyOrIndependentCandidate ∧ seeksAuthorization)

/-- Section 39. One official representative, at most one delegate per district with written approval. -/
def partyRepresentativeAndDelegateCounts (applies : Prop) (authorizedPartyDelegateAppointed writtenLeaderApproval : Prop) (representatives districtDelegates : Nat) : Prop :=
  applies ∧ (representatives = 1 ∧ districtDelegates ≤ 1 ∧ (authorizedPartyDelegateAppointed → writtenLeaderApproval))

/-- Section 40. Section 97 disqualification carries over. -/
def representativeAndDelegateIneligible (applies : Prop) (cannotBeOfficialAgentUnder97 : Prop) : Prop :=
  applies ∧ (cannotBeOfficialAgentUnder97)

/-- Section 41. Written resignation to both recipients. -/
def representativeResignationCompliant (applies : Prop) (officialRepresentativeOrDelegate writtenNoticeToAppointer writtenNoticeToDirectorGeneral : Prop) : Prop :=
  applies ∧ (officialRepresentativeOrDelegate ∧ writtenNoticeToAppointer ∧ writtenNoticeToDirectorGeneral)

/-- Section 42. Prompt replacement and notice. -/
def representativeReplacementDutyMet (applies : Prop) (authorizedActorLostRepresentative promptlyDesignated notifiedDirectorGeneral : Prop) : Prop :=
  applies ∧ (authorizedActorLostRepresentative ∧ promptlyDesignated ∧ notifiedDirectorGeneral)

/-- Section 43. Three qualification routes; district and councillor office thresholds each one-third, supplied as findings. -/
def partyAuthorizationThresholdMet (applies : Prop) (writtenLeaderApplication previousSuccessfulCandidate previousDistrictThreshold conventionLeader nextCouncillorOfficeThreshold : Prop) : Prop :=
  applies ∧ (writtenLeaderApplication ∧ (previousSuccessfulCandidate ∨ previousDistrictThreshold ∨ (conventionLeader ∧ nextCouncillorOfficeThreshold)))

/-- Section 44. Six application information categories. -/
def partyApplicationInformationComplete (applies : Prop) (partyName communicationAndBooksAddresses officialRepresentativeAndDelegates leaderInformation permanentOfficeIfAny municipality : Prop) : Prop :=
  applies ∧ (partyName ∧ communicationAndBooksAddresses ∧ officialRepresentativeAndDelegates ∧ leaderInformation ∧ permanentOfficeIfAny ∧ municipality)

/-- Section 45. Sworn funds statement and remittance of collected amounts violating the division. -/
def newPartyFundsDeclarationCompliant (applies : Prop) (section43cParty swornFundsStatement unlawfulCollectionsRemitted : Prop) : Prop :=
  applies ∧ (section43cParty ∧ swornFundsStatement ∧ unlawfulCollectionsRemitted)

/-- Section 46. Mandatory authorization and name restrictions. -/
def partyAuthorizationMustBeGranted (applies : Prop) (sections44And45ConditionsMet includesIndependent misleadingAsToContributionRecipient : Prop) : Prop :=
  applies ∧ (sections44And45ConditionsMet ∧ ¬ includesIndependent ∧ ¬ misleadingAsToContributionRecipient)

/-- Section 47. Mandatory authorization on complete independent application. -/
def independentAuthorizationRequired (applies : Prop) (independent writtenApplication candidateAndMunicipalityInformation correspondenceAndFinancialRecordAddresses officialRepresentativeInformation : Prop) : Prop :=
  applies ∧ (independent ∧ writtenApplication ∧ candidateAndMunicipalityInformation ∧ correspondenceAndFinancialRecordAddresses ∧ officialRepresentativeInformation)

/-- Section 48. Ordinary authority through day before poll, debt-only afterward. -/
def independentContributionAuthority (applies : Prop) (authorized sameMunicipality beforePollingDay afterPollingDay onlyPayingConformingElectionDebt : Prop) : Prop :=
  applies ∧ (authorized ∧ sameMunicipality ∧ (beforePollingDay ∨ (afterPollingDay ∧ onlyPayingConformingElectionDebt)))

/-- Section 49. Registers include material from sections 44 and 47. -/
def authorizationRegistersCompliant (applies : Prop) (directorGeneralKeepsRegisters recordsAuthorizedPartiesAndIndependentCandidates requiredInformation : Prop) : Prop :=
  applies ∧ (directorGeneralKeepsRegisters ∧ recordsAuthorizedPartiesAndIndependentCandidates ∧ requiredInformation)

end QuebecLaw.HistoricalMunicipalElections.Provisions049To096
