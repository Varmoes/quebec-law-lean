namespace QuebecLaw.PublicAdministration.Provisions047To092

/-- A-6.01, s. 44. -/
def draftEstimatesDutySatisfied
    (submittedToGovernment consideredBudgetImplications preparationProcedureDetermined : Prop) : Prop :=
  submittedToGovernment ∧ consideredBudgetImplications ∧ preparationProcedureDetermined

/-- A-6.01, s. 45. -/
def appropriationPeriodAllowed (years : Nat) : Prop :=
  0 < years ∧ years ≤ 3

/-- A-6.01, s. 46. -/
def managementPlansTablingCompliant (chairTablesInAssembly showsFiscalYearAllocations : Prop) : Prop :=
  chairTablesInAssembly ∧ showsFiscalYearAllocations

/-- A-6.01, s. 47. -/
def appropriationsShownSeparately (statutory multiYear annualVote : Prop) : Prop :=
  statutory ∧ multiYear ∧ annualVote

/-- A-6.01, s. 48. -/
def repaymentReturnsToAppropriation (sameFiscalYear advanceOrLoanFromAppropriation : Prop) : Prop :=
  sameFiscalYear ∧ advanceOrLoanFromAppropriation

/-- A-6.01, s. 48.1. -/
def taxRebateReturnsToAppropriation
    (sameFiscalYear eligibleQuebecSalesTax eligibleFederalExciseTax : Prop) : Prop :=
  sameFiscalYear ∧ (eligibleQuebecSalesTax ∨ eligibleFederalExciseTax)

/-- A-6.01, s. 49. -/
def propertyProceedsCredited
    (propertyAlienated paidToRevenueFund meetsGovernmentTerms : Prop) : Prop :=
  propertyAlienated ∧ paidToRevenueFund ∧ meetsGovernmentTerms

/-- A-6.01, s. 50. -/
def netVotedActualCeiling (votedNet eligibleActualRevenue : Nat) : Nat :=
  votedNet + eligibleActualRevenue

/-- A-6.01, s. 51. -/
def specialWarrantAvailable
    (scheduledDays : Nat) (assemblyAdjourned unexpectedUnprovidedUrgent approvedReports : Prop) : Prop :=
  20 ≤ scheduledDays ∧ assemblyAdjourned ∧ unexpectedUnprovidedUrgent ∧ approvedReports

/-- A-6.01, s. 52. -/
def warrantAppropriationYear (issueFiscalYear : Nat) : Nat :=
  issueFiscalYear

/-- A-6.01, s. 53. -/
def commitmentSuspended (boardOrder withinFixedPeriod coveredAppropriation : Prop) : Prop :=
  boardOrder ∧ withinFixedPeriod ∧ coveredAppropriation

/-- A-6.01, s. 54. -/
def staffAppropriationTransferRequired
    (staffOrPositionTransferred recipientDepartmentOrBudgetBody : Prop) : Prop :=
  staffOrPositionTransferred ∧ recipientDepartmentOrBudgetBody

/-- A-6.01, s. 55. -/
def serviceAppropriationTransferAllowed
    (serviceBetweenCoveredEntities boardCaseAndConditionsMet : Prop) : Prop :=
  serviceBetweenCoveredEntities ∧ boardCaseAndConditionsMet

/-- A-6.01, s. 56. -/
def balanceLapses (unspentAfterFiscalCharges statutoryException : Prop) : Prop :=
  unspentAfterFiscalCharges ∧ ¬ statutoryException

/-- A-6.01, s. 57. -/
def authorizedGrantUseReportRequired (authorizationRequired authorizationExempts : Prop) : Prop :=
  authorizationRequired ∧ ¬ authorizationExempts

/-- A-6.01, s. 67. -/
def treasuryBoardContinuation (existedImmediatelyBeforeAct : Prop) : Prop :=
  existedImmediatelyBeforeAct

/-- A-6.01, s. 68. -/
def treasuryBoardComposition
    (ministersBesidesChair : Nat) (chairIncluded allGovernmentDesignated : Prop) : Prop :=
  ministersBesidesChair = 4 ∧ chairIncluded ∧ allGovernmentDesignated

/-- A-6.01, s. 69. -/
def treasuryBoardQuorum (present : Nat) : Prop :=
  3 ≤ present

/-- A-6.01, s. 70. -/
def treasuryBoardAuthoritySource (conferredByAct conferredByGovernment : Prop) : Prop :=
  conferredByAct ∨ conferredByGovernment

/-- A-6.01, s. 71. -/
def adviceRequired (resourceUse strategicPlanImpact otherProject governmentRequests : Prop) : Prop :=
  resourceUse ∨ strategicPlanImpact ∨ (otherProject ∧ governmentRequests)

/-- A-6.01, s. 72. -/
def managementGuidelinesAvailable (resourcePractice specificObjective : Prop) : Prop :=
  resourcePractice ∨ specificObjective

/-- A-6.01, s. 72.1. -/
def integrityPolicyPower (appliesToAdministration considersStatutoryStandards : Prop) : Prop :=
  appliesToAdministration ∧ considersStatutoryStandards

/-- A-6.01, s. 73. -/
def accountingPoliciesMandatoryFor (department budgetFundedBody : Prop) : Prop :=
  department ∨ budgetFundedBody

/-- A-6.01, s. 73.1. -/
def serviceDesignationValid (coveredService governmentApproved adjudicativeBody : Prop) : Prop :=
  coveredService ∧ governmentApproved ∧ ¬ adjudicativeBody

/-- A-6.01, s. 73.2. -/
def publicOfficerJoinsDesignatedPersonnel
    (officerExercisesAssignedFunction decisionProvidesMembership : Prop) : Prop :=
  officerExercisesAssignedFunction ∧ decisionProvidesMembership

/-- A-6.01, s. 74. -/
def managementDirectiveBinding
    (governmentImport governmentApproved fixedDateReached concernedEntity : Prop) : Prop :=
  governmentImport ∧ governmentApproved ∧ fixedDateReached ∧ concernedEntity

/-- A-6.01, s. 74.1. -/
def reductionMethodBinding (approved qualifiedFundResponsiblePersonOrBody : Prop) : Prop :=
  approved ∧ qualifiedFundResponsiblePersonOrBody

/-- A-6.01, s. 74.2. -/
def reductionMethodReportRequired (bodyBoundUnder741 : Prop) : Prop :=
  bodyBoundUnder741

/-- A-6.01, s. 74.3. -/
def reductionMethodRequiresAuthorization
    (bodySubjectToMethod methodRequiresAuthorizationForAct : Prop) : Prop :=
  bodySubjectToMethod ∧ methodRequiresAuthorizationForAct

/-- A-6.01, s. 75. -/
def controlMechanismAvailable (warrantedByCircumstances checksComplianceOrObjectives : Prop) : Prop :=
  warrantedByCircumstances ∧ checksComplianceOrObjectives

/-- A-6.01, s. 76. -/
def chairCoreDutiesSatisfied (presides ensuresImplementation : Prop) : Prop :=
  presides ∧ ensuresImplementation

/-- A-6.01, s. 77. -/
def chairEstimatesDutySatisfied
    (analysesPerformed budgetConsistencyEnsuredWithFinance : Prop) : Prop :=
  analysesPerformed ∧ budgetConsistencyEnsuredWithFinance

/-- A-6.01, s. 77.1. -/
def procurementDirectiveDutySatisfied
    (directivesEstablished implementationOverseen regionalImpactConsidered respectsIntergovernmentalAgreements : Prop) : Prop :=
  directivesEstablished ∧
    implementationOverseen ∧ regionalImpactConsidered ∧ respectsIntergovernmentalAgreements

end QuebecLaw.PublicAdministration.Provisions047To092
