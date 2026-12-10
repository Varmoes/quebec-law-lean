namespace QuebecLaw.StudentFinancialAssistance.Provisions040To077

/-- A-13.3, s. 36. -/
def partTimeStudentLoanCertificateDuty (verifiedApplicableVersion : Prop)
    (enrolledStudent coveredLoanFromRecognizedFinancialInstitution ministerIssuesGuaranteeCertificate : Prop) : Prop :=
  verifiedApplicableVersion ∧ (enrolledStudent ∧ coveredLoanFromRecognizedFinancialInstitution → ministerIssuesGuaranteeCertificate)

/-- A-13.3, s. 36.1. Cross-applications to a loan obtained under this division. -/
def partTimeLoanCrossApplication (verifiedApplicableVersion divisionLoan : Prop)
    (sourceSection insertNumber : Nat) (firstParagraphOnly : Bool) : Prop :=
  verifiedApplicableVersion ∧ divisionLoan ∧
    (if insertNumber = 0 then
      (23 ≤ sourceSection ∧ sourceSection ≤ 28) ∨
       (sourceSection = 29 ∧ firstParagraphOnly = true) ∨ sourceSection = 30 ∨ sourceSection = 31
     else sourceSection = 31 ∧ insertNumber = 1)

/-- A-13.3, s. 36.2. -/
def fullTimeTransitionInterestDuty (verifiedApplicableVersion : Prop)
    (borrowerBecomesFullTime recognizedInstitutionGrantedGuaranteedLoan ministerPaysBalanceInterestOnLoansAndBursariesBasis : Prop) : Prop :=
  verifiedApplicableVersion ∧ (borrowerBecomesFullTime ∧ recognizedInstitutionGrantedGuaranteedLoan → ministerPaysBalanceInterestOnLoansAndBursariesBasis)

/-- A-13.3, s. 37. -/
def studentAssistanceApplicationPrerequisites (verifiedApplicableVersion : Prop)
    (applicationInPrescribedPeriod suppliedRequiredEligibilityAndAssessmentDocumentation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (applicationInPrescribedPeriod ∧ suppliedRequiredEligibilityAndAssessmentDocumentation)

/-- A-13.3, s. 37.1. -/
def advanceAssistanceLoanGate (verifiedApplicableVersion : Prop)
    (regulationPermitsAdvance regulatoryConditionsMet madeAsLoan treatedAsInstalmentOfFinalAssistance : Prop) : Prop :=
  verifiedApplicableVersion ∧ (regulationPermitsAdvance ∧ regulatoryConditionsMet ∧ madeAsLoan ∧ treatedAsInstalmentOfFinalAssistance)

/-- A-13.3, s. 38. -/
def singleAllocationYearProgramLimit (verifiedApplicableVersion : Prop)
    (regulatoryException : Prop) (distinctProgramsAppliedFor : Nat) : Prop :=
  verifiedApplicableVersion ∧ (¬ regulatoryException → distinctProgramsAppliedFor ≤ 1)

/-- A-13.3, s. 39. -/
def studentAddressChangeNotificationDuty (verifiedApplicableVersion : Prop)
    (addressChanged ministerNotified : Prop) (daysAfterChange : Nat) : Prop :=
  verifiedApplicableVersion ∧ (addressChanged → ministerNotified ∧ daysAfterChange ≤ 30)

/-- A-13.3, s. 40. -/
def ministerialAssistanceReassessmentDuty (verifiedApplicableVersion : Prop)
    (awareOfChangePotentiallyAffectingAmount studentFileDulyComplete reconsidersAndDecides : Prop) : Prop :=
  verifiedApplicableVersion ∧ (awareOfChangePotentiallyAffectingAmount ∧ studentFileDulyComplete → reconsidersAndDecides)

/-- A-13.3, s. 41. -/
def lateOrIncompleteStudentApplicationSanctionGate (verifiedApplicableVersion : Prop)
    (lateApplication requiredDeclarationDutyContravened : Prop) : Prop :=
  verifiedApplicableVersion ∧ (lateApplication ∨ requiredDeclarationDutyContravened)

/-- A-13.3, s. 42. -/
def unentitledBursaryImmediateRepaymentGate (verifiedApplicableVersion : Prop)
    (unentitledBursary receivedNoticeOfFutureAssistanceRecovery alternativeRepaymentAgreement undetectableAdministrativeError : Prop) : Prop :=
  verifiedApplicableVersion ∧ (unentitledBursary ∧ ¬ receivedNoticeOfFutureAssistanceRecovery ∧ ¬ alternativeRepaymentAgreement ∧ ¬ undetectableAdministrativeError)

/-- A-13.3, s. 42.1. -/
def falseDeclarationAidRepaymentDuty (verifiedApplicableVersion : Prop)
    (receivedUnentitledLoanOrBursaryDueToFalseDeclaration promptlyReimbursesMinister : Prop) : Prop :=
  verifiedApplicableVersion ∧ (receivedUnentitledLoanOrBursaryDueToFalseDeclaration → promptlyReimbursesMinister)

/-- A-13.3, s. 43. -/
def falseDeclarationStudentAidIneligibilityGate (verifiedApplicableVersion : Prop)
    (unentitledAssistanceFromFalseDeclarationIncreasedAidOrEnabledEligibility withinTwoYearsFromMinisterAwareness amountUnreimbursed : Prop) : Prop :=
  verifiedApplicableVersion ∧ (unentitledAssistanceFromFalseDeclarationIncreasedAidOrEnabledEligibility ∧ (withinTwoYearsFromMinisterAwareness ∨ amountUnreimbursed))

/-- A-13.3, s. 43.1. -/
def studentAidReviewStanding (verifiedApplicableVersion : Prop)
    (studentAffectedByMinisterialEligibilityOrAmountDecision : Prop) : Prop :=
  verifiedApplicableVersion ∧ (studentAffectedByMinisterialEligibilityOrAmountDecision)

/-- A-13.3, s. 43.2. -/
def studentAidReviewOfficerDuty (verifiedApplicableVersion : Prop)
    (applicationSentToDesignatedPublicServant receivedCheckedCompletenessAndAnalyzed : Prop) : Prop :=
  verifiedApplicableVersion ∧ (applicationSentToDesignatedPublicServant → receivedCheckedCompletenessAndAnalyzed)

/-- A-13.3, s. 44. -/
def exceptionalStudentAidEligibilityGate (verifiedApplicableVersion : Prop)
    (ministerConsidersContinuedStudyOtherwiseJeopardized ineligibleForNonExcludedReason normallyEligibleButInsufficientAid : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerConsidersContinuedStudyOtherwiseJeopardized ∧ (ineligibleForNonExcludedReason ∨ normallyEligibleButInsufficientAid))

/-- A-13.3, s. 45. -/
def exceptionalCasesCommitteeAppointments (verifiedApplicableVersion : Prop)
    (ministerAppoints consultedStakeholderGroups consultedEducationMinister termSpecifiedInAppointment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerAppoints ∧ consultedStakeholderGroups ∧ consultedEducationMinister ∧ termSpecifiedInAppointment)

/-- A-13.3, s. 46. -/
def exceptionalAidCommitteeAdvicePrerequisite (verifiedApplicableVersion : Prop)
    (decisionUnderSection44 applicationSubmittedToCommittee adviceObtainedBeforeDecision : Prop) : Prop :=
  verifiedApplicableVersion ∧ (decisionUnderSection44 → applicationSubmittedToCommittee ∧ adviceObtainedBeforeDecision)

/-- A-13.3, s. 47. -/
def exceptionalCommitteeRulesApproval (verifiedApplicableVersion : Prop)
    (committeeAdoptsInternalManagementRules governmentApproves : Prop) : Prop :=
  verifiedApplicableVersion ∧ (committeeAdoptsInternalManagementRules → governmentApproves)

/-- A-13.3, s. 48. -/
def studentAssistanceImplementationAgreementPower (verifiedApplicableVersion : Prop)
    (eligiblePersonPartnershipOrGovernmentDepartment agreementFacilitatesActImplementation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (eligiblePersonPartnershipOrGovernmentDepartment ∧ agreementFacilitatesActImplementation)

/-- A-13.3, s. 49. -/
def studentAssistanceExaminerInformationPower (verifiedApplicableVersion : Prop)
    (ministerGenerallyOrSpeciallyAuthorized examinerSeeksRelevantInformationOrDocument : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerGenerallyOrSpeciallyAuthorized ∧ examinerSeeksRelevantInformationOrDocument)

/-- A-13.3, s. 50. -/
def studentAssistanceExaminerGoodFaithImmunity (verifiedApplicableVersion : Prop)
    (examiner actInExerciseOfFunctions goodFaith : Prop) : Prop :=
  verifiedApplicableVersion ∧ (examiner ∧ actInExerciseOfFunctions ∧ goodFaith)

/-- A-13.3, s. 51. -/
def studentAssistanceExaminerIdentificationDuty (verifiedApplicableVersion : Prop)
    (requested identified producedMinisterSignedCapacityCertificate : Prop) : Prop :=
  verifiedApplicableVersion ∧ (requested → identified ∧ producedMinisterSignedCapacityCertificate)

/-- A-13.3, s. 52. -/
def studentAssistanceExaminerObstructionBar (verifiedApplicableVersion : Prop)
    (examinerExercisingSection49Functions hindered : Prop) : Prop :=
  verifiedApplicableVersion ∧ (examinerExercisingSection49Functions → ¬ hindered)

/-- A-13.3, s. 53. -/
def misleadingStudentAidSubmissionFineRange (verifiedApplicableVersion : Prop)
    (qualifyingMisleadingStatementOrDocument submittedToObtainEligibilityOrUnauthorizedOrExcessAid : Prop) (fineDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingMisleadingStatementOrDocument ∧ submittedToObtainEligibilityOrUnauthorizedOrExcessAid ∧ 250 ≤ fineDollars ∧ fineDollars ≤ 1500)

/-- A-13.3, s. 54. -/
def studentAssistanceExaminerObstructionFineRange (verifiedApplicableVersion : Prop)
    (contravenesSection52 : Prop) (fineDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (contravenesSection52 ∧ 250 ≤ fineDollars ∧ fineDollars ≤ 1500)

/-- A-13.3, s. 56. -/
def secondaryProgramDesignationConsultation (verifiedApplicableVersion : Prop)
    (secondaryEducationMinisterDesignatesCoveredInstitutionOrCourse consultedHigherEducationMinister : Prop) : Prop :=
  verifiedApplicableVersion ∧ (secondaryEducationMinisterDesignatesCoveredInstitutionOrCourse → consultedHigherEducationMinister)

/-- A-13.3, s. 57. -/
def studentAidRegulationProcedureGate (verifiedApplicableVersion : Prop)
    (recommendationByResponsibleMinister matterUnderSecondaryMinisterJurisdiction secondaryMinisterConsulted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (recommendationByResponsibleMinister ∧ (matterUnderSecondaryMinisterJurisdiction → secondaryMinisterConsulted))

/-- A-13.3, s. 62. -/
def formerStudentLoanDeemingRule (verifiedApplicableVersion : Prop)
    (loanContractedUnderP21 deemedContractedUnderThisAct : Prop) : Prop :=
  verifiedApplicableVersion ∧ (loanContractedUnderP21 → deemedContractedUnderThisAct)

/-- A-13.3, s. 62. The former rules continue temporarily for qualifying borrowers. -/
def formerInsufficientResourcesException (verifiedApplicableVersion : Prop)
    (assessedAsInsufficientUnderFormerSection31AtCommencement
      beforeEndOfFormerSection32ThreeMonthPeriod : Prop) : Prop :=
  verifiedApplicableVersion ∧ assessedAsInsufficientUnderFormerSection31AtCommencement ∧
    beforeEndOfFormerSection32ThreeMonthPeriod

/-- A-13.3, s. 63. -/
def formerStudentDebtRecoveryGate (verifiedApplicableVersion : Prop)
    (recoverableUnderP21 priorJudicialProceedingsConcerningDebtAmount : Prop) : Prop :=
  verifiedApplicableVersion ∧ (recoverableUnderP21 ∧ ¬ priorJudicialProceedingsConcerningDebtAmount)

/-- A-13.3, s. 64. -/
def originalStudentAidRegulationRetroactivityGate (verifiedApplicableVersion : Prop)
    (regulationUnderSection57 expresslyProvidesMay1990Effect : Prop) (madeDateYYYYMMDD : Nat) : Prop :=
  verifiedApplicableVersion ∧ (regulationUnderSection57 ∧ expresslyProvidesMay1990Effect ∧ madeDateYYYYMMDD ≤ 19901001)

/-- A-13.3, s. 65. -/
def archivedStudentAidAdministration (verifiedApplicableVersion : Prop)
    (higherEducationResearchScienceAndTechnologyMinisterResponsible : Prop) : Prop :=
  verifiedApplicableVersion ∧ (higherEducationResearchScienceAndTechnologyMinisterResponsible)

/-- A-13.3, s. 66. -/
def originalStudentAidCommencementGate (verifiedApplicableVersion : Prop)
    (provisionListedInEnactedSection66 : Prop) (effectiveDateYYYYMMDD : Nat) : Prop :=
  verifiedApplicableVersion ∧ (provisionListedInEnactedSection66 ∧ effectiveDateYYYYMMDD = 19900501)

end QuebecLaw.StudentFinancialAssistance.Provisions040To077
