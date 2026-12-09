namespace QuebecLaw.Police

/-- P-13.1, s. 289.4. -/
def independentInvestigationRegulationRequirementsMet
    (governmentRegulatesProceedingsFor289_1FirstParagraphEvents
      setsDutiesOfInvolvedAndWitnessOfficersAndForceDirector : Bool) : Bool :=
  governmentRegulatesProceedingsFor289_1FirstParagraphEvents &&
    setsDutiesOfInvolvedAndWitnessOfficersAndForceDirector

inductive IndependentInvestigationsBureauMember where
  | director | assistantDirector | investigationCoordinator | investigationSupervisor | investigator
  deriving DecidableEq, Repr

/-- P-13.1, s. 289.5. -/
def independentInvestigationsBureauIsSpecializedPoliceForce : Bool := true

def bureauMemberIsPeaceOfficerThroughoutQuebec (memberOfBureau : Bool) : Bool :=
  memberOfBureau

def bureauDirectorActsAsPoliceForceDirector : Bool := true

inductive IndependentInvestigationMissionSource where
  | occurrenceOrAllegationUnder289_1 | ministerEntrustsUnder289 | ministerEntrustsUnder289_3 | other
  deriving DecidableEq, Repr

/-- P-13.1, s. 289.6. -/
def investigationWithinBureauMission (source : IndependentInvestigationMissionSource) : Bool :=
  source != .other

inductive BureauLeadershipPosition where
  | director | assistantDirector
  deriving DecidableEq, Repr

/-- P-13.1, ss. 289.7–289.8. Selection is required for a new appointment.
Assistant director selection additionally requires consultation with the director. -/
def bureauLeadershipSelectionProcessApplies (termRenewal : Bool) : Bool := !termRenewal

def bureauLeadershipShortlistRequirementsMet
    (position : BureauLeadershipPosition)
    (ministerFormedCommittee chosenCandidateFromList directorConsultedIfApplicable : Bool)
    (candidatesDeclaredFit : Nat) : Bool :=
  ministerFormedCommittee && chosenCandidateFromList && (3 ≤ candidatesDeclaredFit) &&
    (position != .assistantDirector || directorConsultedIfApplicable)

structure BureauLeadershipSelectionCommittee where
  deputyJusticeMinisterOrRepresentative : Bool
  bureauDirector : Bool
  barreauRecommendedAdvocate : Bool
  recommendedFormerPoliceDirectorNotPeaceOfficer : Bool
  treasuryBoardSecretaryOrRepresentative : Bool
  policeSchoolExecutiveDirector : Bool
  schoolDirectorUnableToParticipate : Bool
  approvedExecutiveCommitteeMemberDesignatedBySchoolDirector : Bool

def BureauLeadershipSelectionCommittee.compliant
    (c : BureauLeadershipSelectionCommittee) (position : BureauLeadershipPosition) : Bool :=
  (if position == .director then c.deputyJusticeMinisterOrRepresentative else c.bureauDirector) &&
    c.barreauRecommendedAdvocate && c.recommendedFormerPoliceDirectorNotPeaceOfficer &&
    c.treasuryBoardSecretaryOrRepresentative &&
    (if c.schoolDirectorUnableToParticipate then
      c.approvedExecutiveCommitteeMemberDesignatedBySchoolDirector
    else c.policeSchoolExecutiveDirector)

def bureauLeadershipCandidateAssessmentCompliant
    (criteriaBasedOnRelevantKnowledgeExperienceAndQualifications
      reportToMinisterListsInterviewedCandidatesFoundFit candidateRecordsKeptConfidential : Bool) :
    Bool :=
  criteriaBasedOnRelevantKnowledgeExperienceAndQualifications &&
    reportToMinisterListsInterviewedCandidatesFoundFit && candidateRecordsKeptConfidential

def bureauLeadershipSelectionCommitteeCompensationCompliant
    (unpaidOrRemuneratedOnlyOnGovernmentTerms dutyExpensesReimbursedOnGovernmentTerms : Bool) :
    Bool :=
  unpaidOrRemuneratedOnlyOnGovernmentTerms && dutyExpensesReimbursedOnGovernmentTerms

/-- P-13.1, s. 289.9. Leadership and public-service employee routes use historical
peace officer status outside the Bureau. -/
def bureauLeadershipMinimumRequirementsMet
    (retiredJudge advocate neverPeaceOfficerOutsideBureau meets115FirstParagraphExceptSubparagraph4 :
      Bool) (yearsOfBarMembership : Nat) : Bool :=
  (retiredJudge || (advocate && (15 ≤ yearsOfBarMembership))) &&
    neverPeaceOfficerOutsideBureau && meets115FirstParagraphExceptSubparagraph4

def bureauLeadershipAppointmentCompliant (governmentAppointed minimumRequirementsMet : Bool) :
    Bool :=
  governmentAppointed && minimumRequirementsMet

/-- P-13.1, s. 289.10. -/
def bureauInvestigationPersonnelAppointmentCompliant
    (appointedByDirector followsDirectorStaffingPlanAndStandards : Bool) : Bool :=
  appointedByDirector && followsDirectorStaffingPlanAndStandards

def bureauInvestigationPersonnelTermsCompliant
    (directorSetTerms subjectToCollectiveAgreement followsGovernmentConditions : Bool) : Bool :=
  directorSetTerms && subjectToCollectiveAgreement && followsGovernmentConditions

def bureauDirectorEncouragesInvestigatorParity
    (promotesParityBetweenInvestigatorsWithAndWithoutPeaceOfficerHistory : Bool) : Bool :=
  promotesParityBetweenInvestigatorsWithAndWithoutPeaceOfficerHistory

/-- P-13.1, s. 289.11. Current peace officer status outside the Bureau disqualifies. -/
def bureauInvestigationPersonnelMinimumRequirementsMet
    (meets115FirstParagraphExceptSubparagraph4 currentlyPeaceOfficerOutsideBureau : Bool) :
    Bool :=
  meets115FirstParagraphExceptSubparagraph4 && !currentlyPeaceOfficerOutsideBureau

def bureauInvestigationPersonnelSelectionRegulationRequired : Bool := true

/-- P-13.1, s. 289.12. -/
def bureauLeadershipFixedTermCompliant (fixedTerm : Bool) (termYears : Nat) : Bool :=
  fixedTerm && (termYears ≤ 5)

def bureauLeadershipHoldsOver (termExpired reappointedOrReplaced : Bool) : Bool :=
  termExpired && !reappointedOrReplaced

def bureauLeadershipEmploymentTermsCompliant
    (governmentSetsPayBenefitsAndOtherTerms functionsPerformedFullTime : Bool) : Bool :=
  governmentSetsPayBenefitsAndOtherTerms && functionsPerformedFullTime

inductive BureauMemberOathRecipient where
  | courtOfQuebecJudge | bureauDirector | other
  deriving DecidableEq, Repr

/-- P-13.1, s. 289.13. -/
def bureauMemberOathsCompliant
    (member : IndependentInvestigationsBureauMember) (recipient : BureauMemberOathRecipient)
    (schedulesAAndBOathsTaken : Bool) : Bool :=
  schedulesAAndBOathsTaken &&
    match member with
    | .director => recipient == .courtOfQuebecJudge
    | _ => recipient == .bureauDirector

def bureauDirectorMayAdministerOath
    (exercisesFunctions inQuebec oathWithinAuthorityOfCommissionerUnderT16 : Bool) : Bool :=
  exercisesFunctions && inQuebec && oathWithinAuthorityOfCommissionerUnderT16

/-- P-13.1, ss. 289.14–289.16. -/
def bureauMemberTrainingRegulationRequired : Bool := true

def bureauEmployeeAppointmentCompliant
    (appointedUnderPublicServiceAct meets115FirstParagraphExceptSubparagraph4
      neverPeaceOfficerOutsideBureau : Bool) : Bool :=
  appointedUnderPublicServiceAct && meets115FirstParagraphExceptSubparagraph4 &&
    neverPeaceOfficerOutsideBureau

def bureauDirectorManagementDutiesMet
    (directsActivities coordinatesWork definesMemberAndEmployeeDutiesAndResponsibilities
      assistedByAssistantDirector : Bool) : Bool :=
  directsActivities && coordinatesWork && definesMemberAndEmployeeDutiesAndResponsibilities &&
    assistedByAssistantDirector

inductive BureauActingDirectorCircumstance where
  | directorAbsentOrUnable | officeVacant (monthsInInterim : Nat) | other
  deriving DecidableEq, Repr

/-- P-13.1, s. 289.17. The 18-month cap applies to vacancy. -/
def bureauAssistantDirectorActsAsInterim : BureauActingDirectorCircumstance → Bool
  | .directorAbsentOrUnable => true
  | .officeVacant months => months ≤ 18
  | .other => false

inductive BureauSignatureRole where
  | director | assistantDirector | investigator | employee | other
  deriving DecidableEq, Repr

/-- P-13.1, s. 289.18. Signature by the director makes a delegation effective;
Gazette publication is a separate obligation. -/
def bureauSignatureDelegationInForce (signedByDirector : Bool) : Bool := signedByDirector

def bureauSignatureDelegationPublicationRequired : Bool := true

def bureauDocumentSignatureConditionMet
    (signer : BureauSignatureRole) (effectiveDelegationCoversSignature : Bool) : Bool :=
  match signer with
  | .director | .assistantDirector => true
  | .investigator | .employee => effectiveDelegationCoversSignature
  | .other => false

/-- P-13.1, s. 289.19. Past membership or employment in the investigated force disqualifies. -/
def bureauPrincipalInvestigatorDesignationCompliant
    (designatedByDirectorOrDirectorsDesignatedMember investigatorPreviouslyMemberOrEmployeeOfInvestigatedForce :
      Bool) : Bool :=
  designatedByDirectorOrDirectorsDesignatedMember && !investigatorPreviouslyMemberOrEmployeeOfInvestigatedForce

/-- P-13.1, s. 289.20. -/
def policeForceMustProvideRequestedBureauSupport
    (requestByBureauDirectorOrDesignatedMember : Bool) (policeServiceLevel : Nat) : Bool :=
  requestByBureauDirectorOrDesignatedMember && (4 ≤ policeServiceLevel)

def policeForcePersonnelMustCooperateWithBureauSupport
    (directorMemberOrEmployeeOfForce qualifyingBureauSupportRequest : Bool) : Bool :=
  directorMemberOrEmployeeOfForce && qualifyingBureauSupportRequest

def policeForceBureauSupportTermsRegulationRequired : Bool := true

/-- P-13.1, ss. 289.21.1–289.23. -/
def bureauDirectorMustPubliclyGiveTerminationReasons
    (terminationDecisionUnder289_1_1FirstParagraph : Bool) : Bool :=
  terminationDecisionUnder289_1_1FirstParagraph

def bureauPublicActivityUpdateScheduleCompliant
    (updatesDuringYear maximumMonthsBetweenUpdates : Nat) : Bool :=
  (2 ≤ updatesDuringYear) && (maximumMonthsBetweenUpdates ≤ 8)

def bureauCommunicationsRulesMayBeInSection289_4Regulation
    (addressDirectorCommunicationsWithPublicOrCoveredFamilyMembers : Bool) : Bool :=
  addressDirectorCommunicationsWithPublicOrCoveredFamilyMembers

/-- P-13.1, ss. 289.24–289.26. -/
def bureauFiscalYearEnd : Nat × Nat := (3, 31)

def bureauAnnualBudgetEstimatesCompliant
    (directorSubmittedNextFiscalYearEstimatesToMinister meetsMinisterFormContentAndSchedule : Bool) :
    Bool :=
  directorSubmittedNextFiscalYearEstimatesToMinister && meetsMinisterFormContentAndSchedule

def bureauWrittenAdviceOrRecommendationToMinisterAuthorized
    (bureauConsidersSubjectAppropriate relatesToBureauMission : Bool) : Bool :=
  bureauConsidersSubjectAppropriate && relatesToBureauMission

/-- P-13.1, s. 289.27. -/
structure BureauAnnualManagementReportContents where
  investigationsAssigned : Bool
  investigationsInProgress : Bool
  completedCountsAndAverageDurationsByTypeAndForIndigenousInvolvement : Bool
  investigatorCountsIncludingNoPriorPeaceOfficerHistory : Bool
  requestedSupportAndCostsForLevel4Or5Forces : Bool
  otherMinisterRequiredInformation : Bool

def BureauAnnualManagementReportContents.complete (c : BureauAnnualManagementReportContents) :
    Bool :=
  c.investigationsAssigned && c.investigationsInProgress &&
    c.completedCountsAndAverageDurationsByTypeAndForIndigenousInvolvement &&
    c.investigatorCountsIncludingNoPriorPeaceOfficerHistory &&
    c.requestedSupportAndCostsForLevel4Or5Forces && c.otherMinisterRequiredInformation

def bureauAnnualManagementReportTimely (submittedToMinisterByJuly31 : Bool) : Bool :=
  submittedToMinisterByJuly31

def bureauAnnualManagementReportTablingTimely (daysSinceReceiptOrApplicableResumption : Nat) :
    Bool :=
  daysSinceReceiptOrApplicableResumption ≤ 30

def policeForceBureauSupportCostReportRequired (policeServiceLevel : Nat) : Bool :=
  policeServiceLevel == 4 || policeServiceLevel == 5

def policeForceBureauSupportCostReportCompliant
    (sentToBureauDirectorBeforeApril1 inBureauDirectorsPrescribedForm
      detailsPreviousFiscalYearCostsOfEachSupportService : Bool) : Bool :=
  sentToBureauDirectorBeforeApril1 && inBureauDirectorsPrescribedForm &&
    detailsPreviousFiscalYearCostsOfEachSupportService

end QuebecLaw.Police
