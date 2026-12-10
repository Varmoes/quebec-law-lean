/-! Partial models for I-14 archive positions 51–100. -/

namespace QuebecLaw.CreeInuitNaskapiEducation.Provisions051To100

/-- Section 44. Assets and liabilities move to annexing or new board at statutory or government-fixed date. -/
def assetsAndLiabilitiesTransfer (applies : Prop) (annexationOrUnion boardCeased qualifiedSuccessor transferDateReached : Prop) : Prop :=
  applies ∧ (annexationOrUnion ∧ boardCeased ∧ qualifiedSuccessor ∧ transferDateReached)

/-- Section 45. Territorial additional tax to service allocated liabilities on ministerial requirement. -/
def additionalSpecialTaxRequired (applies : Prop) (qualifyingAnnexationOrUnion ministerRequires affectedTerritory approvedConditions : Prop) : Prop :=
  applies ∧ (qualifyingAnnexationOrUnion ∧ ministerRequires ∧ affectedTerritory ∧ approvedConditions)

/-- Section 46. Commissioners transfer to new council until next election. -/
def commissionerTransfersOnFullUnion (applies : Prop) (totalAmalgamationOrAnnexation priorCommissioner nextElectionNotYetHeld : Prop) : Prop :=
  applies ∧ (totalAmalgamationOrAnnexation ∧ priorCommissioner ∧ nextElectionNotYetHeld)

/-- Section 47. Commissioner transfers when annexed territory constitutes a ward. -/
def wardCommissionerTransfersOnAnnexation (applies : Prop) (partialAnnexationCoversWard representedWard nextElectionNotYetHeld : Prop) : Prop :=
  applies ∧ (partialAnnexationCoversWard ∧ representedWard ∧ nextElectionNotYetHeld)

/-- Section 47.1. Split-ward commissioner follows greater elector count. -/
def splitWardCommissionerAssigned (applies : Prop) (partialAnnexationSplitsWard domiciledInAnnexedPart largerElectorCountInTarget : Prop) : Prop :=
  applies ∧ (partialAnnexationSplitsWard ∧ domiciledInAnnexedPart ∧ largerElectorCountInTarget)

/-- Section 47.2. Commissioner joins council receiving ward until next election. -/
def commissionerTransfersOnDivision (applies : Prop) (wholeMunicipalityDivided commissionerWardIntegratedInTarget nextElectionNotYetHeld : Prop) : Prop :=
  applies ∧ (wholeMunicipalityDivided ∧ commissionerWardIntegratedInTarget ∧ nextElectionNotYetHeld)

/-- Section 47.3. Leadership elections in 30 days before change. -/
def transitionLeadershipElectionTimely (applies : Prop) (coveredChange commissionersElectRequiredRoles : Prop) (daysBeforeEffect : Nat) : Prop :=
  applies ∧ (coveredChange ∧ commissionersElectRequiredRoles ∧ 0 < daysBeforeEffect ∧ daysBeforeEffect ≤ 30)

/-- Section 47.4. Thirty-day deadline for parents' committee leadership election on covered transition. -/
def transitionParentsCommitteeElectionTimely (applies : Prop) (coveredAmalgamationAnnexationOrDivision competentSecretariesAct requiredRolesElected : Prop) (daysAfterEffect : Nat) : Prop :=
  applies ∧ (coveredAmalgamationAnnexationOrDivision ∧ competentSecretariesAct ∧ requiredRolesElected ∧ daysAfterEffect ≤ 30)

/-- Section 47.5. Electoral divisions under E-2.3 sections 5–11 after covered changes. -/
def transitionElectoralDivisionDuty (applies : Prop) (coveredTerritorialChange nextSchoolElection : Prop) : Prop :=
  applies ∧ (coveredTerritorialChange ∧ nextSchoolElection)

/-- Section 50. Annual parent assembly before May 20. -/
def parentMeetingCalledTimely (applies : Prop) (competentSchoolLeader parentsOfNextYearRegisteredChildren beforeMay20 : Prop) : Prop :=
  applies ∧ (competentSchoolLeader ∧ parentsOfNextYearRegisteredChildren ∧ beforeMay20)

/-- Section 50.1. October 1–15 parent meeting and at least two additional members. -/
def octoberParentMeetingRequirements (applies : Prop) (committeeChair parentsOfCurrentStudents : Prop) (octoberDay membersElected : Nat) : Prop :=
  applies ∧ (committeeChair ∧ parentsOfCurrentStudents ∧ 1 ≤ octoberDay ∧ octoberDay ≤ 15 ∧ 2 ≤ membersElected)

/-- Section 51. Opinion when requested on covered subject. -/
def schoolCommitteeConsultedSubjectDuty (applies : Prop) (coveredConsultation opinionRequested : Prop) : Prop :=
  applies ∧ (coveredConsultation ∧ opinionRequested)

/-- Section 51.1. Mandatory closure consultation. -/
def permanentClosureConsultationRequired (applies : Prop) (schoolPermanentlyClosing : Prop) : Prop :=
  applies ∧ (schoolPermanentlyClosing)

/-- Section 51.2. Parent meeting may set operational terms outside those fixed by regulation. -/
def parentsMaySetOperationTerms (applies : Prop) (generalMeetingUnder50 outsideExistingRegulatoryTerms : Prop) : Prop :=
  applies ∧ (generalMeetingUnder50 ∧ outsideExistingRegulatoryTerms)

/-- Section 52. Parents' committee composed of school committee delegates. -/
def parentsCommitteeDelegateEligible (applies : Prop) (delegateFromSchoolCommittee withinBoard : Prop) : Prop :=
  applies ∧ (delegateFromSchoolCommittee ∧ withinBoard)

/-- Section 52.1. Delegate status and six months of domicile. -/
def parentsRepresentativeEligibility (applies : Prop) (schoolCommitteeDelegate : Prop) (domiciledMonths : Nat) : Prop :=
  applies ∧ (schoolCommitteeDelegate ∧ 6 ≤ domiciledMonths)

/-- Section 52.2. Election within 30 days of statutory vacancy. -/
def parentsRepresentativeReplacementTimely (applies : Prop) (vacancyUnderE23Section191 replacementElected : Prop) (daysAfterVacancy : Nat) : Prop :=
  applies ∧ (vacancyUnderE23Section191 ∧ replacementElected ∧ daysAfterVacancy ≤ 30)

/-- Section 52.3. Annual consultation subject selection before school year. -/
def parentsCommitteeSelectsConsultationSubjectsTimely (applies : Prop) (choseListedSubjects beforeSchoolYear : Prop) : Prop :=
  applies ∧ (choseListedSubjects ∧ beforeSchoolYear)

/-- Section 53. Regulation determines committee composition or operating conditions to stated extent. -/
def committeeGovernanceRegulationApplies (applies : Prop) (schoolCommitteeOrParentsCommittee matterAssignedToRegulation : Prop) : Prop :=
  applies ∧ (schoolCommitteeOrParentsCommittee ∧ matterAssignedToRegulation)

/-- Section 54. Father, mother or failing them guardian for §§50–54.10. -/
def parentDefinitionApplies (applies : Prop) (schoolAttendingChild fatherOrMother guardian fatherAndMotherUnavailable : Prop) : Prop :=
  applies ∧ (schoolAttendingChild ∧ (fatherOrMother ∨ (guardian ∧ fatherAndMotherUnavailable)))

/-- Section 54.1. Creation on joint request by three roles. -/
def orientationCommitteeCreationRequired (applies : Prop) (schoolCommitteeDesigneeRequested electedTeacherRequested principalOrSchoolLeaderRequested : Prop) : Prop :=
  applies ∧ (schoolCommitteeDesigneeRequested ∧ electedTeacherRequested ∧ principalOrSchoolLeaderRequested)

/-- Section 54.2. Statutory counts. -/
def orientationCommitteeMembershipCounts (applies : Prop) (principalPresent : Prop) (parents teachers otherStaff pupils commissionerOrParent : Nat) : Prop :=
  applies ∧ (principalPresent ∧ parents = 3 ∧ teachers = 2 ∧ otherStaff = 1 ∧ pupils = 2 ∧ commissionerOrParent = 1)

/-- Section 54.3. Different deadlines for pupil and other positions. -/
def orientationAppointmentTimely (applies : Prop) (pupilPosition beforeJuly1 pupilElectedSeptember15To30 : Prop) : Prop :=
  applies ∧ ((pupilPosition ∧ pupilElectedSeptember15To30) ∨ (¬ pupilPosition ∧ beforeJuly1))

/-- Section 54.4. Membership ends when qualification lost. -/
def orientationMembershipCeases (applies : Prop) (requiredQualificationsLost : Prop) : Prop :=
  applies ∧ (requiredQualificationsLost)

/-- Section 54.5. Educational project participation, follow-up, evaluation and report. -/
def orientationProjectDutiesMet (applies : Prop) (consistentWithBoardPolicies preparedWithParticipation followedImplementation evaluated reported : Prop) : Prop :=
  applies ∧ (consistentWithBoardPolicies ∧ preparedWithParticipation ∧ followedImplementation ∧ evaluated ∧ reported)

/-- Section 54.6. Commissioner approval brings specified by-laws into force. -/
def studentConductOrPremisesBylawInForce (applies : Prop) (coveredBylaw approvedByCommissioners : Prop) : Prop :=
  applies ∧ (coveredBylaw ∧ approvedByCommissioners)

/-- Section 54.7. At least two annual meetings. -/
def orientationMeetingMinimumMet (applies : Prop) (meetingsInYear : Nat) : Prop :=
  applies ∧ (2 ≤ meetingsInYear)

/-- Section 54.8. Annual budget and accounting duties. -/
def orientationBudgetDutiesMet (applies : Prop) (annualBudgetPrepared submittedForBoardApproval administered yearEndAccounting : Prop) : Prop :=
  applies ∧ (annualBudgetPrepared ∧ submittedForBoardApproval ∧ administered ∧ yearEndAccounting)

/-- Section 54.9. Financing comes under annual budgetary rules. -/
def orientationFinancingRulesApply (applies : Prop) (section151AnnualBudgetaryRules : Prop) : Prop :=
  applies ∧ (section151AnnualBudgetaryRules)

/-- Section 54.10. Discretionary change to §54.6 functions on required request. -/
def boardMayChangeOrientationFunctions (applies : Prop) (section541PersonsRequest concernsFunctionsIn546 : Prop) : Prop :=
  applies ∧ (section541PersonsRequest ∧ concernsFunctionsIn546)

/-- Section 55. Historical notice route for eligible minority ratepayers, tenants or owners. -/
def historicalDissentNoticeEligible (applies : Prop) (eligibleMunicipalResidentStatus verifiedDifferentReligiousBelief writtenNoticeToChairOrSecretary : Prop) : Prop :=
  applies ∧ (eligibleMunicipalResidentStatus ∧ verifiedDifferentReligiousBelief ∧ writtenNoticeToChairOrSecretary)

/-- Section 55.1. Request recognition before notice. -/
def priorRecognitionRequestRequired (applies : Prop) (personsIntendHistoricalDissentNotice : Prop) : Prop :=
  applies ∧ (personsIntendHistoricalDissentNotice)

/-- Section 55.2. Commissioners must enumerate following refusal. -/
def enumerationDutyTriggered (applies : Prop) (commissionersDoNotRecognizeDifferentBelief : Prop) : Prop :=
  applies ∧ (commissionersDoNotRecognizeDifferentBelief)

/-- Section 55.3. Recognition or qualifying census result permits notice. -/
def historicalDissentNoticePermitted (applies : Prop) (commissionersRecognized censusSupportsDifference : Prop) : Prop :=
  applies ∧ (commissionersRecognized ∨ censusSupportsDifference)

/-- Section 56. Triplicate notice, signatures and both recipients before May 1. -/
def historicDissentNoticeMeetsRequirements (applies : Prop) (triplicate beforeMay1 notifiedChairOrSecretary andMinister allWishingRatepayersSigned : Prop) : Prop :=
  applies ∧ (triplicate ∧ beforeMay1 ∧ notifiedChairOrSecretary ∧ andMinister ∧ allWishingRatepayersSigned)

/-- Section 57. Dates differ by purpose, except §63. -/
def ordinaryDissentEffectiveDateReached (applies : Prop) (section63Exception electionPurpose electionLeadDateReached nextJuly1Reached : Prop) : Prop :=
  applies ∧ (¬ section63Exception ∧ ((electionPurpose ∧ electionLeadDateReached) ∨ (¬ electionPurpose ∧ nextJuly1Reached)))

/-- Section 58. First election on third Sunday of November. -/
def ordinaryDissentElectionHeldOnRequiredDay (applies : Prop) (noticeUnder56 electionOnThirdSundayOfNovember : Prop) : Prop :=
  applies ∧ (noticeUnder56 ∧ electionOnThirdSundayOfNovember)

/-- Section 59. Notification route and two-thirds threshold for specified unsigned persons. -/
def dissentStatusByNotice (applies : Prop) (commissionersElected denominationMatches gaveQualifyingNotice : Prop) : Prop :=
  applies ∧ (commissionersElected ∧ denominationMatches ∧ gaveQualifyingNotice)

/-- Section 59. Notification route and two-thirds threshold for specified unsigned persons. -/
def dissentStatusByThreshold (applies : Prop) (qualifyingDenomination unsigned notSendingChildrenToOtherSchools : Prop) (notifying minorityRatepayers : Nat) : Prop :=
  applies ∧ (qualifyingDenomination ∧ unsigned ∧ notSendingChildrenToOtherSchools ∧ 0 < minorityRatepayers ∧ notifying ≤ minorityRatepayers ∧ 2 * minorityRatepayers ≤ 3 * notifying)

/-- Section 60. Majority transformation and May 1 notice. -/
def dissentientsMayOrganizeAsSchoolBoard (applies : Prop) (becameMajority noticeInTriplicate notifiedBothRequiredRecipients onOrBeforeMay1 : Prop) : Prop :=
  applies ∧ (becameMajority ∧ noticeInTriplicate ∧ notifiedBothRequiredRecipients ∧ onOrBeforeMay1)

/-- Section 61. Same-year notice by May 15. -/
def formerMajorityDissentEffectiveSameYear (applies : Prop) (priorSection60Declaration formerMajorityNowMinority notifiedMinisterAndDissentientChairOrSecretary byMay15 : Prop) : Prop :=
  applies ∧ (priorSection60Declaration ∧ formerMajorityNowMinority ∧ notifiedMinisterAndDissentientChairOrSecretary ∧ byMay15)

/-- Section 62. Exceptions for current-year assessment or previous debts imposed within six months. -/
def exceptionalDissentientTaxLiability (applies : Prop) (currentYearAssessment paymentOfPreviouslyIncurredDebt : Prop) (monthsAfterReceipt : Nat) : Prop :=
  applies ∧ ((currentYearAssessment ∨ paymentOfPreviouslyIncurredDebt) ∧ monthsAfterReceipt ≤ 6)

/-- Section 63. Thirty-day notification for tax exemption and thirty-day election period. -/
def newMunicipalityDissentTaxExemption (applies : Prop) (newlyOrganizedMunicipality prescribedNotice : Prop) (daysAfterOrganization : Nat) : Prop :=
  applies ∧ (newlyOrganizedMunicipality ∧ prescribedNotice ∧ daysAfterOrganization ≤ 30)

/-- Section 63. Thirty-day notification for tax exemption and thirty-day election period. -/
def newMunicipalityDissentElectionTimely (applies : Prop) (electionCompliant : Prop) (daysAfterNotice : Nat) : Prop :=
  applies ∧ (electionCompliant ∧ daysAfterNotice ≤ 30)

/-- Section 64. Complete or attendance-only union with approval and 60-day remittance for latter. -/
def neighbourSchoolUnionPermitted (applies : Prop) (dissentientBoard appliesToUnite neighbouringMunicipalitySameBelief ministerApproves : Prop) : Prop :=
  applies ∧ (dissentientBoard ∧ appliesToUnite ∧ neighbouringMunicipalitySameBelief ∧ ministerApproves)

/-- Section 64. Complete or attendance-only union with approval and 60-day remittance for latter. -/
def attendanceOnlyUnionRemittanceTimely (applies : Prop) (attendanceOnlyUnion : Prop) (daysAfterTaxDue : Nat) : Prop :=
  applies ∧ (attendanceOnlyUnion ∧ daysAfterTaxDue ≤ 60)

/-- Section 65. Thirty-day election after qualified notice. -/
def crossMunicipalityDissentElectionTimely (applies : Prop) (qualifyingTownshipOrParish statutoryWrittenNotice compliantElection : Prop) (daysAfterNotice : Nat) : Prop :=
  applies ∧ (qualifyingTownshipOrParish ∧ statutoryWrittenNotice ∧ compliantElection ∧ daysAfterNotice ≤ 30)

/-- Section 66. Abolition recommendation after three notices and three months, on listed grounds. -/
def ministerMayRecommendAbolition (applies : Prop) (yearWithoutSchool orNoStepsTaken consecutiveGazetteNotices : Prop) (monthsSinceFirstNotice : Nat) : Prop :=
  applies ∧ ((yearWithoutSchool ∨ orNoStepsTaken) ∧ consecutiveGazetteNotices ∧ 3 ≤ monthsSinceFirstNotice)

/-- Section 67. Current and historical tax consequences following publication. -/
def abolitionTaxConsequencesTriggered (applies : Prop) (abolitionGranted gazetteNoticePublished affectedRatepayer : Prop) : Prop :=
  applies ∧ (abolitionGranted ∧ gazetteNoticePublished ∧ affectedRatepayer)

/-- Section 68. Re-formation after one year under §§55 and following. -/
def dissentientBoardMayBeReformed (applies : Prop) (qualifyingMinorityApplicant dissolutionNoticePublished followsSection55Procedure : Prop) (yearsAfterNotice : Nat) : Prop :=
  applies ∧ (qualifyingMinorityApplicant ∧ dissolutionNoticePublished ∧ followsSection55Procedure ∧ 1 ≤ yearsAfterNotice)

/-- Section 69. Historical declaration to support neighbouring school when children attend. -/
def neighbouringSchoolSupportMayBeDeclared (applies : Prop) (noDissentientSchool qualifiedResidentWithSchoolAgeChildren childrenAttendNeighbouringSchool statutoryWrittenNotice : Prop) : Prop :=
  applies ∧ (noDissentientSchool ∧ qualifiedResidentWithSchoolAgeChildren ∧ childrenAttendNeighbouringSchool ∧ statutoryWrittenNotice)

end QuebecLaw.CreeInuitNaskapiEducation.Provisions051To100
