namespace QuebecLaw.PublicService.Provisions001To069


/-- Section 1. Covers current appointments and former admissions deemed appointed. -/
def publicServantScope
    (appointedUnderAct admittedUnderFormerAct : Prop) : Prop :=
  appointedUnderAct ∨ admittedUnderFormerAct

/-- Section 2. Public service statutory role in service, policy and State objectives. -/
def publicServiceStatutoryRole
    (providesQualityPublicServices implementsConstitutedAuthorityPolicy attainsOtherStateObjectives : Prop) : Prop :=
  providesQualityPublicServices ∧ implementsConstitutedAuthorityPolicy ∧ attainsOtherStateObjectives

/-- Section 3. Models first stated HR organization objective. -/
def humanResourcesOrganizationObjectives
    (efficientAdministration optimizedUseAndDevelopment : Prop) : Prop :=
  efficientAdministration ∧ optimizedUseAndDevelopment

/-- Section 4. Powers/duties derive from position or authorized assignment. -/
def publicServantAssignedPowerGate
    (inherentPositionDutyOrPower assignedByAuthorizedSupervisor : Prop) : Prop :=
  inherentPositionDutyOrPower ∨ assignedByAuthorizedSupervisor

/-- Section 5. Core loyalty and ethical performance duties. -/
def publicDutyConduct
    (loyalToConstitutedAuthority actsInPublicInterest honestyAndImpartiality courtesyAndDiligence : Prop) : Prop :=
  loyalToConstitutedAuthority ∧ actsInPublicInterest ∧ honestyAndImpartiality ∧ courtesyAndDiligence

/-- Section 6. Confidentiality over matters learned while working, subject to access/privacy law. -/
def publicServantConfidentialityDuty
    (learnedDuringDuties applicableAccessOrPrivacyException : Prop) : Prop :=
  learnedDuringDuties ∧ ¬ applicableAccessOrPrivacyException

/-- Section 7. Prohibits interest conflicting with duties; succession/gift demands prompt renunciation or disposition. -/
def conflictingInterestProhibition
    (directOrIndirectInterest conflictsWithOfficialDuties : Prop) : Prop :=
  directOrIndirectInterest ∧ conflictsWithOfficialDuties

/-- Section 8. No unauthorized extra remuneration or consideration for performance. -/
def extraCompensationProhibited
    (acceptsConsiderationForDuties beyondStatutoryAllocation : Prop) : Prop :=
  acceptsConsiderationForDuties ∧ beyondStatutoryAllocation

/-- Section 9. Prohibits direct/indirect undue favour/benefit and personal use of State property or information. -/
def undueBenefitOrMisuseProhibition
    (undueFavourOrBenefit privateUseOfStatePropertyOrInformation : Prop) : Prop :=
  undueFavourOrBenefit ∨ privateUseOfStatePropertyOrInformation

/-- Section 10. Neutrality required when performing duties. -/
def politicalNeutralityDuty
    (performingOfficialDuties politicallyNeutral : Prop) : Prop :=
  performingOfficialDuties → politicallyNeutral

/-- Section 11. Reserve required in public political expression. -/
def publicPoliticalReserveDuty
    (publicExpressionOfPoliticalViews actsWithReserve : Prop) : Prop :=
  publicExpressionOfPoliticalViews → actsWithReserve

/-- Section 12. Preserves party membership, meeting attendance and lawful contributions. -/
def lawfulPoliticalParticipationPreserved
    (partyMembership politicalMeeting lawfulContribution : Prop) : Prop :=
  partyMembership ∨ politicalMeeting ∨ lawfulContribution

/-- Section 13. Recruitment probation at least 18 months. Archive dated April 2, 2026 uses actual worked days within single department/body. -/
def recruitmentProbationMinimum
    (months : Nat) : Prop :=
  18 ≤ months

/-- Section 14. Tenure requires completed probation and two years' continuous employment. -/
def permanentTenureGate
    (passedProbation continuousEmployment : Prop) (years : Nat) : Prop :=
  passedProbation ∧ continuousEmployment ∧ 2 ≤ years

/-- Section 15. Board may require probation in prescribed promotion classes. April 2, 2026 archive uses actual worked days in one department/body. -/
def promotionProbationGate
    (promotion classRequiresProbationUnderTreasuryBoard : Prop) : Prop :=
  promotion ∧ classRequiresProbationUnderTreasuryBoard

/-- Section 16. Breach can trigger discipline, including dismissal according to gravity. -/
def disciplinaryLiabilityGate
    (publicServant contravenesEthicsOrDiscipline : Prop) : Prop :=
  publicServant ∧ contravenesEthicsOrDiscipline

/-- Section 17. Responsible deputy/CEO imposes discipline for covered cause. -/
def competentDisciplinaryAuthority
    (responsibleDeputyOrChiefExecutive justAndSufficientCause : Prop) : Prop :=
  responsibleDeputyOrChiefExecutive ∧ justAndSufficientCause

/-- Section 18. Demotion or dismissal available for inability or incompetence. -/
def incompetenceOrInabilityMeasureGate
    (incompetent unableToPerform : Prop) : Prop :=
  incompetent ∨ unableToPerform

/-- Section 19. Probation dismissal other than promotion with at least fifteen days' written notice. -/
def recruitmentProbationDismissalNotice
    (nonPromotionProbation writtenPriorNotice : Prop) (noticeDays : Nat) : Prop :=
  nonPromotionProbation ∧ writtenPriorNotice ∧ 15 ≤ noticeDays

/-- Section 20. Lack-of-work dismissal of non-tenured public servant needs fifteen days' written notice. -/
def nontenuredLackOfWorkDismissalNotice
    (lacksTenure lackOfWork writtenPriorNotice : Prop) (noticeDays : Nat) : Prop :=
  lacksTenure ∧ lackOfWork ∧ writtenPriorNotice ∧ 15 ≤ noticeDays

/-- Section 21. Proportionate remuneration deduction for unauthorized absence. -/
def absenceProportionateDeduction
    (unauthorizedAbsence : Prop) (deduction remuneration absentTime totalTime : Nat) : Prop :=
  unauthorizedAbsence ∧ 0 < totalTime ∧ absentTime ≤ totalTime ∧ deduction * totalTime = remuneration * absentTime

/-- Section 22. Provisional relief in urgent or presumed serious fault cases subject to regulation. -/
def provisionalReliefGate
    (urgentSituation presumedSeriousFault regulationRequirementsMet : Prop) : Prop :=
  (urgentSituation ∨ presumedSeriousFault) ∧ regulationRequirementsMet

/-- Section 23. Responsible deputy minister/CEO imposes administrative measure. -/
def administrativeMeasureAuthority
    (responsibleDeputyOrChiefExecutive publicServantConcerned : Prop) : Prop :=
  responsibleDeputyOrChiefExecutive ∧ publicServantConcerned

/-- Section 24. Candidate entitled to unpaid leave on application. -/
def candidateUnpaidLeaveGate
    (electivePublicOfficeCandidate appliedForLeave : Prop) : Prop :=
  electivePublicOfficeCandidate ∧ appliedForLeave

/-- Section 25. Adapted section 24 applies to official agents of provincial candidates. -/
def officialAgentLeaveRoute
    (publicServant seeksToActAsOfficialAgent inProvincialElection : Prop) : Prop :=
  publicServant ∧ seeksToActAsOfficialAgent ∧ inProvincialElection

/-- Section 26. Lists three continuing provisions for public servant elected in provincial election. -/
def provincialElectedServantRetainedProvision
    (sectionNumber : Nat) : Prop :=
  sectionNumber = 30 ∨ sectionNumber = 129 ∨ sectionNumber = 130

/-- Section 27. Full or partial unpaid leave throughout first term of other elective public office. -/
def nonAssemblyFirstTermLeaveGate
    (electedNonAssemblyOffice firstTerm leaveForOfficeDuties : Prop) : Prop :=
  electedNonAssemblyOffice ∧ firstTerm ∧ leaveForOfficeDuties

/-- Section 28. Continued application of three sections for servants entering covered political staff. -/
def coveredPoliticalStaffRetainedProvision
    (coveredPoliticalStaff : Prop) (sectionNumber : Nat) : Prop :=
  coveredPoliticalStaff ∧ (sectionNumber = 30 ∨ sectionNumber = 129 ∨ sectionNumber = 130)

/-- Section 30. Return to classification that would ordinarily have applied, with timely written notice. -/
def returnClassificationGate
    (coveredActivityUnder26To28 ceasedActivity timelyWrittenNotificationToPriorEmployer : Prop) : Prop :=
  coveredActivityUnder26To28 ∧ ceasedActivity ∧ timelyWrittenNotificationToPriorEmployer

/-- Section 32. Attorney General defends public servant in duty-related third-party suit unless charged with gross fault. -/
def attorneyGeneralDefenceDuty
    (thirdPartySuit dutyRelatedActOrOmission grossFaultAlleged : Prop) : Prop :=
  thirdPartySuit ∧ dutyRelatedActOrOmission ∧ ¬ grossFaultAlleged

/-- Section 33. October 1, 2026 archived Tribunal contestation route, 30 days and probation exceptions. -/
def publicServantContestGate
    (eventDate : Nat) (versionApplicable nonCollectiveAgreement qualifiesDecision classificationDecision section13Probation administratorSection58_1Probation : Prop) (daysSinceReceipt : Nat) : Prop :=
  20261001 ≤ eventDate ∧ versionApplicable ∧ nonCollectiveAgreement ∧ qualifiesDecision ∧ (¬ section13Probation ∨ classificationDecision) ∧ ¬ administratorSection58_1Probation ∧ daysSinceReceipt ≤ 30

/-- Section 34. Tribunal can order prescribed demotion after upholding or reducing sanction under October 1, 2026 wording. -/
def tribunalDemotionOrderGate
    (eventDate : Nat) (versionApplicable confirmsDemotion convertsDismissalToDemotion classDeterminedByChairConsideringQualifications : Prop) : Prop :=
  20261001 ≤ eventDate ∧ versionApplicable ∧ (confirmsDemotion ∨ convertsDismissalToDemotion) ∧ classDeterminedByChairConsideringQualifications

/-- Section 37. Deputy responsible for department HR under Minister direction. -/
def deputyDepartmentHrResponsibility
    (deputyMinister actsUnderMinisterDirection : Prop) : Prop :=
  deputyMinister ∧ actsUnderMinisterDirection

/-- Section 38. Agency executive responsible for HR, with fallback definition. -/
def agencyChiefExecutiveHrResponsibility
    (agencyStaffAppointedUnderAct legallyIdentifiedChiefExecutive highestAuthorityWhereNoStatutoryChief : Prop) : Prop :=
  agencyStaffAppointedUnderAct ∧ (legallyIdentifiedChiefExecutive ∨ highestAuthorityWhereNoStatutoryChief)

/-- Section 39. HR management pursuant to Treasury Board policy. -/
def hrManagementConformsToBoardPolicy
    (deputyOrChiefExecutive managesStaffUnderAuthority compliesWithTreasuryBoardPolicy : Prop) : Prop :=
  (deputyOrChiefExecutive ∧ managesStaffUnderAuthority) → compliesWithTreasuryBoardPolicy

/-- Section 40. Deputy or chief executive favours delegation. -/
def delegationPreference
    (deputyOrChiefExecutive exercisingResponsibilities favoursDelegation : Prop) : Prop :=
  (deputyOrChiefExecutive ∧ exercisingResponsibilities) → favoursDelegation

/-- Section 41. Deputy/CEO can delegate powers and functions in writing within stated extent. -/
def writtenPowerDelegationGate
    (authorizedDeputyOrChiefExecutive written specifiesExtent eligibleRecipient : Prop) : Prop :=
  authorizedDeputyOrChiefExecutive ∧ written ∧ specifiesExtent ∧ eligibleRecipient

/-- Section 42. Public servants recruited/promoted by selection processes. -/
def selectionProcessRequired
    (publicServiceRecruitmentOrPromotion : Prop) : Prop :=
  publicServiceRecruitmentOrPromotion

/-- Section 43. October 1, 2026 wording requires Chair’s permission before initiating selection in designated cases. -/
def selectionProcessPermissionGate
    (eventDate : Nat) (versionApplicable boardRequiresPermission chairPermission : Prop) : Prop :=
  20261001 ≤ eventDate ∧ versionApplicable ∧ (boardRequiresPermission → chairPermission)

/-- Section 44. Ordinary ten-day portal publication or five-day floor for authorized shorter classes. -/
def employmentOfferPublicationMinimum
    (authorizedShorterPeriod : Bool) (workingDays : Nat) : Prop :=
  (if authorizedShorterPeriod then 5 else 10) ≤ workingDays

/-- Section 45. Deputy/CEO determines best-fit profile and includes it in employment offer. -/
def desiredProfileOfferContents
    (profileDetermined appearsInPublishedOffer bestFitWithPosition : Prop) : Prop :=
  profileDetermined ∧ appearsInPublishedOffer ∧ bestFitWithPosition

/-- Section 46. Profile conforms to directives, eligibility/equivalencies and governing policies. -/
def desiredProfileConformity
    (conformsToTreasuryBoardDirectives permitsImplementationOfRelevantGovernmentPolicies : Prop) : Prop :=
  conformsToTreasuryBoardDirectives ∧ permitsImplementationOfRelevantGovernmentPolicies

/-- Section 47. Application must meet published submission procedure. -/
def employmentApplicationSubmissionGate
    (prescribedManner form otherPublishedTerms : Prop) : Prop :=
  prescribedManner ∧ form ∧ otherPublishedTerms

/-- Section 48. Deputy/CEO only considers applications made under section 47. -/
def onlyConformingApplicationsConsidered
    (submittedUnder47 : Prop) : Prop :=
  submittedUnder47

/-- Section 49. HR must preselect only conforming applications that meet published profile. -/
def preselectionProfileGate
    (submittedUnder47 meetsPublishedProfile hrConsidersEvaluationAdvisable
      evaluatedUsingAuthorizedTool : Prop) : Prop :=
  submittedUnder47 ∧ meetsPublishedProfile ∧
    (hrConsidersEvaluationAdvisable → evaluatedUsingAuthorizedTool)

/-- Section 50. Selection based on merit, best fit and recognized practices without undue influence. -/
def candidateSelectionMeritGate
    (submittedByHr bestFit merit goodPractices independentSelection : Prop) : Prop :=
  submittedByHr ∧ bestFit ∧ merit ∧ goodPractices ∧ independentSelection

/-- Section 50.1. At least two tools ordinarily or one for designated classes. -/
def candidateEvaluationMinimumTools
    (authorizedOneToolClass : Bool) (tools : Nat) : Prop :=
  (if authorizedOneToolClass then 1 else 2) ≤ tools

/-- Section 50.2. HR director confirms compliant selection in writing before appointment. -/
def preAppointmentHrConfirmation
    (beforeAppointment writtenConfirmationProcessCompliant : Prop) : Prop :=
  beforeAppointment ∧ writtenConfirmationProcessCompliant

/-- Section 50.3. Earlier identical/equivalent exam result deemed for exams within one year. -/
def priorExamResultDeemingGate
    (sameOrEquivalentExam qualifyingPriorAndNewExam : Prop) (monthsBetween : Nat) : Prop :=
  sameOrEquivalentExam ∧ qualifyingPriorAndNewExam ∧ monthsBetween ≤ 12

/-- Section 50.4. Chair’s evaluation-tool support, exam development and covered requested work. -/
def chairEvaluationSupportGate
    (advisesOnEvaluationTools developsSelectionExam authorizedRequestedAssessmentSupport : Prop) : Prop :=
  advisesOnEvaluationTools ∨ developsSelectionExam ∨ authorizedRequestedAssessmentSupport

/-- Section 50.5. Alternate selection route for current/former public servants in specified situations. -/
def exceptionalExistingOrFormerServantSelection
    (holdsOrHeldPublicPosition coveredStatutoryOrBoardSituation boardProfileRulesMet : Prop) : Prop :=
  holdsOrHeldPublicPosition ∧ coveredStatutoryOrBoardSituation ∧ boardProfileRulesMet

/-- Section 50.6. Reuse for same or qualifying similar position within Board period capped at six months. -/
def reuseSelectionProcessGate
    (samePositionOrSimilarWithinSameBody candidatePreviouslyEvaluated treasuryBoardConditionsMet : Prop) (monthsElapsed boardLimit : Nat) : Prop :=
  samePositionOrSimilarWithinSameBody ∧ candidatePreviouslyEvaluated ∧ treasuryBoardConditionsMet ∧ monthsElapsed ≤ boardLimit ∧ boardLimit ≤ 6

/-- Section 51. Public servant enters or changes position by appointment of responsible deputy/CEO. -/
def appointmentByResponsibleOfficeholder
    (deputyOrChiefExecutiveResponsible appointmentMade : Prop) : Prop :=
  deputyOrChiefExecutiveResponsible ∧ appointmentMade

/-- Section 52. Prior agreement on interdepartmental move except promotion. -/
def interdepartmentalPriorAgreementGate
    (changesDepartmentOrAgency promotion priorResponsibleOfficerAgrees : Prop) : Prop :=
  (changesDepartmentOrAgency ∧ ¬ promotion) → priorResponsibleOfficerAgrees

/-- Section 53.1. Special annual report heading presents program/hiring outcomes against objectives. -/
def annualInclusiveHiringResultsReport
    (specialHeading comparesApplicableProgramAndHiringObjectives : Prop) : Prop :=
  specialHeading ∧ comparesApplicableProgramAndHiringObjectives

/-- Section 54. Classification assigned on entry or class/grade change under section 54.1 rules. -/
def classificationAssignedOnEntryOrChange
    (comesIntoOfficeOrChangesClassOrGrade assignedByDeputyOrChiefExecutive conformsToBoardStandards : Prop) : Prop :=
  comesIntoOfficeOrChangesClassOrGrade → assignedByDeputyOrChiefExecutive ∧ conformsToBoardStandards

/-- Section 54.1. Treasury Board sets classification standards by regulation. -/
def classificationStandardsByRegulation
    (treasuryBoardRegulation setsPublicServantClassificationStandards : Prop) : Prop :=
  treasuryBoardRegulation ∧ setsPublicServantClassificationStandards


end QuebecLaw.PublicService.Provisions001To069
