namespace QuebecLaw.AdministrativeJustice.CouncilComplaintsAndCapacity

/-- Section 183. Written complaint, grounds and destination. -/
def complaintForm
    (written brieflyStatesGrounds transmittedToCouncilSeat : Prop) : Prop :=
  written ∧ brieflyStatesGrounds ∧ transmittedToCouncilSeat

/-- Section 184. Recusals and replacement pending the final determination. -/
def complaintRecusals
    (lodgedByCouncilMember lodgingMemberExcludedFromExamination againstCouncilPresidentOrChair : Prop)
    (noFinalDecision respondentExcludedFromSittings replacedByViceOfSameBody : Prop) : Prop :=
  (lodgedByCouncilMember → lodgingMemberExcludedFromExamination) ∧ (againstCouncilPresidentOrChair ∧ noFinalDecision → respondentExcludedFromSittings ∧ replacedByViceOfSameBody)

/-- Section 184.1. Mandatory copy to member. -/
def copyToMember
    (councilSentCopyToConcernedMember : Prop) : Prop :=
  councilSentCopyToConcernedMember

/-- Section 184.2. Committee constitution for complaints other than those lodged by Minister. -/
def admissibilityCommittee
    (appointedMembers section167Paragraph9Members : Nat)
    (otherFourFromQualifyingBodies : Prop) : Prop :=
  appointedMembers = 7 ∧ section167Paragraph9Members = 3 ∧ otherFourFromQualifyingBodies

/-- Section 184.3. Scope of admissibility committee’s information and record powers including confidential relevant records. -/
def screeningInformationPower
    (necessaryInformation relevantRecord : Prop) : Prop :=
  necessaryInformation ∨ relevantRecord

/-- Section 185. Dismissal ground and requirement to transmit a reasoned decision. -/
def screeningDismissal
    (clearlyUnfounded reasonedDecisionCopiedToComplainantAndCouncil : Prop) : Prop :=
  clearlyUnfounded ∧ reasonedDecisionCopiedToComplainantAndCouncil

/-- Section 186. Trigger for the inquiry committee and copying complaint. -/
def inquiryCommitteeTrigger
    (complaintAdmissible lodgedByMinister : Prop) : Prop :=
  complaintAdmissible ∨ lodgedByMinister

/-- Section 187. Inquiry chair qualifications. -/
def inquiryChairSelection
    (councilDesignated committeeMember advocateOrNotary : Prop) : Prop :=
  councilDesignated ∧ committeeMember ∧ advocateOrNotary

/-- Section 188. Incorporated powers with imprisonment exclusion. -/
def inquiryCommissionerPowers
    (commissionerPowerUnderC37 ordersImprisonment : Prop) : Prop :=
  commissionerPowerUnderC37 ∧ ¬ ordersImprisonment

/-- Section 189. Council’s interim suspension of member. -/
def inquirySuspensionGate
    (compellingReason committeeConsulted forInquiryDuration : Prop) : Prop :=
  compellingReason ∧ committeeConsulted ∧ forInquiryDuration

/-- Section 190. Opportunity to be heard before determination. -/
def decisionHearingPrerequisite
    (memberHadOpportunity ministerHadOpportunity complainantHadOpportunity : Prop) : Prop :=
  memberHadOpportunity ∧ ministerHadOpportunity ∧ complainantHadOpportunity

/-- Section 191. Transmission to all three recipients. -/
def complaintReportTransmission
    (reportAndConclusionsSentToMember reportAndConclusionsSentToComplainant reportAndConclusionsSentToMinister : Prop) : Prop :=
  reportAndConclusionsSentToMember ∧ reportAndConclusionsSentToComplainant ∧ reportAndConclusionsSentToMinister

/-- Section 192. Thirty-day immediate suspension following recommendation to dismiss. -/
def immediateDismissalRecommendationSuspension
    (daysSuspended : Nat)
    (dismissalRecommended : Prop) : Prop :=
  dismissalRecommended ∧ daysSuspended = 30

/-- Section 193. Inquiry trigger for permanent incapacity or administrative lapse. -/
def capacityOrOfficeInquiry
    (ministerRequested concernsPermanentIncapacity tribunalPresidentRequested : Prop) : Prop :=
  ministerRequested ∨ (concernsPermanentIncapacity ∧ tribunalPresidentRequested)

/-- Section 194. Incorporated composition, chair, powers and immunity. -/
def adaptedInquiryRules
    (followsSection186ParagraphsTwoAndThree followsSection187 powersAndImmunityUnderSection188 : Prop) : Prop :=
  followsSection186ParagraphsTwoAndThree ∧ followsSection187 ∧ powersAndImmunityUnderSection188

/-- Section 195. Interim suspension during capacity or administrative inquiry. -/
def capacityOrOfficeSuspension
    (compellingReason committeeConsulted forInquiryDuration : Prop) : Prop :=
  compellingReason ∧ committeeConsulted ∧ forInquiryDuration

/-- Section 196. Opportunity to be heard and reasoned report. -/
def capacityOrOfficeHearingAndReport
    (subjectHadOpportunity requesterHadOpportunity reasonedConclusionsSentToCouncil : Prop) : Prop :=
  subjectHadOpportunity ∧ requesterHadOpportunity ∧ reasonedConclusionsSentToCouncil

/-- Section 197. Council’s transmission of conclusions and supplementary materials. -/
def capacityOrOfficeReportTransmission
    (conclusionsSentToSubjectAndRequester applicableRecommendationAndReport recommendationAndReportSentToBoth : Prop) : Prop :=
  conclusionsSentToSubjectAndRequester ∧ (applicableRecommendationAndReport → recommendationAndReportSentToBoth)

/-- Section 198. Source of funding for title. -/
def fundingSource
    (drawnFromAnnualNationalAssemblyAppropriations : Prop) : Prop :=
  drawnFromAnnualNationalAssemblyAppropriations

/-- Section 199. Minister responsible for application of the Act. -/
def responsibleMinister
    (ministerOfJustice : Prop) : Prop :=
  ministerOfJustice

/-- Section 200. Historical implementation report and study deadlines. -/
def implementationReportTiming
    (reportedByAprilFirst2003 studyAndInterestedSubmissionsWithinYearOfTabling : Prop) : Prop :=
  reportedByAprilFirst2003 ∧ studyAndInterestedSubmissionsWithinYearOfTabling

end QuebecLaw.AdministrativeJustice.CouncilComplaintsAndCapacity
