/-! Partial models for E-3.3 archive positions 81–160. -/

namespace QuebecLaw.ProvincialElections.Provisions081To160

/-- Section 40.12.14. Written grounds and opportunity to make observations within 20 days. -/
def adverseListNoticeRequired (applies : Prop) (strikingOrRefusingEntry personPresent statutoryException : Prop) : Prop :=
  applies ∧ (strikingOrRefusingEntry ∧ ¬ personPresent ∧ ¬ statutoryException)

/-- Section 40.12.14. Written grounds and opportunity to make observations within 20 days. -/
def adverseListNoticeMeetsSelectedRequirements (applies : Prop) (written groundsStated anOpportunityToRespondWithin20Days : Prop) : Prop :=
  applies ∧ (written ∧ groundsStated ∧ anOpportunityToRespondWithin20Days)

/-- Section 40.12.15. Three notice exceptions, with statutory source or proof verified. -/
def writtenListNoticeCanBeOmitted (applies : Prop) (confirmedIneligible toBoardReportedMoved proofOfDisqualificationOrDeath : Prop) : Prop :=
  applies ∧ (confirmedIneligible ∨ toBoardReportedMoved ∨ proofOfDisqualificationOrDeath)

/-- Section 40.12.16. Ten clear days for requested appearance. -/
def requestedHearingNoticeTimely (applies : Prop) (recipientRequestedAppearance validWrittenNotice : Prop) (clearDays : Nat) : Prop :=
  applies ∧ (recipientRequestedAppearance ∧ validWrittenNotice ∧ 10 ≤ clearDays)

/-- Section 40.12.17. Immediate notice of decision, grounds and review route with 20-day deadline. -/
def absentDecisionNoticeRequirementsMet (applies : Prop) (absentElector immediateWrittenNotice groundsAndReviewProcedure states20DayReviewLimit : Prop) : Prop :=
  applies ∧ (absentElector ∧ immediateWrittenNotice ∧ groundsAndReviewProcedure ∧ states20DayReviewLimit)

/-- Section 40.12.19. Immediate communication and correction of final decisions. -/
def permanentListCorrectionRequired (applies : Prop) (finalBoardDecision electoralOfficerNotified : Prop) : Prop :=
  applies ∧ (finalBoardDecision ∧ electoralOfficerNotified)

/-- Section 40.12.20. Suspension in concerned division until statutory notice. -/
def permanentBoardSuspendedForByElection (applies : Prop) (orderIssued affectedDivision section380NoticePublished : Prop) : Prop :=
  applies ∧ (orderIssued ∧ affectedDivision ∧ ¬ section380NoticePublished)

/-- Section 40.12.21. Suspension until C-64.1 Appendix 2 section 380 notice. -/
def permanentBoardSuspendedForReferendum (applies : Prop) (referendumWrit issuedResultsNotice : Prop) : Prop :=
  applies ∧ (referendumWrit ∧ ¬ issuedResultsNotice)

/-- Section 40.12.22. Municipal election or referendum interval. -/
def permanentBoardSuspendedForMunicipalProcess (applies : Prop) (territoryConcerned statutoryStartReached applicableEndReached : Prop) : Prop :=
  applies ∧ (territoryConcerned ∧ statutoryStartReached ∧ ¬ applicableEndReached)

/-- Section 40.12.23. Territorial suspension under E-2.3 §§51 and 163 or I-13.3 §§347 and 351. -/
def permanentBoardSuspendedForSchoolProcess (applies : Prop) (territoryConcerned triggeringNoticeOrFiling applicableNoticeOrTabling : Prop) : Prop :=
  applies ∧ (territoryConcerned ∧ triggeringNoticeOrFiling ∧ ¬ applicableNoticeOrTabling)

/-- Section 40.12.24. General election order ends appointments regardless of instrument date. -/
def permanentBoardTermsEnd (applies : Prop) (generalElectionOrderIssued : Prop) : Prop :=
  applies ∧ (generalElectionOrderIssued)

/-- Section 40.13. Qualification measured at last enumeration day. -/
def electorMayBeEnumerated (applies : Prop) (qualifiedOnLastEnumerationDay : Prop) : Prop :=
  applies ∧ (qualifiedOnLastEnumerationDay)

/-- Section 40.14. Two-person team. -/
def enumerationTeamSize (applies : Prop) (enumerators : Nat) : Prop :=
  applies ∧ (enumerators = 2)

/-- Section 40.15. Appointment by returning officer. -/
def enumeratorAppointmentAuthorized (applies : Prop) (appointedByReturningOfficer : Prop) : Prop :=
  applies ∧ (appointedByReturningOfficer)

/-- Section 40.19. Posting and transmission. -/
def enumeratorListPublicationMet (applies : Prop) (postedAtReturningOffice transmittedToRequiredRecipients : Prop) : Prop :=
  applies ∧ (postedAtReturningOffice ∧ transmittedToRequiredRecipients)

/-- Section 40.20. Directives supplied before first day. -/
def enumerationDirectivesDistributedTimely (applies : Prop) (officialDirectivesGiven byDayBeforeEnumeration : Prop) : Prop :=
  applies ∧ (officialDirectivesGiven ∧ byDayBeforeEnumeration)

/-- Section 40.21. Joint work and disagreement referral. -/
def enumeratorTeamProcessCompliant (applies : Prop) (workedTogether disagreement referredToReturningOfficer : Prop) : Prop :=
  applies ∧ (workedTogether ∧ (disagreement → referredToReturningOfficer))

/-- Section 40.22. Default two visits on different days, daytime and evening, with first-visit completeness exception and return card. -/
def enumerationVisitRequirementsMet (applies : Prop) (firstVisitCoveredAllQualifiedElectors twoVisitsPrescribedWindowsDifferentDays noAnswerFirstVisit leftSecondVisitCard : Prop) : Prop :=
  applies ∧ ((firstVisitCoveredAllQualifiedElectors ∨ twoVisitsPrescribedWindowsDifferentDays) ∧ (noAnswerFirstVisit → leftSecondVisitCard))

/-- Section 40.23. Domicile request by elector or authorized alternate present. -/
def enumerationRequestValid (applies : Prop) (atElectorDomicile electorRequests electorAbsentOrUnable qualifiedElectorPresentRequests : Prop) : Prop :=
  applies ∧ (atElectorDomicile ∧ (electorRequests ∨ (electorAbsentOrUnable ∧ qualifiedElectorPresentRequests)))

/-- Section 40.24. Citizenship, age and six-month domicile at last day. -/
def enumerationBasicQualificationsChecked (applies : Prop) (canadianCitizen : Prop) (age quebecDomicileMonths : Nat) : Prop :=
  applies ∧ (canadianCitizen ∧ 18 ≤ age ∧ 6 ≤ quebecDomicileMonths)

/-- Section 40.25. Individual slip and required data, subject to missing-detail rule. -/
def enumerationSlipDataCompliant (applies : Prop) (individualSlip listsNameAddressSexAndBirthDate qualifiedAndDomiciledAtAddress : Prop) : Prop :=
  applies ∧ (individualSlip ∧ listsNameAddressSexAndBirthDate ∧ qualifiedAndDomiciledAtAddress)

/-- Section 40.26. Missing date of birth or requested ID alone does not justify refusal. -/
def enumerationRefusalBarFromMissingProofAlone (applies : Prop) (soleGroundMissingBirthDateOrRequestedID : Prop) : Prop :=
  applies ∧ (soleGroundMissingBirthDateOrRequestedID)

/-- Section 40.27. Signed declaration or recorded oral substitute. -/
def enumerationTruthDeclarationCompliant (applies : Prop) (signedTruthDeclaration unableOrRefusesToSign oralDeclaration recordedOnSlip : Prop) : Prop :=
  applies ∧ (signedTruthDeclaration ∨ (unableOrRefusesToSign ∧ oralDeclaration ∧ recordedOnSlip))

/-- Section 40.28. Sign slip and leave domicile copy. -/
def enumerationSlipCompletionMet (applies : Prop) (enumeratorsSigned copyLeftAtDomicile : Prop) : Prop :=
  applies ∧ (enumeratorsSigned ∧ copyLeftAtDomicile)

/-- Section 40.29. Report reasonable eligibility concern after entry. -/
def postEntryConcernReportRequired (applies : Prop) (afterEntry reasonableGroundsNotEntitled : Prop) : Prop :=
  applies ∧ (afterEntry ∧ reasonableGroundsNotEntitled)

/-- Section 40.30. Enumerators list specified vacant, refused, partly ineligible or other covered addresses. -/
def enumerationExceptionsListRequired (applies : Prop) (enumerationPerformed : Prop) : Prop :=
  applies ∧ (enumerationPerformed)

/-- Section 40.31. Special enumeration procedure at covered premises, agreed with responsible person. -/
def institutionEnumerationProcedureAvailable (applies : Prop) (placeUnder1351 arrangementWithResponsiblePerson : Prop) : Prop :=
  applies ∧ (placeUnder1351 ∧ arrangementWithResponsiblePerson)

/-- Section 40.32. Responsible person allows and facilitates access. -/
def enumerationPremisesAccessDuty (applies : Prop) (placeUnder1351 enumeratorsExercisingFunctions : Prop) : Prop :=
  applies ∧ (placeUnder1351 ∧ enumeratorsExercisingFunctions)

/-- Section 40.33. Return by last enumeration day. -/
def enumerationSlipReturnTimely (applies : Prop) (completedSlipsAndAnyReportsReturned byLastDay : Prop) : Prop :=
  applies ∧ (completedSlipsAndAnyReportsReturned ∧ byLastDay)

/-- Section 40.34. Returning officer computerizes enumerated data. -/
def registeredElectorDataComputerized (applies : Prop) (enteredByEnumerators dataComputerizedByReturningOfficer : Prop) : Prop :=
  applies ∧ (enteredByEnumerators ∧ dataComputerizedByReturningOfficer)

/-- Section 40.35. Transmit list for comparison of matching entries. -/
def computerizedListTransmissionRequired (applies : Prop) (computerizedListPrepared : Prop) : Prop :=
  applies ∧ (computerizedListPrepared)

/-- Section 40.36. Verify matches unless known to concern different electors. -/
def possibleDuplicateVerificationRequired (applies : Prop) (sameNameAndBirthDate certainDifferentElectors : Prop) : Prop :=
  applies ∧ (sameNameAndBirthDate ∧ ¬ certainDifferentElectors)

/-- Section 40.37. Record timing, format and regulated recipients. -/
def postEnumerationAuthorizedTransmissionTimely (applies : Prop) (properRecipients properFormat accompanyingExceptionsList byFollowingTuesday : Prop) : Prop :=
  applies ∧ (properRecipients ∧ properFormat ∧ accompanyingExceptionsList ∧ byFollowingTuesday)

/-- Section 40.38. Adapted application except §§220–228. -/
def adHocRevisionUsesElectionPeriodRule (applies : Prop) (adHocRevision coveredElectionPeriodRule notSection220To228 : Prop) : Prop :=
  applies ∧ (adHocRevision ∧ coveredElectionPeriodRule ∧ notSection220To228)

/-- Section 40.38.1. January, April, September list distribution and embargoes. -/
def periodicListTransmissionAllowed (applies : Prop) (scheduledMonth eligibleRecipient recipientTerritoryRespected duringElectionOrReferendum withinThreeMonthPostPollExclusion : Prop) : Prop :=
  applies ∧ (scheduledMonth ∧ eligibleRecipient ∧ recipientTerritoryRespected ∧ ¬ duringElectionOrReferendum ∧ ¬ withinThreeMonthPostPollExclusion)

/-- Section 40.38.2. Form, selected fields and statutory disclosure exclusions. -/
def transmittedListContainsRequiredPermittedFields (applies : Prop) (computerFormInDuplicate respectsPrivacyExclusions containsRequiredFieldsAndOutsideAddressIfApplicable : Prop) : Prop :=
  applies ∧ (computerFormInDuplicate ∧ respectsPrivacyExclusions ∧ containsRequiredFieldsAndOutsideAddressIfApplicable)

/-- Section 40.38.3. Confidentiality warning, penalties and written protective undertaking. -/
def confidentialListDisclosureRequirements (applies : Prop) (warningAndPenaltiesStated writtenRecipientUndertakingToProtectAndLimitUse : Prop) : Prop :=
  applies ∧ (warningAndPenaltiesStated ∧ writtenRecipientUndertakingToProtectAndLimitUse)

/-- Section 40.38.4. Use by authorized actor in administrative inspection, inquiry or proceeding. -/
def listUseForAdministrationAuthorized (applies : Prop) (officialOrLawfulDesignee permanentList informationUsedInCoveredProceeding : Prop) : Prop :=
  applies ∧ (officialOrLawfulDesignee ∧ permanentList ∧ informationUsedInCoveredProceeding)

/-- Section 40.39. Nonpublic classification within A-2.1. -/
def electorInformationClassifiedNonpublic (applies : Prop) (informationRelatesToElector : Prop) : Prop :=
  applies ∧ (informationRelatesToElector)

/-- Section 40.40. Return originals and destroy other supporting records after use. -/
def supportDocumentDispositionCompliant (applies : Prop) (processingComplete original returnedOriginal destroyedOther : Prop) : Prop :=
  applies ∧ (processingComplete ∧ ((original ∧ returnedOriginal) ∨ (¬ original ∧ destroyedOther)))

/-- Section 40.41. Bars other purposes and unauthorized communication. -/
def electorInformationHandlingProhibited (applies : Prop) (electorInformation outsidePermittedPurpose communicatedToUnauthorizedPerson : Prop) : Prop :=
  applies ∧ (electorInformation ∧ (outsidePermittedPurpose ∨ communicatedToUnauthorizedPerson))

/-- Section 40.42. Consent or verified statutory communication purpose. -/
def chiefElectoralOfficerCommunicationGate (applies : Prop) (personalPermanentListInformation consent authorizedStatutoryPurpose : Prop) : Prop :=
  applies ∧ (personalPermanentListInformation ∧ (consent ∨ authorizedStatutoryPurpose))

/-- Section 40.43. Destruction and sixty-day attestation. -/
def withdrawnEntityDestructionAttestationTimely (applies : Prop) (authorizationWithdrawn recordsDestroyed signedPrescribedAttestationSent : Prop) (daysAfterWithdrawal : Nat) : Prop :=
  applies ∧ (authorizationWithdrawn ∧ recordsDestroyed ∧ signedPrescribedAttestationSent ∧ daysAfterWithdrawal ≤ 60)

/-- Section 40.44. Sixty-day attestation using applicable authorization-dependent trigger. -/
def unelectedCandidateDestructionAttestationTimely (applies : Prop) (unelected recordsDestroyed signedPrescribedAttestationSent applicableTriggerVerified : Prop) (daysAfterTrigger : Nat) : Prop :=
  applies ∧ (unelected ∧ recordsDestroyed ∧ signedPrescribedAttestationSent ∧ applicableTriggerVerified ∧ daysAfterTrigger ≤ 60)

/-- Section 40.45. Former Member destruction and sixty-day attestation in covered events. -/
def formerMemberDestructionAttestationTimely (applies : Prop) (completedTermWithoutRunningOrNondeathVacancy recordsDestroyed signedPrescribedAttestationSent : Prop) (daysAfterEndOrVacancy : Nat) : Prop :=
  applies ∧ (completedTermWithoutRunningOrNondeathVacancy ∧ recordsDestroyed ∧ signedPrescribedAttestationSent ∧ daysAfterEndOrVacancy ≤ 60)

/-- Section 41. Authorization required before covered financial activity. -/
def politicalFinanceAuthorizationRequired (applies : Prop) (coveredEntity seeksContributionsExpensesOrLoans : Prop) : Prop :=
  applies ∧ (coveredEntity ∧ seeksContributionsExpensesOrLoans)

/-- Section 42. Appointment of representative in writing. -/
def authorizedEntityRepresentativeDesignated (applies : Prop) (seekingAuthorization designationInWriting competentDesignator : Prop) : Prop :=
  applies ∧ (seekingAuthorization ∧ designationInWriting ∧ competentDesignator)

/-- Section 43. One official representative. -/
def officialRepresentativeCountMet (applies : Prop) (officialRepresentatives : Nat) : Prop :=
  applies ∧ (officialRepresentatives = 1)

/-- Section 44. Chief Electoral Officer can take new divisions into account upon publication. -/
def newElectoralDivisionsMayBeUsedForAuthorization (applies : Prop) (gazetteListPublished : Prop) : Prop :=
  applies ∧ (gazetteListPublished)

/-- Section 45. Selected disqualifications. -/
def officialRepresentativeRoleEligibility (applies : Prop) (qualifiedElector candidateOrPartyLeader electionOfficerOrEmployee : Prop) : Prop :=
  applies ∧ (qualifiedElector ∧ ¬ candidateOrPartyLeader ∧ ¬ electionOfficerOrEmployee)

/-- Section 45.1. Training within 30 days. -/
def politicalFinanceTrainingTimely (applies : Prop) (coveredRole trainingGivenByChiefElectoralOfficer completed : Prop) (daysAfterAppointment : Nat) : Prop :=
  applies ∧ (coveredRole ∧ trainingGivenByChiefElectoralOfficer ∧ completed ∧ daysAfterAppointment ≤ 30)

/-- Section 46. Thirty-day financial report with vouchers. -/
def resignedRepresentativeFinancialReportTimely (applies : Prop) (officialRepresentative resigned reportWithVouchersForTerm : Prop) (daysAfterResignation : Nat) : Prop :=
  applies ∧ (officialRepresentative ∧ resigned ∧ reportWithVouchersForTerm ∧ daysAfterResignation ≤ 30)

/-- Section 47. One hundred qualifying supporting members, at least two candidates each general election, $500 deposit. -/
def partyAuthorizationApplicationEvidenceMet (applies : Prop) (supportRecordsComplete writtenCandidateUndertaking : Prop) (members committedCandidates depositDollars : Nat) : Prop :=
  applies ∧ (supportRecordsComplete ∧ writtenCandidateUndertaking ∧ 100 ≤ members ∧ 2 ≤ committedCandidates ∧ depositDollars = 500)

/-- Section 47.1. Written pre-application name reservation up to six months, subject to §50. -/
def partyNameReservationApplicationEligible (applies : Prop) (priorToAuthorizationApplication written nameTestsMet : Prop) (durationMonths : Nat) : Prop :=
  applies ∧ (priorToAuthorizationApplication ∧ written ∧ nameTestsMet ∧ durationMonths ≤ 6)

/-- Section 48. Six required particulars categories. -/
def partyApplicationContentsMet (applies : Prop) (partyName communicationAddresses recordkeepingAddresses representativeContacts leaderAndTwoOfficerContacts coveredOfficeAddresses : Prop) : Prop :=
  applies ∧ (partyName ∧ communicationAddresses ∧ recordkeepingAddresses ∧ representativeContacts ∧ leaderAndTwoOfficerContacts ∧ coveredOfficeAddresses)

/-- Section 49. Funds affidavit and remittance of nonconforming receipts after April 1, 1978. -/
def partyApplicationFundsDisclosureMet (applies : Prop) (leaderAffidavit fundsAndPostCutoffComplianceDisclosed noncompliantFundsRemitted : Prop) : Prop :=
  applies ∧ (leaderAffidavit ∧ fundsAndPostCutoffComplianceDisclosed ∧ noncompliantFundsRemitted)

/-- Section 50. Mandatory grant with independent-name and confusing similarity exceptions. -/
def partyAuthorizationMustBeGranted (applies : Prop) (conditions47To49Met includesIndependent substantiallySameName likelyToMislead : Prop) : Prop :=
  applies ∧ (conditions47To49Met ∧ ¬ includesIndependent ∧ ¬ (substantiallySameName ∧ likelyToMislead))

/-- Section 51. Two officers certify resolution and name standards apply. -/
def partyRenameApplicationMeetsSelectedConditions (applies : Prop) (writtenByLeader resolutionCompliesWithBylaws nameTestsMet : Prop) (certifyingOfficers : Nat) : Prop :=
  applies ∧ (writtenByLeader ∧ resolutionCompliesWithBylaws ∧ nameTestsMet ∧ 2 ≤ certifyingOfficers)

/-- Section 51.1. At least one hundred qualified members holding valid cards. -/
def authorizedPartyMemberMinimumMet (applies : Prop) (qualifiedMembersWithValidCards : Nat) : Prop :=
  applies ∧ (100 ≤ qualifiedMembersWithValidCards)

/-- Section 51.2. Annual qualifying member list by April 30. -/
def annualPartyMembershipListTimely (applies : Prop) (listOfOneHundredQualifyingMembers sentToChiefElectoralOfficer byApril30 : Prop) : Prop :=
  applies ∧ (listOfOneHundredQualifyingMembers ∧ sentToChiefElectoralOfficer ∧ byApril30)

/-- Section 52. Authority authorization application requirements. -/
def partyAuthorityApplicationEligible (applies : Prop) (authorizedParty writtenApplication fromLeaderOrWrittenDesignee requiredParticulars : Prop) : Prop :=
  applies ∧ (authorizedParty ∧ writtenApplication ∧ fromLeaderOrWrittenDesignee ∧ requiredParticulars)

/-- Section 53. Party leaders advise chief electoral officer. -/
def partiesMustInformOfficerOfMerger (applies : Prop) (authorizedParties wishToMerge : Prop) : Prop :=
  applies ∧ (authorizedParties ∧ wishToMerge)

/-- Section 54. Joint written notice with resulting party name and particulars. -/
def mergerNoticeMeetsCoreConditions (applies : Prop) (joint written resultingPartyName requiredResultingPartyInfo : Prop) : Prop :=
  applies ∧ (joint ∧ written ∧ resultingPartyName ∧ requiredResultingPartyInfo)

/-- Section 56. Former entities cease and are replaced upon merger. -/
def mergerEntitySuccession (applies : Prop) (mergerEffective previouslyExistingPartyOrAuthority : Prop) : Prop :=
  applies ∧ (mergerEffective ∧ previouslyExistingPartyOrAuthority)

/-- Section 57. Dual publication and representative identification. -/
def mergerNoticePublicationCompliant (applies : Prop) (gazettePublished postedToOfficerWebsite requiredRepresentativesNamed : Prop) : Prop :=
  applies ∧ (gazettePublished ∧ postedToOfficerWebsite ∧ requiredRepresentativesNamed)

/-- Section 58. Financial statements for elapsed post-merger period. -/
def mergerFinancialStatementsTimely (applies : Prop) (postMergerPartialFiscalYear statutoryFollowingYearDeadlinesMet : Prop) : Prop :=
  applies ∧ (postMergerPartialFiscalYear ∧ statutoryFollowingYearDeadlinesMet)

/-- Section 59. Grant on written complete application. -/
def independentAuthorizationRequired (applies : Prop) (independentCandidate writtenApplication requiredInformationProvided : Prop) : Prop :=
  applies ∧ (independentCandidate ∧ writtenApplication ∧ requiredInformationProvided)

/-- Section 59.1. Early application windows and one hundred division electors. -/
def prospectiveIndependentApplicationMeetsTimingAndSupport (applies : Prop) (elector undertakingToRun generalRouteAfterThreeYears byElectionRouteSeatVacant requiredParticularsAndSupportRecords : Prop) (supportingDivisionElectors : Nat) : Prop :=
  applies ∧ (elector ∧ undertakingToRun ∧ (generalRouteAfterThreeYears ∨ byElectionRouteSeatVacant) ∧ requiredParticularsAndSupportRecords ∧ 100 ≤ supportingDivisionElectors)

/-- Section 60. Contribution authority through poll and unelected debt-only route afterward. -/
def independentRepresentativeMayCollect (applies : Prop) (authorizedOfficialRepresentative throughPollingDay afterPollingDay candidateUnelected onlyElectionExpenseDebtPayment : Prop) : Prop :=
  applies ∧ (authorizedOfficialRepresentative ∧ (throughPollingDay ∨ (afterPollingDay ∧ candidateUnelected ∧ onlyElectionExpenseDebtPayment)))

/-- Section 61. Unelected expiry December 31 following year; elected expiry on ceasing independent status, subject to renewed candidacy. -/
def unelectedAuthorizationExpiryYear (electionYear : Nat) : Nat :=
  electionYear + 1

/-- Section 61. Unelected expiry December 31 following year; elected expiry on ceasing independent status, subject to renewed candidacy. -/
def electedIndependentAuthorizationEnds (applies : Prop) (ceasesSittingAsIndependent runsAgainAsIndependent : Prop) : Prop :=
  applies ∧ (ceasesSittingAsIndependent ∧ ¬ runsAgainAsIndependent)

/-- Section 62. Debt-only contribution authority following withdrawal. -/
def withdrawnIndependentDebtCollectionPermitted (applies : Prop) (authorizedIndependentWithdrawsBeforePoll solePurposePayingPreWithdrawalElectionDebts : Prop) : Prop :=
  applies ∧ (authorizedIndependentWithdrawsBeforePoll ∧ solePurposePayingPreWithdrawalElectionDebts)

/-- Section 62.1. Written application and adjusted particulars. -/
def laterIndependentMemberApplicationCompliant (applies : Prop) (notElectedAsIndependent becameIndependent written adjustedSection59Information : Prop) : Prop :=
  applies ∧ (notElectedAsIndependent ∧ becameIndependent ∧ written ∧ adjustedSection59Information)

/-- Section 63. Reasons and hearing opportunity before refusal. -/
def authorizationRefusalProcessCompliant (applies : Prop) (intendsRefusal reasonsGiven opportunityToBeHeard : Prop) : Prop :=
  applies ∧ (intendsRefusal ∧ reasonsGiven ∧ opportunityToBeHeard)

/-- Section 64. Notice in Gazette and on website with names. -/
def authorizationPublicationCompliant (applies : Prop) (gazetteNotice websiteNotice requiredRepresentativesNamed : Prop) : Prop :=
  applies ∧ (gazetteNotice ∧ websiteNotice ∧ requiredRepresentativesNamed)

/-- Section 65. Timely written updates by authorized actor. -/
def registerUpdateRequirementMet (applies : Prop) (authorizedEntity changeReportedPromptly inWriting byAuthorizedActor : Prop) : Prop :=
  applies ∧ (authorizedEntity ∧ changeReportedPromptly ∧ inWriting ∧ byAuthorizedActor)

/-- Section 65.1. Initial by-laws due within six months. -/
def partyBylawsSubmissionTimely (applies : Prop) (copyOfBylawsDulyAdoptedAtGeneralMeeting submittedToChiefElectoralOfficer : Prop) (monthsAfterAuthorization : Nat) : Prop :=
  applies ∧ (copyOfBylawsDulyAdoptedAtGeneralMeeting ∧ submittedToChiefElectoralOfficer ∧ monthsAfterAuthorization ≤ 6)

end QuebecLaw.ProvincialElections.Provisions081To160
