namespace QuebecLaw.Obligations

structure Article1581PropertyCondition where
  perishable : Bool
  likelyToDepreciateRapidly : Bool
  expensiveToPreserve : Bool
  deriving Repr

/-- Preservation includes storage or custody entrusted to a third person. -/
def article1581MayTakePreservationMeasure (creditorInDefaultOfReceivingPayment
    measureNecessaryOrUsefulForPreservation : Bool) : Bool :=
  creditorInDefaultOfReceivingPayment && measureNecessaryOrUsefulForPreservation

def article1581MaySellAndDepositProceeds (creditorInDefaultOfReceivingPayment : Bool)
    (property : Article1581PropertyCondition) : Bool :=
  creditorInDefaultOfReceivingPayment &&
    (property.perishable || property.likelyToDepreciateRapidly || property.expensiveToPreserve)

inductive Article1582ExpenseOrRisk where
  | preservationExpense (reasonable : Bool)
  | saleExpense
  | expenseOfDepositingProceeds
  | riskOfLossBySuperiorForce
  deriving Repr, DecidableEq

def article1582CreditorBears (creditorInDefaultOfReceivingPayment : Bool)
    (expenseOrRisk : Article1582ExpenseOrRisk) : Bool :=
  creditorInDefaultOfReceivingPayment &&
    match expenseOrRisk with
    | .preservationExpense reasonable => reasonable
    | .saleExpense | .expenseOfDepositingProceeds | .riskOfLossBySuperiorForce => true

inductive Article1583DepositGround where
  | creditorRefusesMoneyOrSecurities
  | claimDisputedBetweenSeveralPersons
  | paymentPreventedByMissingCreditorAtPaymentPlace
  | otherPermittedGround
  | noEstablishedGround
  deriving Repr, DecidableEq

inductive Article1583DepositRoute where
  | generalDepositOfficeForQuebec
  | trustCompany (authorizedUnderApplicableAct : Bool)
  | duringProceedings (conformsToCivilProcedure : Bool)
  deriving Repr, DecidableEq

/-- Checks a classified deposit of the money or securities owed by the debtor. -/
def article1583DepositMeetsRequirements (moneyOrSecuritiesOwedByDebtor : Bool)
    (ground : Article1583DepositGround) (route : Article1583DepositRoute) : Bool :=
  let routeConforms := match route with
    | .generalDepositOfficeForQuebec => true
    | .trustCompany authorized => authorized
    | .duringProceedings conforms => conforms
  moneyOrSecuritiesOwedByDebtor && (ground != .noEstablishedGround) && routeConforms

inductive Article1584Proceedings where
  | outsideProceedings
  | duringProceedings (courtAuthorizedWithdrawal : Bool)
  deriving Repr, DecidableEq

inductive Article1584WithdrawalEffect where
  | withdrawalWithoutReleasingCoDebtorsOrSureties
  | unavailableUnderArticle1584
  deriving Repr, DecidableEq

/-- General pre-acceptance withdrawal rule, subject to the rule for a court-validated deposit. -/
def article1584WithdrawalEffect (creditorAcceptedDeposit : Bool)
    (proceedings : Article1584Proceedings) : Article1584WithdrawalEffect :=
  let procedureAllows := match proceedings with
    | .outsideProceedings => true
    | .duringProceedings authorized => authorized
  if !creditorAcceptedDeposit && procedureAllows then
    .withdrawalWithoutReleasingCoDebtorsOrSureties
  else
    .unavailableUnderArticle1584

inductive Article1585WithdrawalEffect where
  | permittedSubjectToThirdPersonRightsAndCoDebtorAndSuretyRelease
  | unavailableWithoutCreditorConsent
  | outsideCourtValidatedDepositRule
  deriving Repr, DecidableEq

/-- Special rule under article 1585. Any separate procedural requirements must be assessed. -/
def article1585WithdrawalEffect (courtDeclaredDepositValid creditorConsented : Bool) :
    Article1585WithdrawalEffect :=
  if !courtDeclaredDepositValid then .outsideCourtValidatedDepositRule
  else if creditorConsented then
    .permittedSubjectToThirdPersonRightsAndCoDebtorAndSuretyRelease
  else
    .unavailableWithoutCreditorConsent

/-- This release is for future interest or income, rather than the principal obligation. -/
def article1586ReleasedFromFutureInterestOrIncome (depositCompliesWithPrecedingRules : Bool) :
    Bool :=
  depositCompliesWithPrecedingRules

inductive Article1587InterestRecipient where
  | debtor
  | creditor
  deriving Repr, DecidableEq

/-- Allocates interest or income from the deposit based on acceptance at the time it accrued. -/
def article1587InterestRecipient (depositSeeksCreditorCorrelativePerformance
    acceptedByCreditorWhenInterestAccrued : Bool) : Article1587InterestRecipient :=
  if depositSeeksCreditorCorrelativePerformance && !acceptedByCreditorWhenInterestAccrued then
    .debtor
  else
    .creditor

inductive Article1588PaymentDate where
  | dateOfTender
  | dateOfEquivalentNotice
  deriving Repr, DecidableEq

def article1588EquivalentPaymentDate (originalDate : Article1588PaymentDate)
    (acceptedByCreditor declaredValidByCourt continuallyWillingToPaySinceDate : Bool) :
    Option Article1588PaymentDate :=
  if (acceptedByCreditor || declaredValidByCourt) && continuallyWillingToPaySinceDate then
    some originalDate
  else
    none

def article1589CreditorBearsTenderAndDepositExpenses (tenderAcceptedOrDeclaredValid
    depositAcceptedOrDeclaredValid : Bool) : Bool :=
  tenderAcceptedOrDeclaredValid && depositAcceptedOrDeclaredValid

structure Article1590PerformanceFacts where
  fullPerformance : Bool
  properPerformance : Bool
  performedWithoutDelay : Bool
  deriving Repr

def Article1590PerformanceFacts.meetsCreditorEntitlement (facts : Article1590PerformanceFacts) :
    Bool :=
  facts.fullPerformance && facts.properPerformance && facts.performedWithoutDelay

structure Article1590DefaultFacts where
  failedToPerform : Bool
  failureJustified : Bool
  debtorInDefault : Bool
  contractualObligation : Bool
  deriving Repr

inductive Article1590EnforcementOption where
  | specificPerformance
  | contractualResolutionResiliationOrReduction
  | otherLegallyProvidedMeasure
  deriving Repr, DecidableEq

/--
Checks the general default gate for the enforcement options. The article
preserves the separate right to performance by equivalence and other rules
may constrain each option.
-/
def Article1590DefaultFacts.maySeek (facts : Article1590DefaultFacts)
    (option : Article1590EnforcementOption) : Bool :=
  let compatible := match option with
    | .contractualResolutionResiliationOrReduction => facts.contractualObligation
    | .specificPerformance | .otherLegallyProvidedMeasure => true
  facts.failedToPerform && !facts.failureJustified && facts.debtorInDefault && compatible

structure Article1591NonperformanceFacts where
  synallagmaticContractObligationsExigible : Bool
  otherPartySubstantiallyFailedToPerform : Bool
  otherPartyFailedToOfferPerformance : Bool
  withholdingProportionate : Bool
  mustPerformFirstByLawAgreementOrUsage : Bool
  deriving Repr

def Article1591NonperformanceFacts.mayWithholdCorrelativePerformance
    (facts : Article1591NonperformanceFacts) : Bool :=
  facts.synallagmaticContractObligationsExigible &&
    (facts.otherPartySubstantiallyFailedToPerform || facts.otherPartyFailedToOfferPerformance) &&
    facts.withholdingProportionate && !facts.mustPerformFirstByLawAgreementOrUsage

theorem Article1591NonperformanceFacts.mayWithholdCorrelativePerformance_iff
    (facts : Article1591NonperformanceFacts) :
    facts.mayWithholdCorrelativePerformance = true ↔
      facts.synallagmaticContractObligationsExigible = true ∧
        (facts.otherPartySubstantiallyFailedToPerform = true ∨
          facts.otherPartyFailedToOfferPerformance = true) ∧
        facts.withholdingProportionate = true ∧ facts.mustPerformFirstByLawAgreementOrUsage = false :=
  by simp [mayWithholdCorrelativePerformance, and_assoc]

structure Article1592RetentionFacts where
  detainsCounterpartysPropertyWithConsent : Bool
  claimAgainstCounterpartyExigible : Bool
  claimCloselyRelatedToProperty : Bool
  claimPaidInFull : Bool
  deriving Repr

def Article1592RetentionFacts.mayRetain (facts : Article1592RetentionFacts) : Bool :=
  facts.detainsCounterpartysPropertyWithConsent && facts.claimAgainstCounterpartyExigible &&
    facts.claimCloselyRelatedToProperty && !facts.claimPaidInFull

end QuebecLaw.Obligations
