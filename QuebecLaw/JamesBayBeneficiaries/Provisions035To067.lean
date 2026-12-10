namespace QuebecLaw.JamesBayBeneficiaries.Provisions035To067

/-- A-33.1, s. 25.5. Ten-year principal-residence threshold and three exceptions. -/
def inuitRightsSuspended (consecutiveYears : Nat) (health studies qualifyingEmployment : Prop) : Prop := 10 ≤ consecutiveYears ∧ ¬ (health ∨ studies ∨ qualifyingEmployment)

/-- A-33.1, s. 25.6. Affiliation follows community of enrollment acceptance. -/
def affiliationForDivision (acceptedCommunity : String) : String := acceptedCommunity

/-- A-33.1, s. 25.7. Committee size limits and majority of full membership as a sufficient voting threshold. -/
def communityCommitteeVote (members yesVotes : Nat) : Prop := 3 ≤ members ∧ members ≤ 13 ∧ members < 2 * yesVotes ∧ yesVotes ≤ members

/-- A-33.1, s. 25.8. Initial term of affiliated elder designated alongside directors. -/
def elderDesignationTermYears : Nat := 2

/-- A-33.1, s. 25.9. Initial term where no landholding corporation exists. -/
def electedCommunityCommitteeTermYears : Nat := 2

/-- A-33.1, s. 25.10. Immediate notification duty in paragraph g. -/
def mustNotifyEnrollmentOffice (communityCommitteeEnrollmentDecision : Prop) : Prop := communityCommitteeEnrollmentDecision

/-- A-33.1, s. 25.11. No simultaneous affiliation with two communities. -/
def validSimultaneousAffiliations (number : Nat) : Prop := number ≤ 1

/-- A-33.1, s. 25.12. Reapplication after refusal. -/
def mayReapplyToAnotherCommittee (priorRefusal waitedTwelveMonths waivedReview refusalUpheld : Prop) : Prop := priorRefusal ∧ (waitedTwelveMonths ∨ waivedReview ∨ refusalUpheld)

/-- A-33.1, s. 25.13. Statutory location of the Nunavik Enrollment Office. -/
def enrollmentOfficeInstitution : String := "Makivik Corporation"

/-- A-33.1, s. 25.14. Duration threshold for absence-list classification. -/
def outsideTerritoryListMeetingDuration (consecutiveYears : Nat) : Prop := 10 ≤ consecutiveYears

/-- A-33.1, s. 25.15. Government free disclosure duty with necessity limitation. -/
def mustSendListsToGovernment (governmentRecipient annualOrRequired necessaryForResponsibilities : Prop) : Prop := governmentRecipient ∧ annualOrRequired ∧ necessaryForResponsibilities

/-- A-33.1, s. 25.16. Written beneficiary cancellation request triggers deletion. -/
def mustDeleteAfterCancellationRequest (beneficiaryWrittenRequest : Prop) : Prop := beneficiaryWrittenRequest

/-- A-33.1, s. 25.17. Send file after notice of panel establishment. -/
def mustSendReviewFile (reviewRequested establishmentNoticeReceived : Prop) : Prop := reviewRequested ∧ establishmentNoticeReceived

/-- A-33.1, s. 25.18. Six-member roster equally split among regions. -/
def permanentReviewListComposition (ungava hudsonStrait hudson : Nat) : Prop := ungava = 2 ∧ hudsonStrait = 2 ∧ hudson = 2

/-- A-33.1, s. 25.19. Incompatibility with community enrollment committee membership. -/
def eligibleForReviewRosterUnderIncompatibilityRule (communityCommitteeMember : Prop) : Prop := ¬ communityCommitteeMember

/-- A-33.1, s. 25.20. Initial term. -/
def reviewRosterTermYears : Nat := 3

/-- A-33.1, s. 25.21. Makivik Corporation good-reason condition. -/
def mandateRevocationGate (goodReason : Prop) : Prop := goodReason

/-- A-33.1, s. 25.22. Three members, one from each region. -/
def reviewPanelRegionalComposition (ungava hudsonStrait hudson : Nat) : Prop := ungava = 1 ∧ hudsonStrait = 1 ∧ hudson = 1

/-- A-33.1, s. 25.23. Review subject and applicant condition. -/
def reviewSubjectWithinFunction (dissatisfiedPerson decisionUnder25_10 : Prop) : Prop := dissatisfiedPerson ∧ decisionUnder25_10

/-- A-33.1, s. 25.24. Recipient and twelve-month filing limit. -/
def reviewFilingTimely (sentToOffice withinTwelveMonthsOfDecision : Prop) : Prop := sentToOffice ∧ withinTwelveMonthsOfDecision

/-- A-33.1, s. 25.25. Review committee discretion to consider extra material. -/
def mayConsiderSupplementalMaterial (reviewCommitteeAgrees : Prop) : Prop := reviewCommitteeAgrees

/-- A-33.1, s. 25.26. Quorum and majority as sufficient threshold. -/
def reviewDecisionVote (present yesVotes : Nat) : Prop := present = 3 ∧ 2 ≤ yesVotes ∧ yesVotes ≤ present

/-- A-33.1, s. 25.27. Pre-decision opportunity to submit observations. -/
def observationOpportunityProvided (applicantOpportunity enrollmentExamined affectedPersonOpportunity : Prop) : Prop := applicantOpportunity ∧ (enrollmentExamined → affectedPersonOpportunity)

/-- A-33.1, s. 25.28. Written reasoned decision within reasonable time to required persons. -/
def decisionCommunicationCompliant (written reasoned timely sentToApplicantAndAnyApplicableAffectedPerson : Prop) : Prop := written ∧ reasoned ∧ timely ∧ sentToApplicantAndAnyApplicableAffectedPerson

/-- A-33.1, s. 25.29. Good-faith proceedings immunity for office functions. -/
def committeeMemberProceedingsBar (coveredMember performedInOffice goodFaith : Prop) : Prop := coveredMember ∧ performedInOffice ∧ goodFaith

/-- A-33.1, s. 26. Continuity until otherwise provided. -/
def continuesAsSecretaryGeneral (responsibleForPopulationRegister otherwiseProvided : Prop) : Prop := responsibleForPopulationRegister ∧ ¬ otherwiseProvided

/-- A-33.1, s. 27. Transition for covered Court of Québec appointment. -/
def continuesSection21Judge (appointedUnderReferencedRegulation : Prop) : Prop := appointedUnderReferencedRegulation

/-- A-33.1, s. 28. Corresponding-function effect of other appointments. -/
def otherAppointmentContinues (otherAppointmentUnderSection26Regulations correspondingStatutoryFunction : Prop) : Prop := otherAppointmentUnderSection26Regulations ∧ correspondingStatutoryFunction

/-- A-33.1, s. 29. Deeming effect for verified historic enrollment. -/
def deemedBeneficiaryFromFormerRegulation (qualifyingFormerEnrollment : Prop) : Prop := qualifyingFormerEnrollment

/-- A-33.1, s. 30. Continuation before §21 Appeal Board under Division V. -/
def appealMustContinueUnderDivisionV (pendingFormerBoardAppealUnderSection26Regulations : Prop) : Prop := pendingFormerBoardAppealUnderSection26Regulations

/-- A-33.1, s. 31.1. Storage authorization subject to Makivik agreement. -/
def mayProvideInuitRegisterStorage (designatedMinister conditionsAndMannerOfMakivikAgreementSatisfied : Prop) : Prop := designatedMinister ∧ conditionsAndMannerOfMakivikAgreementSatisfied

end QuebecLaw.JamesBayBeneficiaries.Provisions035To067
