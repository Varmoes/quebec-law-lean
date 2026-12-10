/-! Partial models for I-13.3 archive positions 51–100. -/

namespace QuebecLaw.PublicEducation.Provisions051To100

/-- Section 32. Immunity under C-37 sections 16 and 17. -/
def inquiryMemberHasCommissionImmunity (applies : Prop) (committeeMember conductingInquiry : Prop) : Prop :=
  applies ∧ (committeeMember ∧ conductingInquiry)

/-- Section 33. Teacher heard and decision within 120 days. -/
def committeeFindingsTimely (applies : Prop) (teacherMayPresentObservations findingsDetermined : Prop) (daysFromFiling : Nat) : Prop :=
  applies ∧ (teacherMayPresentObservations ∧ findingsDetermined ∧ daysFromFiling ≤ 120)

/-- Section 34. Mandatory licensing when requirements met. -/
def ministerMustIssueOrRenewLicence (applies : Prop) (requiredConditionsMet : Prop) : Prop :=
  applies ∧ (requiredConditionsMet)

/-- Section 34.1. Relevant conviction bars issuance unless pardoned. -/
def issuanceBarredByConviction (applies : Prop) (criminalOrPenalConviction ministerFindsRelevant pardonObtained : Prop) : Prop :=
  applies ∧ (criminalOrPenalConviction ∧ ministerFindsRelevant ∧ ¬ pardonObtained)

/-- Section 34.2. Pending charge or court order deemed relevant suspends examination. -/
def mustDeferApplicantExamination (applies : Prop) (pendingCriminalOrPenalCharge courtOrder ministerFindsRelevant : Prop) : Prop :=
  applies ∧ ((pendingCriminalOrPenalCharge ∨ courtOrder) ∧ ministerFindsRelevant)

/-- Section 34.3. First-paragraph disciplinary grounds and second-paragraph condition breach. -/
def mayTakeLicenceMeasure (applies : Prop) (holder unpardonedRelevantConviction declarationFailureOrFalsehood failureToReportChange admittedOrCommitteeFoundSeriousFaultOrDerogatoryAct continuingEducationFailure : Prop) : Prop :=
  applies ∧ (holder ∧ (unpardonedRelevantConviction ∨ declarationFailureOrFalsehood ∨ failureToReportChange ∨ admittedOrCommitteeFoundSeriousFaultOrDerogatoryAct ∨ continuingEducationFailure))

/-- Section 34.3. First-paragraph disciplinary grounds and second-paragraph condition breach. -/
def mayDeclineRenewalSuspendOrRevokeForConditionBreach (applies : Prop) (licenceConditionAttached conditionBreached : Prop) : Prop :=
  applies ∧ (licenceConditionAttached ∧ conditionBreached)

/-- Section 34.4. Referral of relevant charge or order. -/
def mustReferHolderToInquiry (applies : Prop) (licenceHolder pendingChargeOrCourtOrder ministerFindsRelevant : Prop) : Prop :=
  applies ∧ (licenceHolder ∧ pendingChargeOrCourtOrder ∧ ministerFindsRelevant)

/-- Section 34.5. Appointments of experts with protection-related knowledge, experience and interest. -/
def expertCommitteeMemberEligible (applies : Prop) (appointedByMinister relevantExpertise experience markedInterest : Prop) : Prop :=
  applies ∧ (appointedByMinister ∧ relevantExpertise ∧ experience ∧ markedInterest)

/-- Section 34.6. Ordinary and condition-breach notice periods and narrow urgency bypass. -/
def priorObservationPeriodMeetsMinimum (applies : Prop) (writtenNoticeCompliant revocationForConditionBreach : Prop) (clearDays ordinaryDays : Nat) : Prop :=
  applies ∧ (writtenNoticeCompliant ∧ ((revocationForConditionBreach ∧ 30 ≤ ordinaryDays) ∨ (¬ revocationForConditionBreach ∧ 10 ≤ clearDays)))

/-- Section 34.6. Ordinary and condition-breach notice periods and narrow urgency bypass. -/
def priorProcessMayBeBypassed (applies : Prop) (suspensionOrRevocation urgentAction preventIrreparableHarm : Prop) : Prop :=
  applies ∧ (suspensionOrRevocation ∧ (urgentAction ∨ preventIrreparableHarm))

/-- Section 34.7. Sixty days to contest covered decision at Administrative Tribunal of Québec. -/
def administrativeTribunalContestationTimely (applies : Prop) (coveredDecision : Prop) (daysAfterNotification : Nat) : Prop :=
  applies ∧ (coveredDecision ∧ daysAfterNotification ≤ 60)

/-- Section 34.8. Written reasons to relevant employer and complainant. -/
def decisionNoticeToApplicableParties (applies : Prop) (writtenReasonedNotice coveredEmployerAndComplainantAsApplicable : Prop) : Prop :=
  applies ∧ (writtenReasonedNotice ∧ coveredEmployerAndComplainantAsApplicable)

/-- Section 35. Suspension, revocation or conditions on authorization. -/
def section25AuthorizationMeasureAvailable (applies : Prop) (section25Authorization serviceCentreNoncompliance admittedOrCommitteeFoundSeriousFaultOrDerogatoryAct : Prop) : Prop :=
  applies ∧ (section25Authorization ∧ (serviceCentreNoncompliance ∨ admittedOrCommitteeFoundSeriousFaultOrDerogatoryAct))

/-- Section 36. Educational, community and project framework. -/
def schoolMissionFrameworkMet (applies : Prop) (educationalServices toEntitledPersons communityDevelopment educationalProjectFramework : Prop) : Prop :=
  applies ∧ (educationalServices ∧ toEntitledPersons ∧ communityDevelopment ∧ educationalProjectFramework)

/-- Section 37. Five content items. -/
def educationalProjectRequiredContents (applies : Prop) (contextAndChallenges objectivesAndPolicies targets indicators evaluationIntervalsSetWithCentre : Prop) : Prop :=
  applies ∧ (contextAndChallenges ∧ objectivesAndPolicies ∧ targets ∧ indicators ∧ evaluationIntervalsSetWithCentre)

/-- Section 37.1. Harmonized period subject to section 459.3 terms. -/
def educationalProjectPeriodHarmonized (applies : Prop) (alignedWithCommitmentPlan statutoryTermsMet : Prop) : Prop :=
  applies ∧ (alignedWithCommitmentPlan ∧ statutoryTermsMet)

/-- Section 37.2. Preschool services after centre request and board consultation. -/
def preschoolServicesRequired (applies : Prop) (centreRequested governingBoardConsulted enrolledUnder2241 : Prop) : Prop :=
  applies ∧ (centreRequested ∧ governingBoardConsulted ∧ enrolledUnder2241)

/-- Section 38. Duty to provide general education to qualifying vocational students on request. -/
def generalEducationProgramRequired (applies : Prop) (centreRequested enrolledInQualifyingVocationalTraining : Prop) : Prop :=
  applies ∧ (centreRequested ∧ enrolledInQualifyingVocationalTraining)

/-- Section 39. School deed minimum contents. -/
def schoolDeedContentsCompliant (applies : Prop) (nameAndAddress premisesOrImmovables educationLevel : Prop) : Prop :=
  applies ∧ (nameAndAddress ∧ premisesOrImmovables ∧ educationLevel)

/-- Section 39.1. Prohibition based on authorized premises within statutory neighbourhood. -/
def schoolEstablishmentBarred (applies : Prop) (authorizedPremises underNeighbourhoodDefinition : Prop) : Prop :=
  applies ∧ (authorizedPremises ∧ underNeighbourhoodDefinition)

/-- Section 40. Amendment or revocation after consultation or request and plan consistency. -/
def schoolDeedChangePermitted (applies : Prop) (schoolServiceCentre consultedBoard boardRequested alignsWithThreeYearImmovablesPlan : Prop) : Prop :=
  applies ∧ (schoolServiceCentre ∧ (consultedBoard ∨ boardRequested) ∧ alignsWithThreeYearImmovablesPlan)

/-- Section 40.1. Premises use prohibition. -/
def schoolPremisesReligiousUseProhibited (applies : Prop) (premisesAtSchoolsDisposal prohibitedReligiousUseUnderFactAndAppearanceStandard : Prop) : Prop :=
  applies ∧ (premisesAtSchoolsDisposal ∧ prohibitedReligiousUseUnderFactAndAppearanceStandard)

/-- Section 41. Appointment with multiple immovables and consultation. -/
def immovableManagerAppointmentPermitted (applies : Prop) (multipleImmovables underDeed consultedPrincipal : Prop) : Prop :=
  applies ∧ (multipleImmovables ∧ underDeed ∧ consultedPrincipal)

/-- Section 42. Selected ordinary composition counts. -/
def ordinaryBoardCountsCompliant (applies : Prop) (providesSecondCycleSecondary offersSpecifiedChildcare : Prop) (totalMembers parents staff teachers students childcare community : Nat) : Prop :=
  applies ∧ (totalMembers ≤ 20 ∧ 4 ≤ parents ∧ 4 ≤ staff ∧ 2 ≤ teachers ∧ (providesSecondCycleSecondary → students = 2) ∧ (offersSpecifiedChildcare → childcare = 1) ∧ community = 2)

/-- Section 43. Consultation and equality of staff and parent seats. -/
def ordinarySeatAllocationCompliant (applies : Prop) (groupsConsulted : Prop) (staffSeats parentSeats : Nat) : Prop :=
  applies ∧ (groupsConsulted ∧ staffSeats = parentSeats)

/-- Section 44. Variation for schools below 60 students with consultation and equal seats. -/
def smallSchoolCompositionVariationPermitted (applies : Prop) (parentsAndStaffConsulted : Prop) (enrolled staffSeats parentSeats : Nat) : Prop :=
  applies ∧ (enrolled < 60 ∧ parentsAndStaffConsulted ∧ staffSeats = parentSeats)

/-- Section 46. Principal takes part without voting. -/
def principalParticipatesWithoutVoting (applies : Prop) (principal presentAtGoverningBoardMeeting : Prop) : Prop :=
  applies ∧ (principal ∧ presentAtGoverningBoardMeeting)

/-- Section 47. Written notice and parent substitute counts. -/
def parentMeetingNoticeCompliant (applies : Prop) (inAnnualWindow competentChairOrPrincipal writtenNotice : Prop) (daysBeforeMeeting : Nat) : Prop :=
  applies ∧ (inAnnualWindow ∧ competentChairOrPrincipal ∧ writtenNotice ∧ 4 ≤ daysBeforeMeeting)

/-- Section 47. Written notice and parent substitute counts. -/
def parentSubstituteCountCompliant (applies : Prop) (substitutes parents : Nat) : Prop :=
  applies ∧ (2 ≤ substitutes ∧ substitutes ≤ parents)

/-- Section 48. September election under collective procedure or consulted fallback. -/
def teacherElectionCompliant (applies : Prop) (september collectiveProcedureExists usedCollectiveProcedure consultedTeachersAndUsedPrincipalProcedure : Prop) : Prop :=
  applies ∧ (september ∧ ((collectiveProcedureExists ∧ usedCollectiveProcedure) ∨ (¬ collectiveProcedureExists ∧ consultedTeachersAndUsedPrincipalProcedure)))

/-- Section 49. Professional staff meeting and statutory procedure. -/
def professionalStaffElectionCompliant (applies : Prop) (september schoolServingProfessionals correctCollectiveOrConsultedProcedure : Prop) : Prop :=
  applies ∧ (september ∧ schoolServingProfessionals ∧ correctCollectiveOrConsultedProcedure)

/-- Section 50. September support and childcare staff election procedures. -/
def supportOrChildcareElectionCompliant (applies : Prop) (september eligibleSchoolSupportOrChildcareStaff correctCollectiveOrConsultedProcedure : Prop) : Prop :=
  applies ∧ (september ∧ eligibleSchoolSupportOrChildcareStaff ∧ correctCollectiveOrConsultedProcedure)

/-- Section 51. September student appointment or election fallback. -/
def studentRepresentationProcedureMet (applies : Prop) (september representativeGroupExists appointedByGroup principalPresidesOverConsultedElection : Prop) : Prop :=
  applies ∧ (september ∧ ((representativeGroupExists ∧ appointedByGroup) ∨ (¬ representativeGroupExists ∧ principalPresidesOverConsultedElection)))

/-- Section 51.1. Substitute limit for specified proceedings. -/
def substituteMembersPermitted (applies : Prop) (coveredElectionOrAppointment : Prop) (substitutes boardMembers : Nat) : Prop :=
  applies ∧ (coveredElectionOrAppointment ∧ substitutes ≤ boardMembers)

/-- Section 52. Fewer than four elected parents triggers principal's replacement power. -/
def principalExercisesBoardPowers (applies : Prop) (fromSection47Election : Prop) (electedParents : Nat) : Prop :=
  applies ∧ (fromSection47Election ∧ electedParents < 4)

/-- Section 53. Earlier of completed elections and September 30. -/
def boardTakesOfficeDate (allRequiredElectedDate september30Date : Nat) : Nat :=
  min allRequiredElectedDate september30Date

/-- Section 54. Ordinary one- and two-year terms. -/
def ordinaryRepresentativeTermYears (parentRepresentative : Bool) : Nat :=
  if parentRepresentative then 2 else 1

/-- Section 54.1. Term ends after next meeting unless member attends. -/
def termEndsForConsecutiveAbsence (applies : Prop) (threeConsecutiveAbsencesWithoutValidReason absentAtNextMeeting nextMeetingClosed : Prop) : Prop :=
  applies ∧ (threeConsecutiveAbsencesWithoutValidReason ∧ absentAtNextMeeting ∧ nextMeetingClosed)

/-- Section 55. Parent replacement for unexpired term. -/
def parentVacancyFilled (applies : Prop) (qualifyingParentVacancy designatedByOtherParentRepresentatives forUnexpiredTerm : Prop) : Prop :=
  applies ∧ (qualifyingParentVacancy ∧ designatedByOtherParentRepresentatives ∧ forUnexpiredTerm)

/-- Section 56. Eligible parent representatives exclude centre personnel. -/
def eligibleBoardChairOrViceChair (applies : Prop) (parentRepresentative schoolServiceCentrePersonnel : Prop) : Prop :=
  applies ∧ (parentRepresentative ∧ ¬ schoolServiceCentrePersonnel)

/-- Section 57. Principal presides until chair elected. -/
def principalPresidesPendingElection (applies : Prop) (chairElected : Prop) : Prop :=
  applies ∧ (¬ chairElected)

/-- Section 58. Both terms one year. -/
def chairAndViceChairTermYears : Nat :=
  1

/-- Section 59. Operational, presiding and communications duties. -/
def chairGovernanceDutiesMet (applies : Prop) (overseesOperation presides preparesWithPrincipal informsParents : Prop) : Prop :=
  applies ∧ (overseesOperation ∧ presides ∧ preparesWithPrincipal ∧ informsParents)

/-- Section 60. Vice-chair replacement and board designation fallback. -/
def chairReplacementRouteCompliant (applies : Prop) (chairUnavailable viceChairUnavailable viceChairReplaces boardDesignatesEligibleMember : Prop) : Prop :=
  applies ∧ (chairUnavailable ∧ ((¬ viceChairUnavailable ∧ viceChairReplaces) ∨ (viceChairUnavailable ∧ boardDesignatesEligibleMember)))

/-- Section 61. Majority of those in office and at least half of parent representatives. -/
def governingBoardQuorum (applies : Prop) (present inOffice parentsPresent parentRepresentatives : Nat) : Prop :=
  applies ∧ (inOffice < 2 * present ∧ parentRepresentatives ≤ 2 * parentsPresent)

/-- Section 62. Quorum failure after three notices at seven-day minimum intervals. -/
def centreMaySuspendBoardPowers (applies : Prop) (unableToMeetWithoutQuorum threeConsecutiveNotices : Prop) (shortestNoticeIntervalDays : Nat) : Prop :=
  applies ∧ (unableToMeetWithoutQuorum ∧ threeConsecutiveNotices ∧ 7 ≤ shortestNoticeIntervalDays)

/-- Section 63. Ordinary majority of those present and entitled to vote and separate casting vote. -/
def ordinaryBoardMajority (applies : Prop) (votesInFavour presentEntitledToVote : Nat) : Prop :=
  applies ∧ (presentEntitledToVote < 2 * votesInFavour)

/-- Section 63. Ordinary majority of those present and entitled to vote and separate casting vote. -/
def chairHasCastingVote (applies : Prop) (votesEquallyDivided : Prop) : Prop :=
  applies ∧ (votesEquallyDivided)

/-- Section 64. Student best interests for every board decision. -/
def governingBoardDecisionMeetsInterestRule (applies : Prop) (bestInterestsOfStudents : Prop) : Prop :=
  applies ∧ (bestInterestsOfStudents)

/-- Section 65. Free administrative support and facilities subject to principal's terms. -/
def boardMayUseSchoolResourcesFree (applies : Prop) (principalConditionsMet : Prop) : Prop :=
  applies ∧ (principalConditionsMet)

end QuebecLaw.PublicEducation.Provisions051To100
