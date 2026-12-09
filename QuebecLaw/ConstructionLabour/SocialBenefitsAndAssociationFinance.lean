namespace QuebecLaw.ConstructionLabour.SocialBenefitsAndAssociationFinance

/-- Section 93. The decision concerns eligibility or the amount of a benefit. -/
def benefitReviewAvailable (believesWronged coveredBenefitDecision : Bool)
    (daysSinceReceipt : Nat) : Bool :=
  believesWronged && coveredBenefitDecision && daysSinceReceipt ≤ 60

def benefitReviewDecisionPeriodDays : Nat := 60

def noReviewDecisionThresholdDays : Nat := 90

def reviewedBenefitContestAvailable (coveredReviewDecision : Bool) (daysSinceReceipt : Nat) :
    Bool :=
  coveredReviewDecision && daysSinceReceipt ≤ 60

/-- The caller identifies the prescribed deadline appropriate to the missing
decision. The filing window begins when that deadline expires. -/
def missingBenefitDecisionApplicationAvailable (coveredInitialDecisionAbsent
    coveredReviewDecisionAbsentAfter90Days prescribedPeriodExpired : Bool)
    (daysSincePrescribedDeadline : Nat) : Bool :=
  (coveredInitialDecisionAbsent || coveredReviewDecisionAbsentAfter90Days) &&
    prescribedPeriodExpired && daysSincePrescribedDeadline ≤ 60

def tribunalBenefitDecisionFinal : Bool := true

/-- Section 93.1. Separate administration requires separate accounts and funds. -/
def associationAccountSeparationComplies (accountsDivided fundsKeptDistinct : Bool) : Bool :=
  accountsDivided && fundsKeptDistinct

def ministerialDisclosureComplies (sentStatements submittedPrescribedDeclaration : Bool) : Bool :=
  sentStatements && submittedPrescribedDeclaration

inductive AssuranceEngagement where
  | noEngagementByReceiptThreshold | review | audit
  deriving DecidableEq

/-- Section 93.1.1. The upper audit threshold is strict. The named confederations
must be audited independently of receipts. Amounts are annual dues in dollars. -/
def financialAssurance (namedConfederation : Bool) (unionDuesReceived : Nat) :
    AssuranceEngagement :=
  if namedConfederation || unionDuesReceived > 500000 then .audit
  else if unionDuesReceived ≥ 250000 then .review
  else .noEngagementByReceiptThreshold

def annualStatementsAvailableToMembers (requested copyProvidedFree accessibleFreeToAll : Bool) :
    Bool :=
  (!requested || copyProvidedFree) && accessibleFreeToAll

inductive FinancialReportSubject where
  | employeeDeductions | receiptsAndUpstreamRemittances | officerRemunerationAndBenefits
  | travelAndOtherExpenses | activitiesFinancedByOptionalAssessments | thresholdItemization
  | otherInformationUsefulToMembers

/-- Section 93.1.2. The required information is reported where applicable. -/
def financialReportSubjects : List FinancialReportSubject :=
  [.employeeDeductions, .receiptsAndUpstreamRemittances, .officerRemunerationAndBenefits,
    .travelAndOtherExpenses, .activitiesFinancedByOptionalAssessments, .thresholdItemization,
    .otherInformationUsefulToMembers]

inductive ReportingAssociation where
  | representativeOrAffiliatedEmployees | unionFederationOrConfederation

/-- Section 93.1.2(6). The thresholds exclude the categories already covered by
paragraphs 4 and 5. The amount must exceed the applicable threshold. -/
def expenseMustBeItemized (association : ReportingAssociation) (annualAssessmentReceipts
    expenseDollars : Nat) (alreadyReportedUnderParagraph4Or5 : Bool) : Bool :=
  let threshold := match association with
    | .representativeOrAffiliatedEmployees =>
      if annualAssessmentReceipts > 500000 then 10000 else 5000
    | .unionFederationOrConfederation => 25000
  !alreadyReportedUnderParagraph4Or5 && expenseDollars > threshold

/-- Section 93.1.3. The denominator is the number of members exercising their vote. -/
def memberVoteAuthorizesPublication (votesCast yesVotes : Nat) : Bool :=
  yesVotes ≤ votesCast && 2 * yesVotes > votesCast

def statementPublicationRequired (coveredLocalOrAffiliatedAssociation voteAuthorized : Bool) :
    Bool :=
  coveredLocalOrAffiliatedAssociation && voteAuthorized

/-- Sections 93.2 and 93.5. The fund is exclusively for qualifying pay loss. -/
def compensationFundPaymentRequired (employeeSufferedPayLoss regulatoryConditionsMet : Bool) :
    Bool :=
  employeeSufferedPayLoss && regulatoryConditionsMet

inductive FundReceipt where
  | employerContribution | recoveredInProceeding | interest | assetIncrease | other

/-- Sections 93.3 and 93.7. Proceeding recoveries are a compensation-fund source. -/
def compensationFundSource : FundReceipt → Bool
  | .other => false
  | _ => true

def trainingFundSource : FundReceipt → Bool
  | .recoveredInProceeding | .other => false
  | _ => true

def fundLoanRequired (assetsInsufficient : Bool) : Bool := assetsInsufficient

/-- Sections 93.4 and 93.8. Fund assets cannot discharge other Commission obligations. -/
def fundAdministrationComplies (keptRequiredSeparateBooks expensesPaidByFund
    assetsUsedForOtherCommissionObligations : Bool) : Bool :=
  keptRequiredSeparateBooks && expensesPaidByFund && !assetsUsedForOtherCommissionObligations

inductive ConstructionSector where
  | civilEngineeringAndRoads | institutionalAndCommercial | industrial | residential

inductive TrainingComponent where
  | multiSector | residential
  deriving DecidableEq

/-- Sections 93.6 and 93.7. Match the purpose of a receipt to the relevant component. -/
def trainingComponentForSector : ConstructionSector → TrainingComponent
  | .residential => .residential
  | _ => .multiSector

def trainingUsePermitted (promotesOrFinancesEmployeeDevelopment : Bool)
    (component : TrainingComponent) (sector : ConstructionSector) : Bool :=
  promotesOrFinancesEmployeeDevelopment && decide (component = trainingComponentForSector sector)

def commissionAdministersTrainingFund (section18_10_1Exception : Bool) : Bool :=
  !section18_10_1Exception

/-- Section 94. Freedom to choose and participate is subject to single membership. -/
def employeeMembershipLimitRespected (employeeAssociationMemberships : Nat) : Bool :=
  employeeAssociationMemberships ≤ 1

end QuebecLaw.ConstructionLabour.SocialBenefitsAndAssociationFinance
