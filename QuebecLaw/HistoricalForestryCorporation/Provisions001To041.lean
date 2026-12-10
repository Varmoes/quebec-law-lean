namespace QuebecLaw.HistoricalForestryCorporation.Provisions001To041

/-- Independently verify the version in force for the event and any saving. -/
structure HistoricalContext where
  sectionApplies : String → Prop

def corporationConstituted (c : HistoricalContext) (jointStockCompany : Prop) : Prop :=
  c.sectionApplies "1" ∧ jointStockCompany

def corporateSeatPermitted (c : HistoricalContext)
    (withinQuebecUrbanCommunity governmentApproved publishedNotice : Prop) : Prop :=
  c.sectionApplies "2" ∧ (withinQuebecUrbanCommunity ∨ (governmentApproved ∧ publishedNotice))

inductive CorporatePurpose
  | designatedPublicForestAndAssociatedResearch
  | identifiedForestAndLandProtectionOrImprovement
  | industryDevelopmentAndEmployment

def mayProvideAdviceOrServices (c : HistoricalContext) (_purpose : CorporatePurpose)
    (withinCompetence : Prop) : Prop :=
  c.sectionApplies "3" ∧ withinCompetence

def authorizedCapital (c : HistoricalContext) (dollars shares parValue : Nat) : Prop :=
  c.sectionApplies "4" ∧ dollars = 400000000 ∧ shares = 4000000 ∧ parValue = 100

def shareAllocation (c : HistoricalContext) (publicDomain allottedToFinanceMinister : Prop) : Prop :=
  c.sectionApplies "5" ∧ publicDomain ∧ allottedToFinanceMinister

/-- Section 6. The year is the starting calendar year of the fiscal year. -/
def mandatorySubscription (c : HistoricalContext) (year dollars shares : Nat)
    (consolidatedRevenueFund shareCertificateIssued : Prop) : Prop :=
  c.sectionApplies "6" ∧ consolidatedRevenueFund ∧ shareCertificateIssued ∧
    ((year = 1973 ∧ dollars = 5000000 ∧ shares = 50000) ∨
      (1974 ≤ year ∧ year ≤ 1980 ∧ dollars = 1250000 ∧ shares = 12500))

inductive Subscription
  | firstSpecialProject
  | secondSpecialProject
  | section71
  | section72
  | section73

/-- Sections 7 to 7.3. Total dollar and fully paid-up share amounts, before
    allocation to installments. -/
def subscriptionAmount : Subscription → Nat × Nat
  | .firstSpecialProject => (15000000, 150000)
  | .secondSpecialProject => (30000000, 300000)
  | .section71 => (66250000, 662500)
  | .section72 => (175000000, 1750000)
  | .section73 => (100000000, 1000000)

def subscriptionApplicable (c : HistoricalContext) (subscription : Subscription)
    (designatedProject beforeEnd1977To1978 beforeEnd1980To1981 : Prop) : Prop :=
  match subscription with
  | .firstSpecialProject => c.sectionApplies "7" ∧ designatedProject ∧ beforeEnd1977To1978
  | .secondSpecialProject => c.sectionApplies "7" ∧ designatedProject ∧ beforeEnd1980To1981
  | .section71 => c.sectionApplies "7.1"
  | .section72 => c.sectionApplies "7.2"
  | .section73 => c.sectionApplies "7.3"

def subscriptionAuthorized (c : HistoricalContext) (subscription : Subscription)
    (designatedProject beforeEnd1977To1978 beforeEnd1980To1981
     fromConsolidatedRevenueFund priorApprovalForEachPayment certificatesIssued : Prop) : Prop :=
  subscriptionApplicable c subscription designatedProject beforeEnd1977To1978 beforeEnd1980To1981 ∧
    fromConsolidatedRevenueFund ∧ priorApprovalForEachPayment ∧ certificatesIssued

def postReductionSubscription (c : HistoricalContext) (amount authorized paidUp : Nat)
    (reductionAndRepaymentUnderR221 fundApprovalAndConditions parSharesAndCertificates : Prop) : Prop :=
  c.sectionApplies "7.4" ∧ reductionAndRepaymentUnderR221 ∧ fundApprovalAndConditions ∧
    parSharesAndCertificates ∧ amount ≤ authorized - paidUp

def specialProjectSpendingPermitted (c : HistoricalContext)
    (section7Funds designatedProject : Prop) : Prop :=
  c.sectionApplies "8" ∧ section7Funds ∧ designatedProject

def paymentOrderTabledOnTime (c : HistoricalContext) (coveredPaymentOrder : Prop)
    (daysFromApplicableTrigger : Nat) : Prop :=
  c.sectionApplies "9" ∧ coveredPaymentOrder ∧ daysFromApplicableTrigger ≤ 15

def boardComposition (c : HistoricalContext) (presidentSits : Prop) (otherMembers : Nat) : Prop :=
  c.sectionApplies "10" ∧ presidentSits ∧ 6 ≤ otherMembers ∧ otherMembers ≤ 8

def governmentAppointment (c : HistoricalContext) (governmentAppointed : Prop) (termYears : Nat) :
    Prop :=
  c.sectionApplies "11" ∧ governmentAppointed ∧ termYears ≤ 5

def continuesAfterTerm (c : HistoricalContext) (termEnded replacedOrReappointed : Prop) : Prop :=
  c.sectionApplies "11" ∧ termEnded ∧ ¬ replacedOrReappointed

def chairAppointment (c : HistoricalContext) (governmentAppointed fromBoardMembers : Prop) :
    Prop :=
  c.sectionApplies "11.1" ∧ governmentAppointed ∧ fromBoardMembers

def temporaryReplacement (c : HistoricalContext)
    (absentOrUnable governmentAppointed : Prop) : Prop :=
  c.sectionApplies "11.2" ∧ absentOrUnable ∧ governmentAppointed

def boardRoleDuties (c : HistoricalContext)
    (presidentActsWithinPolicies chairDutiesMet chairAbsent viceChairSubstitutes : Prop) : Prop :=
  c.sectionApplies "11.3" ∧ presidentActsWithinPolicies ∧ chairDutiesMet ∧
    (chairAbsent → viceChairSubstitutes)

def directorPaymentsComply (c : HistoricalContext)
    (presidentTermsSetByGovernment otherDirectorPaid governmentAllowsPayment
     dutyExpensesIncurred expensesReimbursedUnderGovernmentConditions : Prop) : Prop :=
  c.sectionApplies "12" ∧ presidentTermsSetByGovernment ∧
    (otherDirectorPaid → governmentAllowsPayment) ∧
    (dutyExpensesIncurred → expensesReimbursedUnderGovernmentConditions)

def boardDomicileRequirement (c : HistoricalContext) (quebecMembers totalMembers : Nat) : Prop :=
  c.sectionApplies "13" ∧ 2 * totalMembers ≤ 3 * quebecMembers

def directorConflictHandled (c : HistoricalContext)
    (conflict disclosedInWriting abstains : Prop) : Prop :=
  c.sectionApplies "14" ∧ (conflict → disclosedInWriting ∧ abstains)

def officerConflictException (c : HistoricalContext)
    (interestBySuccessionOrGift promptlyRenouncedOrDisposed : Prop) : Prop :=
  c.sectionApplies "14" ∧ interestBySuccessionOrGift ∧ promptlyRenouncedOrDisposed

def qualifiesAsControlledEntity (company : Prop) (ownershipNumerator denominator : Nat) :
    Prop :=
  company ∨ (0 < denominator ∧ denominator < 2 * ownershipNumerator)

def transactionRequiresApproval (c : HistoricalContext)
    (coveredEntity statutoryTransactionBeyondLimitOrTerms internalTransaction : Prop) : Prop :=
  c.sectionApplies "17" ∧ coveredEntity ∧ statutoryTransactionBeyondLimitOrTerms ∧
    ¬ internalTransaction

def bylawEffective (c : HistoricalContext) (date approvedDate : Nat)
    (laterEffectiveDate : Option Nat) : Prop :=
  c.sectionApplies "17.1" ∧ approvedDate ≤ date ∧ laterEffectiveDate.getD approvedDate ≤ date

inductive AgreementPurpose
  | rawMaterialsAndStabilization
  | woodProcessingOrSales
  | forestAndLandProtectionOrImprovement
  | industryDevelopmentAndEmployment
  | sharingQuebecExpertise
  deriving DecidableEq

def mayMakeAgreement (c : HistoricalContext) (purpose : AgreementPurpose)
    (coveredEntity internalAgreement ministerApproved : Prop) : Prop :=
  c.sectionApplies "19" ∧ coveredEntity ∧
    (purpose = .sharingQuebecExpertise → internalAgreement ∨ ministerApproved)

def ministerialGuidelineBinds (c : HistoricalContext)
    (withinMinisterialAuthority governmentApproved : Prop) : Prop :=
  c.sectionApplies "19.1" ∧ withinMinisterialAuthority ∧ governmentApproved

def guidelineTabledOnTime (c : HistoricalContext) (statutoryGuideline : Prop)
    (daysFromApplicableTrigger : Nat) : Prop :=
  c.sectionApplies "19.1" ∧ statutoryGuideline ∧ daysFromApplicableTrigger ≤ 15

def dividendsComply (c : HistoricalContext) (fixedByGovernment : Prop) : Prop :=
  c.sectionApplies "20" ∧ fixedByGovernment

def guaranteeAuthorized (c : HistoricalContext)
    (coveredEntity governmentApprovalAndConditions : Prop) : Prop :=
  c.sectionApplies "22" ∧ coveredEntity ∧ governmentApprovalAndConditions

def advanceAuthorized (c : HistoricalContext)
    (coveredEntity necessaryForPowers governmentAuthorizationAndTerms : Prop) : Prop :=
  c.sectionApplies "22" ∧ coveredEntity ∧ necessaryForPowers ∧ governmentAuthorizationAndTerms

def fiscalYearEnd (c : HistoricalContext) (month day : Nat) : Prop :=
  c.sectionApplies "23" ∧ month = 3 ∧ day = 31

def budgetRequirementMet (c : HistoricalContext)
    (investmentAndOperatingBudgets submittedToFinanceMinisterBeforeYear : Prop) : Prop :=
  c.sectionApplies "24" ∧ investmentAndOperatingBudgets ∧ submittedToFinanceMinisterBeforeYear

def developmentPlanRequirementMet (c : HistoricalContext)
    (includesSubsidiaries requiredFormContentAndInterval submittedForApproval : Prop) : Prop :=
  c.sectionApplies "24.1" ∧
    includesSubsidiaries ∧ requiredFormContentAndInterval ∧ submittedForApproval

def annualReportRequirementMet (c : HistoricalContext) (monthDay : Nat)
    (previousYearReportToMinister requiredContent : Prop) : Prop :=
  c.sectionApplies "25" ∧ monthDay ≤ 731 ∧ previousYearReportToMinister ∧ requiredContent

def annualReportTabledOnTime (c : HistoricalContext)
    (laidWhileInSession laidWithinThirtyDaysOfNextSession : Prop) : Prop :=
  c.sectionApplies "25" ∧ (laidWhileInSession ∨ laidWithinThirtyDaysOfNextSession)

def auditRequired (c : HistoricalContext) (annualAudit governmentOrderedAudit : Prop) : Prop :=
  c.sectionApplies "26" ∧ (annualAudit ∨ governmentOrderedAudit)

def companiesActRuleExcluded (c : HistoricalContext) (sectionNumber : Nat) : Prop :=
  c.sectionApplies "27" ∧ 158 ≤ sectionNumber ∧ sectionNumber ≤ 162

def pensionActApplies (c : HistoricalContext) (regularEmployee : Prop) : Prop :=
  c.sectionApplies "27.1" ∧ regularEmployee

def implementationAssigned (c : HistoricalContext) (naturalResourcesMinister : Prop) : Prop :=
  c.sectionApplies "28" ∧ naturalResourcesMinister

end QuebecLaw.HistoricalForestryCorporation.Provisions001To041
