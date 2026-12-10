namespace QuebecLaw.FinancialSector.TribunalAdministrationAndFund

/-- Section 115.15.30. Models the permitted grounds for premature termination. -/
def memberTermMayEndEarly
    (retires resigns dismissedOrRemovedUnderDivision : Prop) : Prop :=
  retires ∨ resigns ∨ dismissedOrRemovedUnderDivision

/-- Section 115.15.31. Models written notice and copy duties. -/
def memberResignationComplies
    (reasonableWrittenNoticeToMinister copySentToPresident : Prop) : Prop :=
  reasonableWrittenNoticeToMinister ∧ copySentToPresident

/-- Section 115.15.32. Models the recommendation and inquiry gates for discipline. -/
def governmentMayDisciplineMember
    (councilRecommends inquiryIntoCoveredBreachComplaint : Prop) : Prop :=
  councilRecommends ∧ inquiryIntoCoveredBreachComplaint

/-- Section 115.15.33. Models the three composition requirements. -/
def complaintInquiryCommitteeComplies
    (twoMembersFromSpecifiedCouncilCategories atLeastOneMeetsBothIndependenceConditions
    thirdMemberFromCouncilOrConsultedList : Prop) : Prop :=
  twoMembersFromSpecifiedCouncilCategories ∧ atLeastOneMeetsBothIndependenceConditions ∧
    thirdMemberFromCouncilOrConsultedList

/-- Section 115.15.34. Models the qualification and permanent disability routes. -/
def governmentMayRemoveForQualificationOrDisability
    (lostRequiredQualification governmentFindsPermanentDisabilityPreventsSatisfactoryPerformance
    councilAscertainedAfterRequestedInquiry : Prop) : Prop :=
  lostRequiredQualification ∨ (governmentFindsPermanentDisabilityPreventsSatisfactoryPerformance
    ∧ councilAscertainedAfterRequestedInquiry)

/-- Section 115.15.35. Models the limited supernumerary continuation. -/
def formerMemberMayConcludePendingMatter
    (replaced termEndedWithoutResignationDismissalOrRemoval presidentAuthorizedWithinPeriod
    beganHearingAndNotDetermined : Prop) : Prop :=
  replaced ∧ termEndedWithoutResignationDismissalOrRemoval ∧ presidentAuthorizedWithinPeriod ∧
    beganHearingAndNotDetermined

/-- Section 115.15.36. Models the eligible pool subject to statutory qualifications. -/
def eligibleForTribunalAdministrativeAppointment
    (member declaredQualifiedThroughRecruiting meets115_15_9 : Prop) : Prop :=
  (member ∨ declaredQualifiedThroughRecruiting) ∧ meets115_15_9

/-- Section 115.15.37. Models initial temporary replacement trigger. -/
def ministerMustAppointTemporaryReplacement
    (replacementNeeded : Prop) : Prop :=
  replacementNeeded

/-- Section 115.15.38. Models the fixed term and maximum duration. -/
def administrativeOfficeDurationComplies
    (fixedDurationInAppointmentOrRenewal : Prop) (termYears : Nat) : Prop :=
  fixedDurationInAppointmentOrRenewal ∧ termYears ≤ 5

/-- Section 115.15.39. Models permitted grounds for early termination of administrative office. -/
def administrativeOfficeMayEndEarly
    (relinquishesOffice memberAppointmentExpires dismissedOrRemovedUnder115_15_40 : Prop) : Prop
    :=
  relinquishesOffice ∨ memberAppointmentExpires ∨ dismissedOrRemovedUnder115_15_40

/-- Section 115.15.40. Models two removal routes. -/
def governmentMayRemoveFromAdministrativeOffice
    (lostQualification councilRecommends afterMinisterRequestedInquiry
    intoAdministrativeDutyBreach : Prop) : Prop :=
  lostQualification ∨ (councilRecommends ∧ afterMinisterRequestedInquiry ∧
    intoAdministrativeDutyBreach)

/-- Section 115.15.41. Models the category of work orders and directives members must follow. -/
def presidentAssignsMemberWork
    (coordinatesOrAssignsTribunalMemberWork : Prop) : Prop :=
  coordinatesOrAssignsTribunalMemberWork

/-- Section 115.15.42. Models statutory assessor appointment and fees. -/
def assessorAppointmentComplies
    (appointedByPresident partTimeOrTemporary forDisciplinaryWork feesDeterminedByPresident :
    Prop) : Prop :=
  appointedByPresident ∧ partTimeOrTemporary ∧ forDisciplinaryWork ∧ feesDeterminedByPresident

/-- Section 115.15.43. Models occupational, experience and recruitment qualifications. -/
def qualifiesAsDisciplinaryAssessor
    (mortgageBroker declaredQualifiedUnderRecruitmentProcedure : Prop) (relevantExperienceYears
    : Nat) : Prop :=
  mortgageBroker ∧ declaredQualifiedUnderRecruitmentProcedure ∧ 10 ≤ relevantExperienceYears

/-- Section 115.15.44. Models registration and certificate validity. -/
def assessorQualificationCurrent
    (recordedInTribunalRegister threeYearValidityUnexpired : Prop) : Prop :=
  recordedInTribunalRegister ∧ threeYearValidityUnexpired

/-- Section 115.15.45. Models timing of the ethics code. -/
def assessorCodeEffective
    (bulletinPublication laterSpecifiedDateReachedIfAny : Prop) (daysSincePublication : Nat) :
    Prop :=
  bulletinPublication ∧ laterSpecifiedDateReachedIfAny ∧ 15 ≤ daysSincePublication

/-- Section 115.15.46. Models delegation to vice-presidents. -/
def presidentialDelegationApplies
    (presidentDelegated vicePresident powerOrDutyWithinDelegation : Prop) : Prop :=
  presidentDelegated ∧ vicePresident ∧ powerOrDutyWithinDelegation

/-- Section 115.15.47. Models statutory staffing and administrative service arrangement. -/
def tribunalStaffingAndAdministrativeServicesComply
    (staffAppointedUnderPublicServiceAct administrativeServicesFromTAQ
    accordingToSection86_1Agreement : Prop) : Prop :=
  staffAppointedUnderPublicServiceAct ∧ administrativeServicesFromTAQ ∧
    accordingToSection86_1Agreement

/-- Section 115.15.48. Models the category of records held by the secretary. -/
def secretaryHasCustody
    (tribunalRecord : Prop) : Prop :=
  tribunalRecord

/-- Section 115.15.49. Models authenticity for originals and copies. -/
def tribunalDocumentAuthentic
    (emanatesFromTribunal isCopy signed certifiedByAuthorizedPerson : Prop) : Prop :=
  emanatesFromTribunal ∧ ((isCopy ∧ certifiedByAuthorizedPerson) ∨ (¬ isCopy ∧ signed))

/-- Section 115.15.50. Models the purpose of the statutory fund. -/
def tribunalFundUseWithinPurpose
    (financesTribunalActivities : Prop) : Prop :=
  financesTribunalActivities

/-- Section 115.15.51. Models the four credit categories. -/
def tribunalFundReceivesCredit
    (ministerialAppropriationTransfer qualifyingAuthorityPayment tariffReceipt
    financeMinisterTransferUnder54_1 : Prop) : Prop :=
  ministerialAppropriationTransfer ∨ qualifyingAuthorityPayment ∨ tariffReceipt ∨
    financeMinisterTransferUnder54_1

/-- Section 115.15.52. Models two debitable categories. -/
def tribunalFundDebited
    (requiredForTitle governmentDeterminedUnderJ3_97 : Prop) : Prop :=
  requiredForTitle ∨ governmentDeterminedUnderJ3_97

/-- Section 115.15.53. Models the March 31 fiscal year end. -/
def tribunalFiscalYearEndMatches
    (month day : Nat) : Prop :=
  month = 3 ∧ day = 31

/-- Section 115.15.54. Models annual submission and statutory estimate contents. -/
def tribunalBudgetSubmissionComplies
    (presidentSubmitsNextYearEstimates requiredFormContentAndTime includedFundElements
    includedExcessIfApplicable : Prop) : Prop :=
  presidentSubmitsNextYearEstimates ∧ requiredFormContentAndTime ∧ includedFundElements ∧
    includedExcessIfApplicable

/-- Section 115.15.55. Models annual and government-ordered audits. -/
def auditRequired
    (annualCycle governmentOrdersAudit : Prop) : Prop :=
  annualCycle ∨ governmentOrdersAudit

/-- Section 115.15.56. Models deadline, covered records and anonymity. -/
def annualReportSubmissionComplies
    (submittedByDecember31 previousFiscalYear reportAndStatementsProvided
    noPersonsInMattersNamedInReport : Prop) : Prop :=
  submittedByDecember31 ∧ previousFiscalYear ∧ reportAndStatementsProvided ∧
    noPersonsInMattersNamedInReport

/-- Section 115.15.57. Models the two thirty-day anchors and accompanying audit report. -/
def tribunalReportTablingComplies
    (sittingAtReceipt : Bool) (daysSinceReceipt daysSinceResumption : Nat)
    (auditorReportAccompanies : Prop) : Prop :=
  auditorReportAccompanies ∧ (if sittingAtReceipt then daysSinceReceipt ≤ 30 else
    daysSinceResumption ≤ 30)

/-- Section 115.15.58. Models approval and subject-matter limits. -/
def evidenceAndProcedureRegulationAuthorized
    (passedByMajority concernsApplicationOfRelevantStatutoryRules : Prop) : Prop :=
  passedByMajority ∧ concernsApplicationOfRelevantStatutoryRules

end QuebecLaw.FinancialSector.TribunalAdministrationAndFund
