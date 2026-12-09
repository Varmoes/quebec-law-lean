namespace QuebecLaw.Police

/-- P-13.1, s. 193.1. -/
def interprovincialOfficerComplaintAdmissible
    (writtenComplaintToCommissioner officerOfAnotherCanadianProvinceOrTerritory
      conductInAuthorizedQuebecDuties : Bool) : Bool :=
  writtenComplaintToCommissioner && officerOfAnotherCanadianProvinceOrTerritory &&
    conductInAuthorizedQuebecDuties

def adaptedInterprovincialOfficerComplaintProvisionApplies (sectionNumber : Nat) : Bool :=
  [144, 164, 165, 171, 173, 174, 176].contains sectionNumber ||
    ((150 ≤ sectionNumber) && (sectionNumber ≤ 154)) ||
    ((156 ≤ sectionNumber) && (sectionNumber ≤ 162)) ||
    ((189 ≤ sectionNumber) && (sectionNumber ≤ 193))

/-- P-13.1, s. 193.2. No penalty is available under this Act through this route. -/
def interprovincialOfficerComplaintInformationDutiesMet
    (explainedComplaintProcess explainedNoPenaltyUnderAct providedHomeAuthorityContactDetails :
      Bool) : Bool :=
  explainedComplaintProcess && explainedNoPenaltyUnderAct && providedHomeAuthorityContactDetails

/-- P-13.1, s. 193.3. -/
def interprovincialComplaintInitialTransmissionCompliant
    (complaintAndCollectedEvidenceSentToHomeAuthorityAndAuthorizingOfficial : Bool)
    (daysSinceReceipt : Nat) : Bool :=
  complaintAndCollectedEvidenceSentToHomeAuthorityAndAuthorizingOfficial && (daysSinceReceipt ≤ 20)

inductive InterprovincialComplaintRoute where
  | conciliation | retainedByCommissioner | rejection
  deriving DecidableEq, Repr

/-- P-13.1, s. 193.4. -/
def interprovincialComplaintRouteAuthorized (caseUnder148 : Bool) :
    InterprovincialComplaintRoute → Bool
  | .conciliation | .rejection => true
  | .retainedByCommissioner => caseUnder148

/-- P-13.1, s. 193.5. The clock uses the applicable complaint receipt or officer identification date. -/
def interprovincialComplaintPreliminaryDispositionCompliant
    (preliminaryAnalysisCompleted routeDecided decisionSentToComplainantHomeAuthorityAndOfficial
      possibleCriminalOffence immediateReferralToAppropriatePoliceForce
      conciliationApplicable conciliatorDesignatedAndFileSent : Bool)
    (daysFromReceiptOrIdentification : Nat) : Bool :=
  (daysFromReceiptOrIdentification ≤ 60) && preliminaryAnalysisCompleted && routeDecided &&
    decisionSentToComplainantHomeAuthorityAndOfficial &&
    (!possibleCriminalOffence || immediateReferralToAppropriatePoliceForce) &&
    (!conciliationApplicable || conciliatorDesignatedAndFileSent)

def interprovincialComplaintOfficerAndDirectorNotificationCompliant
    (authorizingOfficialNotifiedOfficerAndForceDirector complaintSubstance
      eventIdentifyingFacts commissionerDecision : Bool) : Bool :=
  authorizingOfficialNotifiedOfficerAndForceDirector && complaintSubstance &&
    eventIdentifyingFacts && commissionerDecision

/-- P-13.1, s. 193.6. The Commissioner considers all circumstances, including
nature and gravity, in ordering an investigation. -/
def commissionerMayOrderInterprovincialInvestigation
    (considersInvestigationWarrantedInAllCircumstances : Bool) : Bool :=
  considersInvestigationWarrantedInAllCircumstances

def commissionerMayRefuseOrStopInterprovincialInvestigation
    (frivolousVexatiousOrBadFaith refusesConciliationWithoutValidReason
      refusesToCooperateInInvestigation investigationOrContinuationUnnecessary : Bool) : Bool :=
  frivolousVexatiousOrBadFaith || refusesConciliationWithoutValidReason ||
    refusesToCooperateInInvestigation || investigationOrContinuationUnnecessary

/-- P-13.1, s. 193.7. Notice and reasons go to three recipients, with separate
advice to the complainant about review. -/
def interprovincialInvestigationDecisionNoticeCompliant
    (writtenReasonsToComplainantHomeAuthorityAndAuthorizingOfficial
      advisedComplainantOfReviewRight authorizingOfficialNotifiedOfficerAndDirectorInWriting : Bool) :
    Bool :=
  writtenReasonsToComplainantHomeAuthorityAndAuthorizingOfficial &&
    advisedComplainantOfReviewRight && authorizingOfficialNotifiedOfficerAndDirectorInWriting

def interprovincialInvestigationReviewRequestEligible
    (newFactsOrElementsSubmitted : Bool) (daysFromNotice : Nat) : Bool :=
  newFactsOrElementsSubmitted && (daysFromNotice ≤ 15)

def interprovincialInvestigationReviewDecisionTimely (daysFromReviewRequest : Nat) : Bool :=
  daysFromReviewRequest ≤ 10

def interprovincialInvestigationReviewDecisionFinal : Bool := true

/-- P-13.1, s. 193.8. The exception applies when the Commissioner considers
notice could adversely affect the investigation. Later notices are required as needed. -/
def interprovincialInvestigationStatusNoticeCompliant
    (noticeMightAdverselyAffectInvestigation writtenNoticeToComplainantHomeAuthorityAndOfficial
      officialSentCopyToOfficerAndDirector : Bool)
    (daysAfterDecisionToInvestigate : Nat) : Bool :=
  noticeMightAdverselyAffectInvestigation ||
    ((daysAfterDecisionToInvestigate ≤ 45) &&
      writtenNoticeToComplainantHomeAuthorityAndOfficial && officialSentCopyToOfficerAndDirector)

def laterInterprovincialInvestigationStatusNoticeRequired
    (noticeNeededDuringInvestigation commissionerConsidersNoticeMightAdverselyAffectInvestigation :
      Bool) : Bool :=
  noticeNeededDuringInvestigation &&
    !commissionerConsidersNoticeMightAdverselyAffectInvestigation

/-- P-13.1, s. 193.9. A supplementary investigation is discretionary on the home authority's request. -/
def interprovincialInvestigationCompletionCommunicationsMet
    (reportSentToHomeAuthorityAndAuthorizingOfficial
      complainantNotifiedInWritingOfCompletionAndTransmission : Bool) : Bool :=
  reportSentToHomeAuthorityAndAuthorizingOfficial &&
    complainantNotifiedInWritingOfCompletionAndTransmission

def commissionerMayConductSupplementaryInterprovincialInvestigation
    (homeAuthorityRequested : Bool) : Bool :=
  homeAuthorityRequested

def commissionerInterprovincialComplaintJurisdictionEnded
    (reportTransmitted supplementaryInvestigationApplicable supplementaryInvestigationCompleted :
      Bool) : Bool :=
  if supplementaryInvestigationApplicable then supplementaryInvestigationCompleted
  else reportTransmitted

/-- P-13.1, s. 193.10. -/
def commissionerMustInvestigateInterprovincialOfficerOnMinisterRequest
    (ministerRequested concernsQuebecConductOfPoliceOfficerFromAnotherCanadianJurisdiction : Bool) :
    Bool :=
  ministerRequested && concernsQuebecConductOfPoliceOfficerFromAnotherCanadianJurisdiction

/-- P-13.1, s. 194. -/
inductive PoliceEthicsTribunalMatter where
  | ethicsCitation | commissionerDecisionReviewUnder181
  | remissionOrRevocationApplicationUnderSubdivision4 | other
  deriving DecidableEq, Repr

def policeEthicsTribunalHasExclusiveJurisdiction (matter : PoliceEthicsTribunalMatter) : Bool :=
  matter != .other

/-- P-13.1, s. 195. A citation follows investigation and seeks a finding on a
potentially sanctionable Code of ethics transgression. -/
def policeEthicsCitationMatchesStatutoryPurpose
    (followsPoliceConductInvestigation seeksFindingOnPotentiallySanctionableCodeTransgression :
      Bool) : Bool :=
  followsPoliceConductInvestigation && seeksFindingOnPotentiallySanctionableCodeTransgression

/-- P-13.1, ss. 196–197. -/
def policeEthicsTribunalSeatRequirementsMet
    (governmentDeterminedSeatInVilleDeQuebec locationAndChangesPublishedInGazette : Bool) :
    Bool :=
  governmentDeterminedSeatInVilleDeQuebec && locationAndChangesPublishedInGazette

def policeEthicsTribunalMaySitInPerson
    (placeInQuebec occupiedByPoliceForceOrPoliceEthicsCommissioner : Bool) : Bool :=
  placeInQuebec && !occupiedByPoliceForceOrPoliceEthicsCommissioner

def policeEthicsTribunalMayHearAtDistance (personsCanHearAndSeeEachOtherInRealTime : Bool) :
    Bool :=
  personsCanHearAndSeeEachOtherInRealTime

def courtOfQuebecClerkMustProvideEthicsTribunalPremisesFree
    (hearingLocalityHasCourtOfQuebec courtSittingOnPremisesAtRelevantTime : Bool) : Bool :=
  hearingLocalityHasCourtOfQuebec && !courtSittingOnPremisesAtRelevantTime

/-- P-13.1, ss. 198–199. -/
def policeEthicsTribunalAdvocateEligibility (advocate : Bool) (yearsSinceBarAdmission : Nat) :
    Bool :=
  advocate && (10 ≤ yearsSinceBarAdmission)

def policeEthicsTribunalMemberTermCompliant (governmentAppointed : Bool) (years : Nat) : Bool :=
  governmentAppointed && (years ≤ 5)

def policeEthicsTribunalRosterIndigenousRequirementMet
    (hasIndigenousCommunityMemberToActWhenInquiryConcernsIndigenousOfficer : Bool) : Bool :=
  hasIndigenousCommunityMemberToActWhenInquiryConcernsIndigenousOfficer

def policeEthicsTribunalMemberTermRenewable : Bool := true

def policeEthicsTribunalMayContinueAssignedMatterAfterTerm
    (memberDesignatedForMatterUnder205 chairPermitsContinuation : Bool) : Bool :=
  memberDesignatedForMatterUnder205 && chairPermitsContinuation

/-- P-13.1, ss. 200–202. -/
def policeEthicsTribunalChairAndViceChairDesignationCompliant
    (governmentDesignated bothAmongFullTimeMembers : Bool) : Bool :=
  governmentDesignated && bothAmongFullTimeMembers

def policeEthicsTribunalFullTimeEmploymentTermsCompliant
    (governmentFixedRemunerationBenefitsAndOtherConditions : Bool) : Bool :=
  governmentFixedRemunerationBenefitsAndOtherConditions

def policeEthicsTribunalPartTimeFeesAndExpensesCompliant
    (governmentDeterminedFeesPaid eligibleDutyExpensesReimbursedOnGovernmentTerms : Bool) :
    Bool :=
  governmentDeterminedFeesPaid && eligibleDutyExpensesReimbursedOnGovernmentTerms

/-- P-13.1, ss. 203–205. -/
def policeEthicsTribunalMemberOathRequirementsMet
    (tookSchedulesBAndDOathsBeforeOffice beforeJudgeOfCourtOfQuebec
      writtenEvidenceSentToMinister : Bool) : Bool :=
  tookSchedulesBAndDOathsBeforeOffice && beforeJudgeOfCourtOfQuebec &&
    writtenEvidenceSentToMinister

def policeEthicsTribunalPersonnelAppointmentsCompliant
    (clerkAndOtherPersonnelAppointedUnderPublicServiceAct : Bool) : Bool :=
  clerkAndOtherPersonnelAppointedUnderPublicServiceAct

def policeEthicsTribunalChairManagementRequirementsMet
    (chairAdministersAndManages chairCoordinatesAndDistributesWork membersFollowRelatedDirectives :
      Bool) : Bool :=
  chairAdministersAndManages && chairCoordinatesAndDistributesWork && membersFollowRelatedDirectives

inductive PoliceEthicsTribunalReplacementRoute where
  | viceChair | governmentAppointeeForAbsenceWithGovernmentSetFees | noneRequired
  deriving DecidableEq, Repr

/-- P-13.1, s. 206. -/
def policeEthicsTribunalReplacementRoute
    (officeholderAbsentOrUnable officeholderIsChair : Bool) : PoliceEthicsTribunalReplacementRoute :=
  if officeholderAbsentOrUnable then
    if officeholderIsChair then .viceChair else .governmentAppointeeForAbsenceWithGovernmentSetFees
  else .noneRequired

/-- P-13.1, ss. 207–209. -/
def policeEthicsTribunalSittingCompositionCompliant (numberOfMembers : Nat) : Bool :=
  numberOfMembers == 1

def policeEthicsTribunalFiscalYearEnd : Nat × Nat := (3, 31)

def policeEthicsTribunalBudgetSubmissionCompliant
    (annualSubmissionToGovernmentForApproval nextFiscalYearBudget
      governmentTimeFormAndContentRequirementsMet : Bool) : Bool :=
  annualSubmissionToGovernmentForApproval && nextFiscalYearBudget &&
    governmentTimeFormAndContentRequirementsMet

end QuebecLaw.Police
