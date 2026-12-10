import Std

namespace QuebecLaw.ProvincialElections.Provisions241To320

/-- E-3.3, s. 127.2. -/
def leadershipRegisterWrittenCommunication (verifiedApplicableVersion : Prop)
    (authorizedPartyActor writtenCommunicationToChiefElectoralOfficer : Prop) : Prop :=
  verifiedApplicableVersion ∧ (authorizedPartyActor ∧ writtenCommunicationToChiefElectoralOfficer)

/-- E-3.3, s. 127.3. -/
def leadershipCandidateRegister (verifiedApplicableVersion : Prop)
    (maintainedByChiefElectoralOfficer recordsCandidatesFinancialRepresentativesAndSubstitutes : Prop) : Prop :=
  verifiedApplicableVersion ∧ (maintainedByChiefElectoralOfficer ∧ recordsCandidatesFinancialRepresentativesAndSubstitutes)

/-- E-3.3, s. 127.4. -/
def leadershipSolicitationAuthorization (verifiedApplicableVersion : Prop)
    (solicitsForLeadershipCandidate actsUnderFinancialRepresentativeResponsibility authorizedInWriting : Prop) : Prop :=
  verifiedApplicableVersion ∧ (solicitsForLeadershipCandidate → actsUnderFinancialRepresentativeResponsibility ∧ authorizedInWriting)

/-- E-3.3, s. 127.5. -/
def leadershipAccountOpening (verifiedApplicableVersion : Prop)
    (financialRepresentative openedAccountAtQualifyingQuebecBranch : Prop) : Prop :=
  verifiedApplicableVersion ∧ (financialRepresentative → openedAccountAtQualifyingQuebecBranch)

/-- E-3.3, s. 127.6. -/
def partyLeadershipCampaignAccount (verifiedApplicableVersion : Prop)
    (partyRepresentative usesAccountUnderSection99ThirdParagraph : Prop) : Prop :=
  verifiedApplicableVersion ∧ (partyRepresentative → usesAccountUnderSection99ThirdParagraph)

/-- E-3.3, s. 127.7. -/
def leadershipCampaignContributionCap (verifiedApplicableVersion : Prop)
    (isElector : Prop) (aggregateCents : Nat) : Prop :=
  verifiedApplicableVersion ∧ (isElector ∧ aggregateCents ≤ 50000)

/-- E-3.3, s. 127.8. -/
def leadershipContributionChequePayee (verifiedApplicableVersion : Prop)
    (chequeOrPaymentOrder madeToCandidateOrder : Prop) : Prop :=
  verifiedApplicableVersion ∧ (chequeOrPaymentOrder → madeToCandidateOrder)

/-- E-3.3, s. 127.9. -/
def leadershipContributionPostingDeadline (verifiedApplicableVersion : Prop)
    (postedRequiredInformation : Prop) (workingDaysAfterSlipReceipt : Nat) : Prop :=
  verifiedApplicableVersion ∧ (postedRequiredInformation ∧ workingDaysAfterSlipReceipt ≤ 5)

/-- E-3.3, s. 127.10. -/
def leadershipCandidateLoan (verifiedApplicableVersion : Prop)
    (byFinancialRepresentative compliesWithSection105 priorWrittenCandidateAuthorization : Prop) : Prop :=
  verifiedApplicableVersion ∧ (byFinancialRepresentative ∧ compliesWithSection105 ∧ priorWrittenCandidateAuthorization)

/-- E-3.3, s. 127.11. -/
def leadershipCampaignExpenseScope (verifiedApplicableVersion : Prop)
    (forCampaign incurredByQualifyingRepresentativeOnBehalfOfCandidateOrParty : Prop) : Prop :=
  verifiedApplicableVersion ∧ (forCampaign ∧ incurredByQualifyingRepresentativeOnBehalfOfCandidateOrParty)

/-- E-3.3, s. 127.12. -/
def candidateLeadershipClaimTimely (verifiedApplicableVersion : Prop)
    (presentedToProperRecipient : Prop) (daysAfterVote : Nat) : Prop :=
  verifiedApplicableVersion ∧ (presentedToProperRecipient ∧ daysAfterVote ≤ 60)

/-- E-3.3, s. 127.13. -/
def partyLeadershipClaimTimely (verifiedApplicableVersion : Prop)
    (presentedToProperRecipient : Prop) (daysAfterVote : Nat) : Prop :=
  verifiedApplicableVersion ∧ (presentedToProperRecipient ∧ daysAfterVote ≤ 60)

/-- E-3.3, s. 127.14. -/
def leadershipClaimsAndLoansPaid (verifiedApplicableVersion : Prop)
    (uncontestedTimelyClaimsAndAllLoansPaid within12Months statutoryExtensionApplies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (statutoryExtensionApplies ∨ (uncontestedTimelyClaimsAndAllLoansPaid ∧ within12Months))

/-- E-3.3, s. 127.15. -/
def leadershipOutstandingBalanceDeemedContribution (verifiedApplicableVersion : Prop)
    (unpaidAtExpiryOf36Months : Prop) : Prop :=
  verifiedApplicableVersion ∧ (unpaidAtExpiryOf36Months)

/-- E-3.3, s. 127.16. -/
def leadershipCandidateReturn (verifiedApplicableVersion : Prop)
    (filedWithPartyRepresentative prescribedFormAndVouchers : Prop) (daysAfterVote : Nat) : Prop :=
  verifiedApplicableVersion ∧ (filedWithPartyRepresentative ∧ prescribedFormAndVouchers ∧ daysAfterVote ≤ 90)

/-- E-3.3, s. 127.16.1. -/
def leadershipCandidateReturnDeclarations (verifiedApplicableVersion : Prop)
    (signedByCandidate prescribedCandidateDeclaration prescribedFinancialRepresentativeDeclaration : Prop) : Prop :=
  verifiedApplicableVersion ∧ (signedByCandidate ∧ prescribedCandidateDeclaration ∧ prescribedFinancialRepresentativeDeclaration)

/-- E-3.3, s. 127.17. -/
def leadershipComplementaryReturnRequirement (verifiedApplicableVersion : Prop)
    (unpaidOnFiling regularThreeMonthIntervals untilPaymentOrDeadline : Prop) : Prop :=
  verifiedApplicableVersion ∧ (unpaidOnFiling → regularThreeMonthIntervals ∧ untilPaymentOrDeadline)

/-- E-3.3, s. 127.18. -/
def leadershipResidualFunds (verifiedApplicableVersion : Prop)
    (remainingAfterClaimsAndLoans sentToChiefElectoralOfficerWithRelevantReturn remittedToFinanceMinister : Prop) : Prop :=
  verifiedApplicableVersion ∧ (remainingAfterClaimsAndLoans → sentToChiefElectoralOfficerWithRelevantReturn ∧ remittedToFinanceMinister)

/-- E-3.3, s. 127.19. -/
def partyLeadershipExpenseReturn (verifiedApplicableVersion : Prop)
    (filedWithChiefElectoralOfficer prescribedForm includesCandidateReturns : Prop) (daysAfterVote : Nat) : Prop :=
  verifiedApplicableVersion ∧ (filedWithChiefElectoralOfficer ∧ prescribedForm ∧ includesCandidateReturns ∧ daysAfterVote ≤ 120)

/-- E-3.3, s. 127.19.1. -/
def partyLeadershipReturnDeclarations (verifiedApplicableVersion : Prop)
    (signedByLeaderOrInterimOnVoteDay prescribedLeaderDeclaration prescribedOfficialRepresentativeDeclaration : Prop) : Prop :=
  verifiedApplicableVersion ∧ (signedByLeaderOrInterimOnVoteDay ∧ prescribedLeaderDeclaration ∧ prescribedOfficialRepresentativeDeclaration)

/-- E-3.3, s. 127.20. -/
def leadershipReturnCorrection (verifiedApplicableVersion : Prop)
    (withinFilingPeriod inadvertentError leaveGranted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (withinFilingPeriod ∨ (inadvertentError ∧ leaveGranted))

/-- E-3.3, s. 127.21. -/
def leadershipReturnExtension (verifiedApplicableVersion : Prop)
    ( qualifyingCausePreventedFiling chiefElectoralOfficerGranted : Prop) (extensionDays : Nat) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingCausePreventedFiling ∧ chiefElectoralOfficerGranted ∧ extensionDays ≤ 30)

/-- E-3.3, s. 127.22. -/
def privatePrivacyLawIncorporation (verifiedApplicableVersion : Prop)
    (electorInformationHeldByCoveredActor inconsistent excludedProvision : Prop) : Prop :=
  verifiedApplicableVersion ∧ (electorInformationHeldByCoveredActor ∧ ¬ inconsistent ∧ ¬ excludedProvision)

/-- E-3.3, s. 127.23. -/
def electorInformationCollectionNecessity (verifiedApplicableVersion : Prop)
    (coveredActor collectsElectorInformation necessaryForElectionOrPoliticalPurpose : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredActor → collectsElectorInformation → necessaryForElectionOrPoliticalPurpose)

/-- E-3.3, s. 127.24. -/
def commissionElectionPrivacyOversight (verifiedApplicableVersion : Prop)
    (commissionActsUnderTitle powersFromP391 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (commissionActsUnderTitle → powersFromP391)

/-- E-3.3, s. 127.25. -/
def partyPreElectionStart (verifiedApplicableVersion : Prop)
    (overlapPublication assemblySittingAtBaseStart : Bool) (januaryFirst julyFirst dayAfterProceedings actualStart : Nat) : Prop :=
  verifiedApplicableVersion ∧ (actualStart = (if assemblySittingAtBaseStart then dayAfterProceedings else if overlapPublication then januaryFirst else julyFirst))

/-- E-3.3, s. 127.26. -/
def partyPreElectionReturn (verifiedApplicableVersion : Prop)
    (authorizedParty filedReturnOrNoExpensesLetter : Prop) (daysAfterPolling : Nat) : Prop :=
  verifiedApplicableVersion ∧ (authorizedParty → filedReturnOrNoExpensesLetter ∧ daysAfterPolling ≤ 150)

/-- E-3.3, s. 127.27. -/
def preElectionPartyReturnDeclarations (verifiedApplicableVersion : Prop)
    (leaderSigned leaderDeclaration officialRepresentativeDeclaration : Prop) : Prop :=
  verifiedApplicableVersion ∧ (leaderSigned ∧ leaderDeclaration ∧ officialRepresentativeDeclaration)

/-- E-3.3, s. 127.28. -/
def thirdPersonPreElectionStart (verifiedApplicableVersion : Prop)
    (overlapPublication : Bool) (januaryFirst juneFirst actualStart : Nat) : Prop :=
  verifiedApplicableVersion ∧ (actualStart = (if overlapPublication then juneFirst else januaryFirst))

/-- E-3.3, s. 127.29. -/
def preElectionThirdPersonScope (verifiedApplicableVersion : Prop)
    (coveredIndividualOrOrganization isExcludedActor : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredIndividualOrOrganization ∧ ¬ isExcludedActor)

/-- E-3.3, s. 127.30. -/
def thirdPersonNoticeThreshold (verifiedApplicableVersion : Prop)
    (thirdPerson coveredPublicity noticeFiledBeforeDissemination : Prop) (expenseCents : Nat) : Prop :=
  verifiedApplicableVersion ∧ (thirdPerson → coveredPublicity → 100000 < expenseCents → noticeFiledBeforeDissemination)

/-- E-3.3, s. 127.31. -/
def thirdPersonNoticeForm (verifiedApplicableVersion : Prop)
    (prescribedForm correctContactDetails noEarlierThanThreeMonthsBeforePreElectionPeriod : Prop) : Prop :=
  verifiedApplicableVersion ∧ (prescribedForm ∧ correctContactDetails ∧ noEarlierThanThreeMonthsBeforePreElectionPeriod)

/-- E-3.3, s. 127.32. -/
def thirdPersonNoticeRefusalProcess (verifiedApplicableVersion : Prop)
    (intendsRefusal substantiallySameName opportunityForObservationsOrCorrections writtenReasons : Prop) : Prop :=
  verifiedApplicableVersion ∧ (intendsRefusal → substantiallySameName ∧ opportunityForObservationsOrCorrections ∧ writtenReasons)

/-- E-3.3, s. 127.33. -/
def thirdPersonPublicityIdentification (verifiedApplicableVersion : Prop)
    (coveredPublicity indicatesDisseminatingThirdPersonName : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredPublicity → indicatesDisseminatingThirdPersonName)

/-- E-3.3, s. 127.34. -/
def thirdPersonNoticeUpdate (verifiedApplicableVersion : Prop)
    (detailsChanged appropriateSenderNotifiesChiefElectoralOfficerInWritingWithoutDelay : Prop) : Prop :=
  verifiedApplicableVersion ∧ (detailsChanged → appropriateSenderNotifiesChiefElectoralOfficerInWritingWithoutDelay)

/-- E-3.3, s. 127.35. -/
def resigningThirdPersonRespondentReport (verifiedApplicableVersion : Prop)
    (resigned reportAndVouchersSentToSeniorOfficer : Prop) (daysAfterResignation : Nat) : Prop :=
  verifiedApplicableVersion ∧ (resigned → reportAndVouchersSentToSeniorOfficer ∧ daysAfterResignation ≤ 10)

/-- E-3.3, s. 127.36. -/
def substituteThirdPersonRespondent (verifiedApplicableVersion : Prop)
    (diedResignedDismissedOrUnable seniorOfficerNotifiedChiefElectoralOfficerInWriting immediatelyAppointedSubstitute : Prop) : Prop :=
  verifiedApplicableVersion ∧ (diedResignedDismissedOrUnable → seniorOfficerNotifiedChiefElectoralOfficerInWriting ∧ immediatelyAppointedSubstitute)

/-- E-3.3, s. 127.37. -/
def thirdPersonPublicityExpenseReport (verifiedApplicableVersion : Prop)
    (numberedNotice filedPrescribedReport : Prop) (daysAfterPolling : Nat) : Prop :=
  verifiedApplicableVersion ∧ (numberedNotice → filedPrescribedReport ∧ daysAfterPolling ≤ 30)

/-- E-3.3, s. 127.38. -/
def thirdPersonNoticeRegisterPublication (verifiedApplicableVersion : Prop)
    (postedAssignmentDates postedThirdPersonNames : Prop) : Prop :=
  verifiedApplicableVersion ∧ (postedAssignmentDates ∧ postedThirdPersonNames)

/-- E-3.3, s. 127.39. -/
def preElectionReportPosting (verifiedApplicableVersion : Prop)
    (postedOnline publishedWithoutRestrictedContactParticulars : Prop) (daysAfterReceipt : Nat) : Prop :=
  verifiedApplicableVersion ∧ (postedOnline ∧ publishedWithoutRestrictedContactParticulars ∧ daysAfterReceipt ≤ 90)

/-- E-3.3, s. 127.40. -/
def retainPreElectionVouchers (verifiedApplicableVersion : Prop)
    (retainedVerificationVouchers : Prop) (yearsElapsed : Nat) : Prop :=
  verifiedApplicableVersion ∧ (yearsElapsed < 7 → retainedVerificationVouchers)

/-- E-3.3, s. 127.41. -/
def producePreElectionInformation (verifiedApplicableVersion : Prop)
    (chiefElectoralOfficerRequestsRequiredInformation produced : Prop) (daysAfterRequest : Nat) : Prop :=
  verifiedApplicableVersion ∧ (chiefElectoralOfficerRequestsRequiredInformation → produced ∧ daysAfterRequest ≤ 30)

/-- E-3.3, s. 127.42. -/
def preElectionDocumentAccessDate (verifiedApplicableVersion : Prop)
    (deadline filedOn requestedOn : Nat) : Prop :=
  verifiedApplicableVersion ∧ (max deadline filedOn ≤ requestedOn)

/-- E-3.3, s. 128. -/
def instituteGeneralElection (verifiedApplicableVersion : Prop)
    (governmentOrder addressedToChiefElectoralOfficer ordersElectionOnDesignatedDate : Prop) : Prop :=
  verifiedApplicableVersion ∧ (governmentOrder ∧ addressedToChiefElectoralOfficer ∧ ordersElectionOnDesignatedDate)

/-- E-3.3, s. 129. -/
def ordinaryFixedGeneralElection (verifiedApplicableVersion : Prop)
    (firstMondayOfOctober samePollingDayAllDivisions : Prop) (previousElectionYear pollYear : Nat) : Prop :=
  verifiedApplicableVersion ∧ (firstMondayOfOctober ∧ samePollingDayAllDivisions ∧ pollYear = previousElectionYear + 4)

/-- E-3.3, s. 129.1. -/
def publishElectionOverlap (verifiedApplicableVersion : Prop)
    (overlapNotedAtStatutoryReview termWouldExceedFiveYears datesPublished : Prop) : Prop :=
  verifiedApplicableVersion ∧ (overlapNotedAtStatutoryReview → ¬ termWouldExceedFiveYears → datesPublished)

/-- E-3.3, s. 129.2. -/
def overlapFixedGeneralElection (verifiedApplicableVersion : Prop)
    (overlapPublishedAsRequired firstMondayOfApril : Prop) (previousElectionYear pollYear : Nat) : Prop :=
  verifiedApplicableVersion ∧ (overlapPublishedAsRequired → firstMondayOfApril ∧ pollYear = previousElectionYear + 5)

/-- E-3.3, s. 130. -/
def byElectionOrderAfterVacancy (verifiedApplicableVersion : Prop)
    (seatVacant generalElectionExceptionApplies orderIssuedWithinSixMonths : Prop) : Prop :=
  verifiedApplicableVersion ∧ (seatVacant → ¬ generalElectionExceptionApplies → orderIssuedWithinSixMonths)

/-- E-3.3, s. 131. -/
def ordinaryElectionPollingDay (verifiedApplicableVersion : Prop)
    (fixedDateExceptionApplies : Prop) (orderOnMondayTuesdayOrWednesday statutoryMondayIsHoliday : Bool) (fifthFollowingMonday sixthFollowingMonday actualPollDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (¬ fixedDateExceptionApplies → actualPollDay = (if orderOnMondayTuesdayOrWednesday then fifthFollowingMonday else sixthFollowingMonday) + (if statutoryMondayIsHoliday then 1 else 0))

/-- E-3.3, s. 132. -/
def returningOfficerMainOffice (verifiedApplicableVersion : Prop)
    (accessible inElectoralDivision : Prop) : Prop :=
  verifiedApplicableVersion ∧ (accessible ∧ inElectoralDivision)

/-- E-3.3, s. 133. -/
def electionCalendarPublication (verifiedApplicableVersion : Prop)
    (chiefElectoralOfficerMadeCalendarAvailableToPublic : Prop) : Prop :=
  verifiedApplicableVersion ∧ (chiefElectoralOfficerMadeCalendarAvailableToPublic)

/-- E-3.3, s. 134. -/
def generalElectionInformationDocument (verifiedApplicableVersion : Prop)
    (duringElectionPeriod sentToEveryDwelling includesRequiredTopics : Prop) : Prop :=
  verifiedApplicableVersion ∧ (duringElectionPeriod ∧ sentToEveryDwelling ∧ includesRequiredTopics)

/-- E-3.3, s. 135. -/
def pollNoticeForRegisteredDwelling (verifiedApplicableVersion : Prop)
    (atLeastOneRegisteredElector sentDuringElectionPeriod includesRequiredPollingParticulars : Prop) : Prop :=
  verifiedApplicableVersion ∧ (atLeastOneRegisteredElector → sentDuringElectionPeriod ∧ includesRequiredPollingParticulars)

/-- E-3.3, s. 135.1. -/
def documentDistributorPremisesAccess (verifiedApplicableVersion : Prop)
    (coveredFacilityAndPerson qualifiedDistributor accessAllowedAndFacilitated : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredFacilityAndPerson → qualifiedDistributor → accessAllowedAndFacilitated)

/-- E-3.3, s. 136. -/
def returningOfficerEligible (verifiedApplicableVersion : Prop)
    (qualifiedElector : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifiedElector)

/-- E-3.3, s. 137. -/
def increaseOfficerTariff (verifiedApplicableVersion : Prop)
    (duringElectionPeriod : Prop) (extraExpenses regulatoryMaximum : Nat) : Prop :=
  verifiedApplicableVersion ∧ (duringElectionPeriod ∧ extraExpenses ≤ regulatoryMaximum)

/-- E-3.3, s. 138. -/
def electionOfficerCorruptPracticeBar (verifiedApplicableVersion : Prop)
    (judgmentForCorruptPractice withinFiveYearsAfterJudgment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (judgmentForCorruptPractice ∧ withinFiveYearsAfterJudgment)

/-- E-3.3, s. 139. -/
def officerPartisanWorkDuringDuty (verifiedApplicableVersion : Prop)
    (prescribedDutyHours partisanWork : Prop) : Prop :=
  verifiedApplicableVersion ∧ (prescribedDutyHours → ¬ partisanWork)

/-- E-3.3, s. 140. -/
def electionOfficerAdministersOath (verifiedApplicableVersion : Prop)
    (actingInDuties oathProvidedByAct feeCharged : Prop) : Prop :=
  verifiedApplicableVersion ∧ (actingInDuties ∧ oathProvidedByAct ∧ ¬ feeCharged)

/-- E-3.3, s. 141. -/
def dismissElectionOfficer (verifiedApplicableVersion : Prop)
    (neglectOrPartisanWorkOrUnqualified officerIsRevisor chiefElectoralOfficerConsulted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (neglectOrPartisanWorkOrUnqualified ∧ (officerIsRevisor → chiefElectoralOfficerConsulted))

/-- E-3.3, s. 142. -/
def replaceDepartingElectionOfficer (verifiedApplicableVersion : Prop)
    (ceasesDuties sameMannerPossible replacedInSameManner : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ceasesDuties → sameMannerPossible → replacedInSameManner)

/-- E-3.3, s. 143. -/
def electionOfficerReturnsDocuments (verifiedApplicableVersion : Prop)
    (noLongerHoldsOffice allDocumentsReturnedToCorrectRecipient : Prop) : Prop :=
  verifiedApplicableVersion ∧ (noLongerHoldsOffice → allDocumentsReturnedToCorrectRecipient)

/-- E-3.3, s. 144. -/
def unpaidLeaveForElectionOfficer (verifiedApplicableVersion : Prop)
    (employeeIsElectionOfficer writtenRequest grantedUnpaidLeaveForDuties : Prop) : Prop :=
  verifiedApplicableVersion ∧ (employeeIsElectionOfficer → writtenRequest → grantedUnpaidLeaveForDuties)

/-- E-3.3, s. 145. -/
def prepareElectionLists (verifiedApplicableVersion : Prop)
    (electionOrdered preOrderChangeRequestsProcessed listsTransmitted addressListSentenceApplicable addressesTransmitted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (electionOrdered → preOrderChangeRequestsProcessed → listsTransmitted ∧ (addressListSentenceApplicable → addressesTransmitted))

/-- E-3.3, s. 146. -/
def candidateElectorListTransmission (verifiedApplicableVersion : Prop)
    (candidateWrittenConfidentialityUndertaking sentRequiredLists : Prop) (daysBeforePoll : Nat) : Prop :=
  verifiedApplicableVersion ∧ (candidateWrittenConfidentialityUndertaking ∧ sentRequiredLists ∧ 27 ≤ daysBeforePoll)

/-- E-3.3, s. 147. -/
def supplementalOutsideQuebecElectorsList (verifiedApplicableVersion : Prop)
    (transmittedToReturningOfficers : Prop) (daysBeforePoll : Nat) : Prop :=
  verifiedApplicableVersion ∧ (transmittedToReturningOfficers ∧ 16 ≤ daysBeforePoll)

/-- E-3.3, s. 148. -/
def protectSpecifiedElectorParticulars (verifiedApplicableVersion : Prop)
    (listTransmittedToAuthorizedPartyOrCandidate protectedElector listedProtectedParticulars : Prop) : Prop :=
  verifiedApplicableVersion ∧ (listTransmittedToAuthorizedPartyOrCandidate → protectedElector → ¬ listedProtectedParticulars)

end QuebecLaw.ProvincialElections.Provisions241To320
