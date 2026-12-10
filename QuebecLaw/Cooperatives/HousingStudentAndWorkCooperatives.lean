namespace QuebecLaw.Cooperatives.HousingStudentAndWorkCooperatives

/-- C-67.2, s. 221.2.2. Additional annual report field for owned dwelling units. -/
def housingReportDwellingCountComplies (statesNumberOfOwnedDwellingUnits : Prop) : Prop :=
  statesNumberOfOwnedDwellingUnits

/-- C-67.2, s. 221.2.3. Five duties concerning reserves, auditor, inspection, budgeting and reporting for covered assisted property. -/
def assistedPropertyDutiesComply (reserveSufficient auditorAppointed expertInspectionWithinFiveYears reportSubmittedNextMeeting fiveYearPlanAndBudget annualReportIncludesPropertyMatters : Prop) : Prop :=
  reserveSufficient ∧ auditorAppointed ∧ expertInspectionWithinFiveYears ∧ reportSubmittedNextMeeting ∧ fiveYearPlanAndBudget ∧ annualReportIncludesPropertyMatters

/-- C-67.2, s. 221.2.4. Continuing social or community destination duty. -/
def socialDestinationDutyMet (maintainsSocialOrCommunityDestination : Prop) : Prop :=
  maintainsSocialOrCommunityDestination

/-- C-67.2, s. 221.2.5. Three authorization triggers with cooperative and property or hypothec exceptions. -/
def immovableTransactionNeedsAuthorization (coveredAlienation emphyteusis destinationChange principallyHelpsMembersAcquireHomes statutoryPropertyOrHypothecException : Prop) : Prop :=
  (coveredAlienation ∨ emphyteusis ∨ destinationChange) ∧ ¬ principallyHelpsMembersAcquireHomes ∧ ¬ statutoryPropertyOrHypothecException

/-- C-67.2, s. 221.2.6. Core application contents and thirty-five-year land-file span. -/
def immovableAuthorizationApplicationCoreComplete (landFileYears : Nat) (nameAndDomicile immovableDescription resolutionIfApplicable assistanceAmount currentLandFileAndCharges : Prop) : Prop :=
  nameAndDomicile ∧ immovableDescription ∧ resolutionIfApplicable ∧ assistanceAmount ∧ currentLandFileAndCharges ∧ 35 ≤ landFileYears

/-- C-67.2, s. 221.2.7. Ministerial registration request by notice to Land Registry Office. -/
def immovableRegisterStatementMayBeRequired (immovableSubjectTo221_2_5 noticeToLandRegistryOffice : Prop) : Prop :=
  immovableSubjectTo221_2_5 ∧ noticeToLandRegistryOffice

/-- C-67.2, s. 221.2.8. Absolute nullity for contravention of the division. -/
def immovableActAbsolutelyNull (actContravenesDivision : Prop) : Prop :=
  actContravenesDivision

/-- C-67.2, s. 221.2.9. Superior Court stop order route for unauthorized acts or transactions. -/
def immovableStopOrderAvailable (attorneyGeneralApplies superiorCourt lackedRequiredMinisterialAuthorization : Prop) : Prop :=
  attorneyGeneralApplies ∧ superiorCourt ∧ lackedRequiredMinisterialAuthorization

/-- C-67.2, s. 221.3. Current and qualifying former institutional members and the institution itself. -/
def studentCooperativeMemberCategoryEligible (currentStudentOrStaff eligibleInstitution formerStudentOrStaff priorCooperativeMembership : Prop) : Prop :=
  currentStudentOrStaff ∨ eligibleInstitution ∨ (formerStudentOrStaff ∧ priorCooperativeMembership)

/-- C-67.2, s. 221.3.1. Head office always at an institution where services are offered. -/
def studentCooperativeHeadOfficeComplies (headOfficeAtServedEducationalInstitution : Prop) : Prop :=
  headOfficeAtServedEducationalInstitution

/-- C-67.2, s. 221.4. Written institutional authorization with two facilities uses. -/
def studentCooperativeConstitutionApplicationComplies (writtenInstitutionPermission permissionForHeadOffice permissionForPermanentBusiness : Prop) : Prop :=
  writtenInstitutionPermission ∧ permissionForHeadOffice ∧ permissionForPermanentBusiness

/-- C-67.2, s. 221.5. Share price by by-law between two and ten dollars. -/
def studentSharePriceComplies (priceDollars : Nat) (fixedByByLaw : Prop) : Prop :=
  fixedByByLaw ∧ 2 ≤ priceDollars ∧ priceDollars ≤ 10

/-- C-67.2, s. 221.5.1. Default right of each eligible group to elect a director. -/
def groupEntitledToElectDirector (studentsGroup staffGroup formerStudentAndStaffGroup : Prop) : Prop :=
  studentsGroup ∨ staffGroup ∨ formerStudentAndStaffGroup

/-- C-67.2, s. 221.6. Deemed donation if authorized and no request within a year. -/
def studentQualifyingSharesDeemedDonated (byLawProvides memberResigned noRepaymentRequestInFollowingYear : Prop) : Prop :=
  byLawProvides ∧ memberResigned ∧ noRepaymentRequestInFollowingYear

/-- C-67.2, s. 221.6.1. Reserved expressions barred to other entities. -/
def studentNameReserved (studentCooperative usesListedExpression : Prop) : Prop :=
  ¬ studentCooperative ∧ usesListedExpression

/-- C-67.2, s. 221.7. Authorized student cooperative can use Coopsco. -/
def studentCoopscoUseAllowed (studentCooperative authorizedByFederation : Prop) : Prop :=
  studentCooperative ∧ authorizedByFederation

/-- C-67.2, s. 221.8. Ceasing use and changing name when necessary within sixty days. -/
def coopscoRevocationDutiesComply (usesCeased nameChangeRequired changedWithinSixtyDays : Prop) : Prop :=
  usesCeased ∧ (nameChangeRequired → changedWithinSixtyDays)

/-- C-67.2, s. 222. Natural-person workers, enterprise under cooperative rules and work purpose. -/
def workCooperativeDefinitionConforms (onlyNaturalPersons workersOperateEnterpriseUnderCooperativeRules workForMembersAndAuxiliaries : Prop) : Prop :=
  onlyNaturalPersons ∧ workersOperateEnterpriseUnderCooperativeRules ∧ workForMembersAndAuxiliaries

/-- C-67.2, s. 223.1. At least three founders for constitution. -/
def workCooperativeFounderMinimumMet (founders : Nat) : Prop :=
  3 ≤ founders

/-- C-67.2, s. 224.1. Supplementary by-law conditions for three member actions. -/
def supplementaryWorkMembershipByLawWithinScope (concernsAdmission concernsExpulsion concernsSuspension : Prop) : Prop :=
  concernsAdmission ∨ concernsExpulsion ∨ concernsSuspension

/-- C-67.2, s. 224.1.1. Permitted grounds for variation in qualifying shares. -/
def qualifyingShareVariationGrounds (basedOnNatureOfTransactions basedOnWorkAvailable : Prop) : Prop :=
  basedOnNatureOfTransactions ∨ basedOnWorkAvailable

/-- C-67.2, s. 224.2. By-law trial from first workday capped at 250 workdays. -/
def workTrialPeriodWithinLimit (workDays : Nat) (beginsOnFirstWorkDay adoptedByByLaw : Prop) : Prop :=
  workDays ≤ 250 ∧ beginsOnFirstWorkDay ∧ adoptedByByLaw

/-- C-67.2, s. 224.2.1. Membership after thirty days following trial for worker still employed. -/
def trialWorkerBecomesMember (remainsEmployed thirtyDaysElapsedAfterTrial : Prop) : Prop :=
  remainsEmployed ∧ thirtyDaysElapsedAfterTrial

/-- C-67.2, s. 224.4. By-law includes procedures for three work allocation matters. -/
def workAllocationProcedureByLawComplies (workSharingProcedure layoffProcedure recallProcedure : Prop) : Prop :=
  workSharingProcedure ∧ layoffProcedure ∧ recallProcedure

/-- C-67.2, s. 224.4.0.1. Authority to impose covered non-dismissal measures. -/
def nonDismissalWorkDisciplineAuthorized (memberOrAuxiliary measureNotDismissal actorAuthorized : Prop) : Prop :=
  memberOrAuxiliary ∧ measureNotDismissal ∧ actorAuthorized

/-- C-67.2, s. 224.4.1. Membership loss on earlier written no-recall notice or twenty-four months since last work. -/
def laidOffWorkerLosesMembership (laidOff writtenNoticeOfNoRecall twentyFourMonthsSinceLastWork : Prop) : Prop :=
  laidOff ∧ (writtenNoticeOfNoRecall ∨ twentyFourMonthsSinceLastWork)

/-- C-67.2, s. 224.4.3. Orientation and integration policy and continuing cooperative training. -/
def workCooperativeIntegrationDutiesMet (orientationAndIntegrationPolicy ongoingTraining : Prop) : Prop :=
  orientationAndIntegrationPolicy ∧ ongoingTraining

/-- C-67.2, s. 224.4.4. Added committee and training annual report fields. -/
def workCooperativeAnnualReportExtrasPresent (liaisonCommitteeActivitiesIfAny trainingParticipation : Prop) : Prop :=
  liaisonCommitteeActivitiesIfAny ∧ trainingParticipation

end QuebecLaw.Cooperatives.HousingStudentAndWorkCooperatives
