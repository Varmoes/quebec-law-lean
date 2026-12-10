namespace QuebecLaw.FinancialCooperatives.FederationMembershipAndMeetings

/-- Section 285. Class limitation to auxiliary members and credit unions. -/
def FederationMembershipClassEligible
    (auxiliaryMember creditUnion : Prop) : Prop :=
  auxiliaryMember ∨ creditUnion

/-- Section 286. Eligible classes for discretionary auxiliary admission. -/
def AuxiliaryAdmissionEligible
    (outsideQuebecCooperativeWithSimilarMission serviceUser creditUnionUnderAct : Prop) : Prop :=
  outsideQuebecCooperativeWithSimilarMission ∨ (serviceUser ∧ ¬ creditUnionUnderAct)

/-- Section 287. By-law authority over auxiliary classes, admission, rights and exit or discipline. -/
def AuxiliaryMemberRulesMayBeSet
    (federationByLaw addressesListedAuxiliaryMatters : Prop) : Prop :=
  federationByLaw ∧ addressesListedAuxiliaryMatters

/-- Section 287.1. Limits participating classes to the first paragraph of section 286. -/
def ParticipatingAuxiliaryClassEligible
    (auxiliaryWithin286FirstParagraph groupDeterminedByByLaw : Prop) : Prop :=
  auxiliaryWithin286FirstParagraph ∧ groupDeterminedByByLaw

/-- Section 288. Non-participating auxiliaries have no vote and their representatives are ineligible for office. -/
def AuxiliaryVotingAndOfficeBarApplies
    (auxiliaryMember participatingAuxiliaryMember : Prop) : Prop :=
  auxiliaryMember ∧ ¬ participatingAuxiliaryMember

/-- Section 288.1. Regulatory ceiling and aggregate 30 percent meeting cap. -/
def ParticipatingAuxiliaryVotesWithinCaps
    (withinRegulatoryLimits : Prop) (auxiliaryVotes totalVotes : Nat) : Prop :=
  withinRegulatoryLimits ∧ 10 * auxiliaryVotes ≤ 3 * totalVotes

/-- Section 289. Admission application exception and undertaking and share requirements. -/
def AdmissionCoreRequirementsSatisfied
    (foundingCreditUnion applicationSubmitted complianceUndertaking qualifyingSharesSubscribedAndPaid : Prop) : Prop :=
  (foundingCreditUnion ∨ applicationSubmitted) ∧ complianceUndertaking ∧ qualifyingSharesSubscribedAndPaid

/-- Section 290. Constitution triggers effect for an accepted founders’ application. -/
def FoundersAdmissionEffective
    (applicationAccepted creditUnionConstituted : Prop) : Prop :=
  applicationAccepted ∧ creditUnionConstituted

/-- Section 291. Required subjects of federation membership by-laws. -/
def MembershipByLawCoverageSatisfied
    (admissionConditions rightsAndObligations withdrawalAndExpulsionConditions : Prop) : Prop :=
  admissionConditions ∧ rightsAndObligations ∧ withdrawalAndExpulsionConditions

/-- Section 292. Alternative effective-expulsion gates. -/
def ExpulsionCanTakeEffect
    (expulsionDecided alternativeAdmissionUndertaking newFederationConstituted amendmentArticlesReceived amalgamatedWithOtherFederationMember dissolved ministerialExemption : Prop) : Prop :=
  expulsionDecided ∧ (alternativeAdmissionUndertaking ∨ (newFederationConstituted ∧ amendmentArticlesReceived) ∨ amalgamatedWithOtherFederationMember ∨ dissolved ∨ ministerialExemption)

/-- Section 293. Organisation meeting consists of signatories acting as representatives. -/
def OrganisationMeetingParticipantEligible
    (signedArticlesAsRepresentative : Prop) : Prop :=
  signedArticlesAsRepresentative

/-- Section 294. Required federation by-law meeting topics. -/
def FederationMeetingByLawCoverageSatisfied
    (representation votingAndRepresentationCriteria callingRules procedureRules groupedMeetingAndEquipmentRules : Prop) : Prop :=
  representation ∧ votingAndRepresentationCriteria ∧ callingRules ∧ procedureRules ∧ groupedMeetingAndEquipmentRules

/-- Section 294.1. By-law authority and capability gate for remote participation conditions. -/
def RemoteParticipationTermsAuthorized
    (authorizedByByLaws instantaneousCommunicationAndVoting : Prop) : Prop :=
  authorizedByByLaws ∧ instantaneousCommunicationAndVoting

/-- Section 295. Federation by-laws may establish councils for groups. -/
def RepresentativeCouncilsMayBeEstablished
    (establishedByFederationByLaws : Prop) : Prop :=
  establishedByFederationByLaws

/-- Section 296. Alternative general-meeting composition when councils established. -/
def CouncilModelMeetingParticipantEligible
    (councilsEstablished councilMember president personDesignatedByByLaw : Prop) : Prop :=
  councilsEstablished ∧ (councilMember ∨ president ∨ personDesignatedByByLaw)

/-- Section 297. Required subjects when establishing councils. -/
def CouncilTermsByLawRequirementsSatisfied
    (electionGroups councilNumberFunctionAndRules representativeCounts appointmentAndElectionNotices termsOfOffice meetingNotices meetingProcedures groupedMeetingAndEquipmentRules otherOrganisationRules : Prop) : Prop :=
  electionGroups ∧ councilNumberFunctionAndRules ∧ representativeCounts ∧ appointmentAndElectionNotices ∧ termsOfOffice ∧ meetingNotices ∧ meetingProcedures ∧ groupedMeetingAndEquipmentRules ∧ otherOrganisationRules

/-- Section 297.1. Board-set allowance subject to prior meeting-set aggregate maximum. -/
def AttendanceAllowancePaymentEligible
    (maximumSetByGeneralMeeting amountSetByBoard : Prop) (aggregatePayment maximum : Nat) : Prop :=
  maximumSetByGeneralMeeting ∧ amountSetByBoard ∧ aggregatePayment ≤ maximum

/-- Section 298. Entity auxiliary single representative requirement and participating exception. -/
def AuxiliaryRepresentativeEligible
    (representedMemberNotNaturalPerson participatingAuxiliary singleNaturalRepresentative : Prop) : Prop :=
  representedMemberNotNaturalPerson ∧ (participatingAuxiliary ∨ singleNaturalRepresentative)

/-- Section 299. Default one vote subject to section 294 allocations. -/
def DefaultMeetingVoteApplies
    (generalMeetingMember differentAllocationUnder294 : Prop) : Prop :=
  generalMeetingMember ∧ ¬ differentAllocationUnder294

/-- Section 299.1. Numerical majority branches for non-election decisions before tie procedure. -/
def MeetingApprovalThreshold
    (requiresTwoThirds : Bool) (votesInFavour votesCast : Nat) : Prop :=
  votesInFavour ≤ votesCast ∧ (if requiresTwoThirds then 0 < votesCast ∧ 2 * votesCast ≤ 3 * votesInFavour else votesCast < 2 * votesInFavour)

/-- Section 299.2. Special and ordinary resolution names according to threshold. -/
def ResolutionKind
    (requiresTwoThirds : Bool) : String :=
  if requiresTwoThirds then "special" else "ordinary"

/-- Section 300. General-meeting adoption by special resolution. -/
def FederationByLawsAdoptionSatisfied
    (specialResolutionOfGeneralMeeting : Prop) : Prop :=
  specialResolutionOfGeneralMeeting

/-- Section 301. Unanimously signed resolution has meeting force. -/
def SignedResolutionHasMeetingForce
    (allEligibleVotersSigned : Prop) : Prop :=
  allEligibleVotersSigned

/-- Section 302. Chair’s declaration plus minutes, absent ballot demand. -/
def MinutesArePrimaFacieEvidence
    (ballotDemanded chairDeclaredPassed minuteEntry : Prop) : Prop :=
  ¬ ballotDemanded ∧ chairDeclaredPassed ∧ minuteEntry

/-- Section 303. Four-month annual meeting deadline. -/
def AnnualMeetingTimely
    (monthsAfterFiscalYearEnd : Nat) : Prop :=
  monthsAfterFiscalYearEnd ≤ 4

/-- Section 304. Discretionary special meeting order by listed organs or designated persons. -/
def SpecialMeetingOrderAuthorized
    (advisable authorizedOfficeOrByLawDesignation : Prop) : Prop :=
  advisable ∧ authorizedOfficeOrByLawDesignation

/-- Section 305. One hundred, one-third or authorized quorum route with specified matters. -/
def SpecialMeetingRequisitionSatisfied
    (mattersSpecified quorumRouteInByLaws : Prop) (signatories totalMembers quorum : Nat) : Prop :=
  mattersSpecified ∧ signatories ≤ totalMembers ∧ (100 ≤ signatories ∨ (0 < totalMembers ∧ totalMembers ≤ 3 * signatories) ∨ (quorumRouteInByLaws ∧ quorum ≤ signatories))

/-- Section 305.1. Five grounds excluding items in a requisition. -/
def RequisitionMatterAdmissible
    (alreadyScheduled beyondMembersPowers personalClaimOrGrievance insufficientNexus rejectedWithinPriorYear : Prop) : Prop :=
  ¬ (alreadyScheduled ∨ beyondMembersPowers ∨ personalClaimOrGrievance ∨ insufficientNexus ∨ rejectedWithinPriorYear)

/-- Section 306. Two signatories may call after thirty-day failure. -/
def SignatoriesMayCallSpecialMeeting
    (elapsedThirtyDays notCalledWithinThirtyDays : Prop) (callingSignatories : Nat) : Prop :=
  elapsedThirtyDays ∧ notCalledWithinThirtyDays ∧ 2 ≤ callingSignatories

/-- Section 307. Only noticed matters may be considered. -/
def SpecialMeetingMatterMayBeConsidered
    (specifiedInNotice : Prop) : Prop :=
  specifiedInNotice

end QuebecLaw.FinancialCooperatives.FederationMembershipAndMeetings
