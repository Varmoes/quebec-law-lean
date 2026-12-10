import Std

namespace QuebecLaw.AssemblyEthics.Provisions067To133

/-- C-23.1, s. 67. -/
def actingEthicsCommissioner (verifiedApplicableVersion : Prop)
    (commissionerLeftOrUnable governmentConsultedEligiblePartyLeaders : Prop) (termMonths : Nat) : Prop :=
  verifiedApplicableVersion ∧ (commissionerLeftOrUnable ∧ governmentConsultedEligiblePartyLeaders ∧ termMonths ≤ 6)

/-- C-23.1, s. 68. -/
def ethicsCommissionerOath (verifiedApplicableVersion : Prop)
    (scheduleOathBeforeAssemblyPresident priorToEnteringOffice : Prop) : Prop :=
  verifiedApplicableVersion ∧ (scheduleOathBeforeAssemblyPresident ∧ priorToEnteringOffice)

/-- C-23.1, s. 69. -/
def ethicsCommissionerEligibility (verifiedApplicableVersion : Prop)
    (prohibitedFamilyConnection partyMember schoolTicketCandidate : Prop) : Prop :=
  verifiedApplicableVersion ∧ (¬ prohibitedFamilyConnection ∧ ¬ partyMember ∧ ¬ schoolTicketCandidate)

/-- C-23.1, s. 70. -/
def ethicsCommissionerNoConflict (verifiedApplicableVersion : Prop)
    (directOrIndirectConflictOfPrivateInterestsAndDuties : Prop) : Prop :=
  verifiedApplicableVersion ∧ (¬ directOrIndirectConflictOfPrivateInterestsAndDuties)

/-- C-23.1, s. 71. -/
def ethicsCommissionerAnnualDisclosure (verifiedApplicableVersion : Prop)
    (statementUnder38 summaryPublishedUnder40 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (statementUnder38 ∧ summaryPublishedUnder40)

/-- C-23.1, s. 72. -/
def adHocEthicsReferral (verifiedApplicableVersion : Prop)
    (commissionerUnableInCase consultedEligiblePartyLeaders referredToAdHocCommissioner : Prop) : Prop :=
  verifiedApplicableVersion ∧ (commissionerUnableInCase → consultedEligiblePartyLeaders ∧ referredToAdHocCommissioner)

/-- C-23.1, s. 73. -/
def ethicsOfficeStaffAppointment (verifiedApplicableVersion : Prop)
    (withinVotedAppropriations appointmentUnderPublicServiceAct : Prop) : Prop :=
  verifiedApplicableVersion ∧ (withinVotedAppropriations ∧ appointmentUnderPublicServiceAct)

/-- C-23.1, s. 74. -/
def annualEthicsOfficeBudgets (verifiedApplicableVersion : Prop)
    (submittedOfficeOfAssembly : Prop) (month : Nat) : Prop :=
  verifiedApplicableVersion ∧ (submittedOfficeOfAssembly ∧ month < 4)

/-- C-23.1, s. 75. -/
def supplementaryEthicsOfficeBudgets (verifiedApplicableVersion : Prop)
    (foreseesExceedingApprovedEstimates estimatesPreparedAndSubmitted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (foreseesExceedingApprovedEstimates → estimatesPreparedAndSubmitted)

/-- C-23.1, s. 76. -/
def administrationDerogationRegulation (verifiedApplicableVersion : Prop)
    (unanimousOfficeDecision specifiesDisplacedAndReplacementRules : Prop) : Prop :=
  verifiedApplicableVersion ∧ (unanimousOfficeDecision ∧ specifiesDisplacedAndReplacementRules)

/-- C-23.1, s. 77. -/
def financialAdministrationScope (verifiedApplicableVersion : Prop)
    (appliesToBudgetFundedBodies isSection30Or31 validDerogation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (appliesToBudgetFundedBodies ∧ ¬ isSection30Or31 ∧ ¬ validDerogation)

/-- C-23.1, s. 78. -/
def ethicsContractsRegulationCommencement (verifiedApplicableVersion : Prop)
    (officeApproved publishedInGazette : Prop) (approvalDate effectiveDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (officeApproved ∧ publishedInGazette ∧ approvalDate = effectiveDate)

/-- C-23.1, s. 79. -/
def annualEthicsActivitiesReportTabling (verifiedApplicableVersion : Prop)
    (submittedBySeptember30 includesPriorFinancialStatements tabled : Prop) (daysAfterApplicableTrigger : Nat) : Prop :=
  verifiedApplicableVersion ∧ (submittedBySeptember30 ∧ includesPriorFinancialStatements ∧ tabled ∧ daysAfterApplicableTrigger ≤ 15)

/-- C-23.1, s. 80. -/
def ethicsOfficeConsolidatedFunding (verifiedApplicableVersion : Prop)
    (amountNeededForCodeAdministrationOrAssignedDuties drawnFromConsolidatedRevenueFund : Prop) : Prop :=
  verifiedApplicableVersion ∧ (amountNeededForCodeAdministrationOrAssignedDuties → drawnFromConsolidatedRevenueFund)

/-- C-23.1, s. 81. -/
def formerMemberInquiryAuthority (verifiedApplicableVersion : Prop)
    (withinFiveYearsAfterTerm inquiryAlreadyBegun : Prop) : Prop :=
  verifiedApplicableVersion ∧ (withinFiveYearsAfterTerm ∨ inquiryAlreadyBegun)

/-- C-23.1, s. 82. -/
def formerMemberRecordDisposition (verifiedApplicableVersion : Prop)
    (relevantRecord activeOrSuspendedCodeInquiryOrCharge destroy : Prop) (monthsAfterMemberCeased : Nat) : Prop :=
  verifiedApplicableVersion ∧ (destroy ↔ (60 ≤ monthsAfterMemberCeased ∧ ¬ (relevantRecord ∧ activeOrSuspendedCodeInquiryOrCharge)))

/-- C-23.1, s. 83. -/
def goodFaithEthicsOfficialImmunity (verifiedApplicableVersion : Prop)
    (commissionerOrStaff actingInFunctions inGoodFaith : Prop) : Prop :=
  verifiedApplicableVersion ∧ (commissionerOrStaff ∧ actingInFunctions ∧ inGoodFaith)

/-- C-23.1, s. 84. -/
def ethicsReportPublicationCivilBar (verifiedApplicableVersion : Prop)
    (publishedReport goodFaithExtractOrSummary : Prop) : Prop :=
  verifiedApplicableVersion ∧ (publishedReport ∨ goodFaithExtractOrSummary)

/-- C-23.1, s. 85. -/
def ethicsInquiryCompulsionBar (verifiedApplicableVersion : Prop)
    (commissionerOrAuthorizedInquirer informationObtainedInFunctions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (commissionerOrAuthorizedInquirer ∧ informationObtainedInFunctions)

/-- C-23.1, s. 86. -/
def ethicsOfficerProcedureBarScope (verifiedApplicableVersion : Prop)
    (commissionerOrAuthorizedInquirer coveredRemedyOrInjunction : Prop) : Prop :=
  verifiedApplicableVersion ∧ (commissionerOrAuthorizedInquirer ∧ coveredRemedyOrInjunction)

/-- C-23.1, s. 87. -/
def ethicsAdvisoryOpinionTimeliness (verifiedApplicableVersion : Prop)
    (writtenMemberRequest aboutCodeObligations agreedDifferentDeadline writtenReasonedOpinion : Prop) (daysAfterRequest : Nat) : Prop :=
  verifiedApplicableVersion ∧ (writtenMemberRequest → aboutCodeObligations → writtenReasonedOpinion ∧ (agreedDifferentDeadline ∨ daysAfterRequest ≤ 30))

/-- C-23.1, s. 88. -/
def ethicsAdvisoryOpinionSafeHarbor (verifiedApplicableVersion : Prop)
    (priorRequest opinionFoundNoContravention relevantFactsFullyAndAccuratelyPresented : Prop) : Prop :=
  verifiedApplicableVersion ∧ (priorRequest ∧ opinionFoundNoContravention ∧ relevantFactsFullyAndAccuratelyPresented)

/-- C-23.1, s. 89. -/
def publishEthicsGuidelines (verifiedApplicableVersion : Prop)
    (guidelinesForMembersAboutCode containsPersonalInformation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (guidelinesForMembersAboutCode ∧ ¬ containsPersonalInformation)

/-- C-23.1, s. 90. -/
def ethicsEducationActivities (verifiedApplicableVersion : Prop)
    (organizedByCommissioner forMembersAndGeneralPublic aboutRoleAndCode : Prop) : Prop :=
  verifiedApplicableVersion ∧ (organizedByCommissioner ∧ forMembersAndGeneralPublic ∧ aboutRoleAndCode)

/-- C-23.1, s. 91. -/
def memberRequestedInquiry (verifiedApplicableVersion : Prop)
    (requestingMember anotherMember implicatedProvisionCovered writtenReasonableGrounds copySentToNamedMember : Prop) : Prop :=
  verifiedApplicableVersion ∧ (requestingMember ∧ anotherMember ∧ implicatedProvisionCovered ∧ writtenReasonableGrounds ∧ copySentToNamedMember)

/-- C-23.1, s. 92. -/
def ownInitiativeEthicsInquiry (verifiedApplicableVersion : Prop)
    (commissionerInitiates reasonableWrittenNoticeToMember : Prop) : Prop :=
  verifiedApplicableVersion ∧ (commissionerInitiates ∧ reasonableWrittenNoticeToMember)

/-- C-23.1, s. 93. -/
def ethicsInquirerDelegation (verifiedApplicableVersion : Prop)
    (commissionerConsidersNecessary speciallyAuthorized claimsPowerToOrderImprisonment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (commissionerConsidersNecessary ∧ speciallyAuthorized ∧ ¬ claimsPowerToOrderImprisonment)

/-- C-23.1, s. 94. -/
def jointEthicsInquiry (verifiedApplicableVersion : Prop)
    (agreementForJointInquiry eachActsUnderOwnLegislation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (agreementForJointInquiry ∧ eachActsUnderOwnLegislation)

/-- C-23.1, s. 95. -/
def terminateUnsupportedEthicsInquiry (verifiedApplicableVersion : Prop)
    (afterVerification findsNoGrounds terminated recordedInReport : Prop) : Prop :=
  verifiedApplicableVersion ∧ (afterVerification → findsNoGrounds → terminated ∧ recordedInReport)

/-- C-23.1, s. 96. -/
def ethicsInquiryHearingSafeguards (verifiedApplicableVersion : Prop)
    (conductedInPrivate prompt fullDefenceWithObservations requestedHearing heardOnBreachAndPotentialSanction : Prop) : Prop :=
  verifiedApplicableVersion ∧ (conductedInPrivate ∧ prompt ∧ fullDefenceWithObservations ∧ (requestedHearing → heardOnBreachAndPotentialSanction))

/-- C-23.1, s. 97. -/
def verifyBadFaithInquiryRequest (verifiedApplicableVersion : Prop)
    (commissionerInitiates requestedByMemberSubjectToDismissedInquiry : Prop) : Prop :=
  verifiedApplicableVersion ∧ (commissionerInitiates ∨ requestedByMemberSubjectToDismissedInquiry)

/-- C-23.1, s. 98. -/
def ethicsInquiryReportTabling (verifiedApplicableVersion : Prop)
    (ownInitiativeUnder92 timelyReasonedReportToRecipients tabled : Prop) (daysAfterApplicableTrigger : Nat) : Prop :=
  verifiedApplicableVersion ∧ (¬ ownInitiativeUnder92 → timelyReasonedReportToRecipients ∧ tabled ∧ daysAfterApplicableTrigger ≤ 3)

/-- C-23.1, s. 99. -/
def reportEthicsViolation (verifiedApplicableVersion : Prop)
    (violationFound violationStatedInReport : Prop) : Prop :=
  verifiedApplicableVersion ∧ (violationFound → violationStatedInReport)

/-- C-23.1, s. 100. -/
def recommendSanctionForBadFaithRequest (verifiedApplicableVersion : Prop)
    (badFaithOrIntentToHarmFound recommendsSection99SanctionInReport : Prop) : Prop :=
  verifiedApplicableVersion ∧ (recommendsSection99SanctionInReport → badFaithOrIntentToHarmFound)

/-- C-23.1, s. 101. -/
def generalEthicsReportGuidance (verifiedApplicableVersion : Prop)
    (generalInterpretationGuideline codeRevisionRecommendation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (generalInterpretationGuideline ∨ codeRevisionRecommendation)

/-- C-23.1, s. 102. -/
def memberReplyToEthicsReport (verifiedApplicableVersion : Prop)
    (subjectOfReport currentMember responseInPrescribedProceedings : Prop) (sittingDaysAfterTabling statementMinutes : Nat) : Prop :=
  verifiedApplicableVersion ∧ (subjectOfReport ∧ currentMember ∧ responseInPrescribedProceedings ∧ sittingDaysAfterTabling ≤ 5 ∧ statementMinutes ≤ 20)

/-- C-23.1, s. 103. -/
def sanctionReportDivision (verifiedApplicableVersion : Prop)
    (reportRecommendsSanction timeUnder102Reached votesDuringDeferredDivisions debateOrAmendmentsPermitted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (reportRecommendsSanction → timeUnder102Reached → votesDuringDeferredDivisions ∧ ¬ debateOrAmendmentsPermitted)

/-- C-23.1, s. 104. -/
def assemblySanctionAdoption (verifiedApplicableVersion : Prop)
    (sanctionRecommended reportAdopted : Prop) (supportingVotes assemblyMembers : Nat) : Prop :=
  verifiedApplicableVersion ∧ (sanctionRecommended ∧ reportAdopted ∧ 0 < assemblyMembers ∧ 2 * assemblyMembers ≤ 3 * supportingVotes)

/-- C-23.1, s. 105. -/
def assemblyAppliesEthicsSanctions (verifiedApplicableVersion : Prop)
    (nationalAssembly sanctionUnderChapter : Prop) : Prop :=
  verifiedApplicableVersion ∧ (nationalAssembly ∧ sanctionUnderChapter)

/-- C-23.1, s. 106. -/
def ethicsMonetaryDecisionEnforceability (verifiedApplicableVersion : Prop)
    (assemblyOrdersQualifyingPaymentOrDelivery homologatedByCompetentCourt : Prop) : Prop :=
  verifiedApplicableVersion ∧ (assemblyOrdersQualifyingPaymentOrDelivery ∧ homologatedByCompetentCourt)

/-- C-23.1, s. 107. -/
def ethicsCollectionsIntoRevenueFund (verifiedApplicableVersion : Prop)
    (collectedUnderCode paidIntoConsolidatedRevenueFund : Prop) : Prop :=
  verifiedApplicableVersion ∧ (collectedUnderCode → paidIntoConsolidatedRevenueFund)

/-- C-23.1, s. 108. -/
def jurisconsultAppointment (verifiedApplicableVersion : Prop)
    (officeUnanimousVote appointedPersonIsMember : Prop) : Prop :=
  verifiedApplicableVersion ∧ (officeUnanimousVote ∧ ¬ appointedPersonIsMember)

/-- C-23.1, s. 109. -/
def jurisconsultOpinionDisclosure (verifiedApplicableVersion : Prop)
    (memberConcernedConsents : Prop) : Prop :=
  verifiedApplicableVersion ∧ (memberConcernedConsents)

/-- C-23.1, s. 110. -/
def jurisconsultNoOpinionDuringInquiry (verifiedApplicableVersion : Prop)
    (verificationOrInquiryOngoing opinionGiven : Prop) : Prop :=
  verifiedApplicableVersion ∧ (verificationOrInquiryOngoing → ¬ opinionGiven)

/-- C-23.1, s. 111. -/
def jurisconsultEmploymentConditions (verifiedApplicableVersion : Prop)
    (needed determinedByOfficeOfAssembly : Prop) : Prop :=
  verifiedApplicableVersion ∧ (needed → determinedByOfficeOfAssembly)

/-- C-23.1, s. 112. -/
def jurisconsultTermLimit (verifiedApplicableVersion : Prop)
    (years : Nat) : Prop :=
  verifiedApplicableVersion ∧ (years ≤ 5)

/-- C-23.1, s. 113. -/
def accessActEthicsExclusion (verifiedApplicableVersion : Prop)
    (codeOrOtherLawAssignsCommissionerFunction accessActApplied : Prop) : Prop :=
  verifiedApplicableVersion ∧ (codeOrOtherLawAssignsCommissionerFunction → ¬ accessActApplied)

/-- C-23.1, s. 114. -/
def fiveYearEthicsReviewCycle (verifiedApplicableVersion : Prop)
    (cycleNumber reportingYear : Nat) : Prop :=
  verifiedApplicableVersion ∧ (reportingYear = 2015 + 5 * cycleNumber)

/-- C-23.1, s. 127. -/
def jurisconsultConflictRegulationScope (verifiedApplicableVersion : Prop)
    (appointedUnder108 regulationOfNovember23_1983Decision57Applies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (appointedUnder108 → regulationOfNovember23_1983Decision57Applies)

/-- C-23.1, s. 128. -/
def transitionalAssemblyStaffEthics (verifiedApplicableVersion : Prop)
    (newRulesUnder1243Commenced coveredNonSupportStaffOfSpecifiedMember : Prop) : Prop :=
  verifiedApplicableVersion ∧ (¬ newRulesUnder1243Commenced ∧ coveredNonSupportStaffOfSpecifiedMember)

/-- C-23.1, s. 129. -/
def transitionalMinisterialStaffEthics (verifiedApplicableVersion : Prop)
    (rulesUnderExecutivePowerAct117Commenced qualifyingMinisterialOfficeStaff : Prop) : Prop :=
  verifiedApplicableVersion ∧ (¬ rulesUnderExecutivePowerAct117Commenced ∧ qualifyingMinisterialOfficeStaff)

/-- C-23.1, s. 130. -/
def initialDisclosureTimeliness (verifiedApplicableVersion : Prop)
    (isMinisterInOfficeJuly1_2011 isNonMinisterMemberInOfficeOctober1_2011 : Prop) (filingDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ ((isMinisterInOfficeJuly1_2011 → filingDate ≤ 20110930) ∧ (isNonMinisterMemberInOfficeOctober1_2011 → filingDate ≤ 20111231))

/-- C-23.1, s. 131. -/
def commissionerEarlyNonMinisterOpinionRestriction (verifiedApplicableVersion : Prop)
    (nonMinisterMember : Prop) (requestAcceptedDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (nonMinisterMember → 20111001 ≤ requestAcceptedDate)

/-- C-23.1, s. 132. -/
def jurisconsultReceiptStart (verifiedApplicableVersion : Prop)
    (isCabinetMinister : Bool) (requestAcceptedDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ ((if isCabinetMinister then 20110701 else 20111001) ≤ requestAcceptedDate)

end QuebecLaw.AssemblyEthics.Provisions067To133
