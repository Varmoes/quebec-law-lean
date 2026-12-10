namespace QuebecLaw.HydroQuebec.Provisions001To044

/-- Verify which provision version governs the issue independently of archive metadata. -/
def archivedEditionApplies (verifiedApplicableVersion : Prop) : Prop := verifiedApplicableVersion

/-- Section 1. Definition of officer includes president/CEO and directly reporting management personnel. -/
def officerDefinition (applicableEdition presidentAndChiefExecutive
    managementResponsibilityReportsDirectlyToChiefExecutive : Prop) : Prop :=
  applicableEdition ∧ (presidentAndChiefExecutive ∨
    managementResponsibilityReportsDirectlyToChiefExecutive)

/-- Section 2. Discretionary exercise in whole or part, from time to time. -/
def companyPowerMayBeExercised (applicableEdition conferredPower exerciseDeemedExpedient : Prop) :
    Prop :=
  applicableEdition ∧ (conferredPower ∧ exerciseDeemedExpedient)

/-- Section 3. Hydro-Québec is the exclusive name from October 1, 1978. -/
def hydroQuebecNameApplies (applicableEdition dateFromOctober1_1978 : Prop) : Prop :=
  applicableEdition ∧ (dateFromOctober1_1978)

/-- Section 3.1. Continuation as joint stock company from December 19, 1981. -/
def jointStockContinuationApplies (applicableEdition dateFromDecember19_1981 : Prop) : Prop :=
  applicableEdition ∧ (dateFromDecember19_1981)

/-- Section 3.1.1. State mandatary status back to April 14, 1944. -/
def stateMandataryStatusApplies (applicableEdition dateFromApril14_1944 : Prop) : Prop :=
  applicableEdition ∧ (dateFromApril14_1944)

/-- Section 3.1.2. Levy on property possessed by Company, with State property rule separately modeled. -/
def companyObligationMayBeLeviedOnProperty (applicableEdition companyObligation
    companyPossessesProperty : Prop) : Prop :=
  applicableEdition ∧ (companyObligation ∧ companyPossessesProperty)

/-- Section 3.1.3. Acts in own name bind Company alone. -/
def companyActBindsOnlyCompany (applicableEdition actsInOwnName : Prop) : Prop :=
  applicableEdition ∧ (actsInOwnName)

/-- Section 3.2. Authorized capital, count and par value; exact values modeled separately. -/
def capitalStructureComplies (applicableEdition authorizedCapitalAndSharesAtStatutoryValues : Prop)
    : Prop :=
  applicableEdition ∧ (authorizedCapitalAndSharesAtStatutoryValues)

/-- Section 3.3. State-domain shares allotted to Finance Minister. -/
def sharesInStateDomainAllottedToFinanceMinister (applicableEdition hydroQuebecShares : Prop) : Prop
    :=
  applicableEdition ∧ (hydroQuebecShares)

/-- Section 3.4. 1980 reserve allocation to pay specified shares in full. -/
def reserveAllocationApplies (applicableEdition specifiedDecember31_1980Reserves : Prop) : Prop :=
  applicableEdition ∧ (specifiedDecember31_1980Reserves)

/-- Section 3.5. Conditional additional share payments up to authorized capital. -/
def additionalSharePaymentAuthorized (applicableEdition governmentAuthorizationAndTerms
    ministerPaysFromConsolidatedRevenueFund withinAuthorizedCapital : Prop) : Prop :=
  applicableEdition ∧ (governmentAuthorizationAndTerms ∧ ministerPaysFromConsolidatedRevenueFund ∧
    withinAuthorizedCapital)

/-- Section 3.6. Compatible Companies Act Part II provisions, subject to named exceptions. -/
def companiesActPartIIProvisionApplies (applicableEdition inPartII consistentWithHydroQuebecAct
    expresslyExcludedBySection3_6 : Prop) : Prop :=
  applicableEdition ∧ (inPartII ∧ consistentWithHydroQuebecAct ∧ ¬ expresslyExcludedBySection3_6)

/-- Section 4. Board size and mandatory positions. -/
def boardCompositionComplies (applicableEdition betweenNineAndThirteen
    includesChairAndChiefExecutive includesExOfficioDeputyMinister : Prop) : Prop :=
  applicableEdition ∧ (betweenNineAndThirteen ∧ includesChairAndChiefExecutive ∧
    includesExOfficioDeputyMinister)

/-- Section 4.0.0.1. At least 40% of persons sitting on board, exact ratio modeled separately. -/
def womenRepresentationThresholdMet (applicableEdition atLeastFortyPercent : Prop) : Prop :=
  applicableEdition ∧ (atLeastFortyPercent)

/-- Section 4.0.0.2. At least one member aged 35 or under at appointment. -/
def youngerMemberRequirementMet (applicableEdition includesMemberAge35OrUnderAtAppointment : Prop) :
    Prop :=
  applicableEdition ∧ (includesMemberAge35OrUnderAtAppointment)

/-- Section 4.0.0.3. Government opinion regarding representative member. -/
def diversityRequirementMet (applicableEdition
    includesMemberGovernmentConsidersRepresentativeOfQuebecDiversity : Prop) : Prop :=
  applicableEdition ∧ (includesMemberGovernmentConsidersRepresentativeOfQuebecDiversity)

/-- Section 4.0.1. Appointment of covered directors using profiles and term/reappointment caps. -/
def ordinaryBoardAppointmentComplies (applicableEdition governmentAppointment
    profilesApprovedByBoard termAtMostFourYears noMoreThanTwoReappointments : Prop) : Prop :=
  applicableEdition ∧ (governmentAppointment ∧ profilesApprovedByBoard ∧ termAtMostFourYears ∧
    noMoreThanTwoReappointments)

/-- Section 4.0.2. Chair appointment limits separate from board-member terms. -/
def chairAppointmentComplies (applicableEdition appointedByGovernment termAtMostFiveYears
    noMoreThanTwoChairReappointments : Prop) : Prop :=
  applicableEdition ∧ (appointedByGovernment ∧ termAtMostFiveYears ∧
    noMoreThanTwoChairReappointments)

/-- Section 4.0.3. Chair and CEO roles cannot be held concurrently. -/
def concurrentChairChiefExecutiveProhibited (applicableEdition samePersonHoldsBothPositions : Prop)
    : Prop :=
  applicableEdition ∧ (samePersonHoldsBothPositions)

/-- Section 4.0.4. Casting vote on tie. -/
def chairHasCastingVote (applicableEdition tieVote : Prop) : Prop :=
  applicableEdition ∧ (tieVote)

/-- Section 4.0.5. Chair assessment under approved criteria. -/
def chairAssessmentComplies (applicableEdition assessesOtherBoardMembers usesBoardApprovedCriteria :
    Prop) : Prop :=
  applicableEdition ∧ (assessesOtherBoardMembers ∧ usesBoardApprovedCriteria)

/-- Section 4.0.6. Independence and three deemed ineligibility routes; board proportion separately modeled. -/
def directorQualifiesAsIndependent (applicableEdition governmentDeterminesIndependent
    interferingInterestOrRelationship recentCompanyOrWhollyOwnedSubsidiaryEmployment
    stateOrAgencyEmployment closeFamilySeniorOfficer : Prop) : Prop :=
  applicableEdition ∧ (governmentDeterminesIndependent ∧ ¬ interferingInterestOrRelationship ∧ ¬
    recentCompanyOrWhollyOwnedSubsidiaryEmployment ∧ ¬ stateOrAgencyEmployment ∧ ¬
    closeFamilySeniorOfficer)

/-- Section 4.0.7. Government policy authority over contextual independence and immediate family. -/
def governmentIndependencePolicyWithinScope (applicableEdition
    policyAddressesRelevantSituationsOrImmediateFamilyDefinition : Prop) : Prop :=
  applicableEdition ∧ (policyAddressesRelevantSituationsOrImmediateFamilyDefinition)

/-- Section 4.0.8. Preserved independence when limited specific conflict is the sole fact. -/
def limitedSpecificConflictAloneDoesNotDisqualify (applicableEdition independentDirector
    soleIssueLimitedAndSpecificConflict : Prop) : Prop :=
  applicableEdition ∧ (independentDirector ∧ soleIssueLimitedAndSpecificConflict)

/-- Section 4.0.9. Written disclosure to board and Minister. -/
def independenceDisclosureComplies (applicableEdition independenceLikelyAffected writtenToBoard
    writtenToMinister : Prop) : Prop :=
  applicableEdition ∧ (independenceLikelyAffected → writtenToBoard ∧ writtenToMinister)

/-- Section 4.0.10. No invalidity solely for specified composition defects. -/
def boardCompositionDefectAloneDoesNotInvalidate (applicableEdition
    coveredCompanyActDocumentOrBoardDecision onlySpecifiedIndependenceOrRepresentationDefect : Prop)
    : Prop :=
  applicableEdition ∧ (coveredCompanyActDocumentOrBoardDecision ∧
    onlySpecifiedIndependenceOrRepresentationDefect)

/-- Section 4.1. Holdover pending replacement or reappointment. -/
def directorContinuesAfterTerm (applicableEdition termExpired replaced reappointed : Prop) : Prop :=
  applicableEdition ∧ (termExpired ∧ ¬ replaced ∧ ¬ reappointed)

/-- Section 4.2. Vacancy filled for remaining term under normal appointment rules. -/
def vacancyFillingComplies (applicableEdition boardVacancy appointmentRulesFollowed
    fillsRemainderOfTerm : Prop) : Prop :=
  applicableEdition ∧ (boardVacancy ∧ appointmentRulesFollowed ∧ fillsRemainderOfTerm)

/-- Section 5. Board-designated committee chair temporarily exercises same powers. -/
def temporaryChairAuthorityApplies (applicableEdition chairAbsentOrUnable
    boardDesignatedChairOfSection7_6Committee : Prop) : Prop :=
  applicableEdition ∧ (chairAbsentOrUnable ∧ boardDesignatedChairOfSection7_6Committee)

/-- Section 7. Majority quorum, exact calculation modeled separately. -/
def boardQuorumRequirementMet (applicableEdition majorityOfBoardMembersPresent : Prop) : Prop :=
  applicableEdition ∧ (majorityOfBoardMembersPresent)

/-- Section 7.1. Strategic oversight and two accountability channels. -/
def strategicGovernanceComplies (applicableEdition boardDeterminesAndOverseesStrategicDirections
    boardAccountableToGovernment chairAnswerableToMinister : Prop) : Prop :=
  applicableEdition ∧ (boardDeterminesAndOverseesStrategicDirections ∧ boardAccountableToGovernment
    ∧ chairAnswerableToMinister)

/-- Section 7.2. Selected board duties relating to strategy, financial plans and governance; three-year assessment separately modeled. -/
def selectedBoardPlanningDutiesComply (applicableEdition adoptedStrategicPlan
    approvedEnumeratedPlansReportsAndBudget approvedGovernanceRules : Prop) : Prop :=
  applicableEdition ∧ (adoptedStrategicPlan ∧ approvedEnumeratedPlansReportsAndBudget ∧
    approvedGovernanceRules)

/-- Section 7.3. Government approval for covered variable pay policies. -/
def variablePayPolicyNeedsGovernmentApproval (applicableEdition policyUnderSection7_2Paragraph11Or14
    : Prop) : Prop :=
  applicableEdition ∧ (policyUnderSection7_2Paragraph11Or14)

/-- Section 7.4. Internal control integrity review and disclosure policy approval. -/
def internalControlReviewComplies (applicableEdition
    reviewedIntegrityOfControlsAndInformationSystems approvedFinancialDisclosurePolicy : Prop) :
    Prop :=
  applicableEdition ∧ (reviewedIntegrityOfControlsAndInformationSystems ∧
    approvedFinancialDisclosurePolicy)

/-- Section 7.5. Board initiation and ongoing training programs. -/
def boardTrainingDutyComplies (applicableEdition initiationAndOngoingProgramsImplemented : Prop) :
    Prop :=
  applicableEdition ∧ (initiationAndOngoingProgramsImplemented)

/-- Section 7.6. Three mandatory committees composed only of independent directors. -/
def mandatoryCommitteesComply (applicableEdition governanceEthics audit humanResources
    membershipSolelyIndependentBoardMembers : Prop) : Prop :=
  applicableEdition ∧ (governanceEthics ∧ audit ∧ humanResources ∧
    membershipSolelyIndependentBoardMembers)

/-- Section 7.7. Additional committee authority. -/
def otherCommitteeMayBeFormed (applicableEdition examinesSpecificIssuesOrFacilitatesCompanyOperation
    : Prop) : Prop :=
  applicableEdition ∧ (examinesSpecificIssuesOrFacilitatesCompanyOperation)

/-- Section 7.8. Chair may participate in board committee meetings. -/
def boardChairMayParticipate (applicableEdition boardCommitteeMeeting : Prop) : Prop :=
  applicableEdition ∧ (boardCommitteeMeeting)

/-- Section 7.9. Governance committee assessment using board-approved criteria. -/
def governanceCommitteeAssessmentComplies (applicableEdition committeePerformsBoardAssessment
    criteriaApprovedByBoard : Prop) : Prop :=
  applicableEdition ∧ (committeePerformsBoardAssessment ∧ criteriaApprovedByBoard)

/-- Section 7.10. Expertise and at least one accounting-order member. -/
def auditCommitteeExpertiseComplies (applicableEdition accountingOrFinancialExpertise
    representedProfessionalAccountingOrder : Prop) : Prop :=
  applicableEdition ∧ (accountingOrFinancialExpertise ∧ representedProfessionalAccountingOrder)

/-- Section 7.11. Selected audit, control and financial reporting duties. -/
def selectedAuditCommitteeDutiesComply (applicableEdition approvedAnnualInternalAuditPlan
    controlsAppropriateAndEffective riskManagementProcessInPlace reviewedStatementsWithBothAuditors
    : Prop) : Prop :=
  applicableEdition ∧ (approvedAnnualInternalAuditPlan ∧ controlsAppropriateAndEffective ∧
    riskManagementProcessInPlace ∧ reviewedStatementsWithBothAuditors)

/-- Section 7.12. Written notice to board after discovery concerning covered entity, including 90% threshold. -/
def auditCommitteeWrittenNoticeRequired (applicableEdition discoveredUnsoundOrNoncompliantPractices
    coveredCompanyOrLegalPerson : Prop) : Prop :=
  applicableEdition ∧ (discoveredUnsoundOrNoncompliantPractices ∧ coveredCompanyOrLegalPerson)

/-- Section 7.13. Committee authority over audits and CEO administrative authority over the responsible person. -/
def internalAuditGovernanceComplies (applicableEdition activitiesUnderAuditCommitteeAuthority
    auditorAdministrativelyUnderChiefExecutive : Prop) : Prop :=
  applicableEdition ∧ (activitiesUnderAuditCommitteeAuthority ∧
    auditorAdministrativelyUnderChiefExecutive)


/-- Section 3.1.2. The archived clause attributes State ownership from April 15, 1944. -/
def companyPossessedPropertyIsStateProperty (applicableEdition possessedByCompany : Prop)
    (dateYYYYMMDD : Nat) : Prop :=
  applicableEdition ∧ possessedByCompany ∧ 19440415 ≤ dateYYYYMMDD

/-- Section 3.2. Authorized capital in dollars, number of shares and dollar par value. -/
def authorizedCapitalDollars : Nat := 5000000000

def authorizedShares : Nat := 50000000

def shareParValueDollars : Nat := 100

/-- Section 3.4. Allocation of the December 31, 1980 reserve amount. -/
def allocatedReserveDollars : Nat := 4374109000

def fullyPaidSharesFromReserve : Nat := 43741090

/-- Section 3.6. Enumerated exceptions to application of compatible Part II provisions. -/
def companiesActProvisionExcluded (sectionNumber : Nat) : Prop :=
  sectionNumber = 142 ∨ (159 ≤ sectionNumber ∧ sectionNumber ≤ 162) ∨ sectionNumber = 184 ∨
    sectionNumber = 188 ∨ (190 ≤ sectionNumber ∧ sectionNumber ≤ 196)

/-- Sections 4 and 4.0.0.1. Membership bound and exact representation ratio. -/
def statutoryBoardSizeComplies (members : Nat) : Prop := 9 ≤ members ∧ members ≤ 13

def womenRepresentationComplies (women sittingMembers : Nat) : Prop :=
  women ≤ sittingMembers ∧ 2 * sittingMembers ≤ 5 * women

/-- Section 4.0.6. The chair must be independent as well as the required board proportion. -/
def boardIndependenceRatioComplies (chairIndependent : Prop) (independent boardMembers : Nat) :
    Prop :=
  chairIndependent ∧ independent ≤ boardMembers ∧ 2 * boardMembers ≤ 3 * independent

/-- Section 7. Strict majority. -/
def boardQuorum (presentMembers totalMembers : Nat) : Prop :=
  presentMembers ≤ totalMembers ∧ totalMembers < 2 * presentMembers

/-- Section 7.2(15). Independent assessment cycle. -/
def assessmentCycleComplies (independentFirm : Prop) (yearsBetweenAssessments : Nat) : Prop :=
  independentFirm ∧ yearsBetweenAssessments = 3

/-- Sections 7.2, 7.9 and 7.12. Voting share threshold includes indirect holdings. -/
def coveredLegalPersonVotingShareThreshold (heldVotingShares totalVotingShares : Nat) : Prop :=
  0 < totalVotingShares ∧ heldVotingShares ≤ totalVotingShares ∧
    9 * totalVotingShares ≤ 10 * heldVotingShares

end QuebecLaw.HydroQuebec.Provisions001To044
