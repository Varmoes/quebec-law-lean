namespace QuebecLaw.Insurers.SegregatedFundStatementsOriginal

/-- Original A-32.1, r. 1.2, s. 1. Contract scope, including qualifying life-policy dividend terms. -/
def regulationApplies (authorizedInsurer qualifyingVariableContract qualifyingDividendAllocation : Prop) :
    Prop :=
  authorizedInsurer ∧ (qualifyingVariableContract ∨ qualifyingDividendAllocation)

/-- Original s. 2. Annual statement content, form and timing. -/
def annualStatementComplies (sentToHolder withinFourMonths requiredContent
    clearReadableSpecific highlighted notMisleadingOrConfusing : Prop) : Prop :=
  sentToHolder ∧ withinFourMonths ∧ requiredContent ∧ clearReadableSpecific ∧
    highlighted ∧ notMisleadingOrConfusing

/-- Original s. 3. Grounds for a discretionary administrative penalty. -/
def penaltyGrounds (authorizedInsurer absenceOrLateDelivery requiredInformationMissing
    inaccurateInformation : Prop) : Prop :=
  authorizedInsurer ∧ (absenceOrLateDelivery ∨ requiredInformationMissing ∨ inaccurateInformation)

/-- Original s. 3. Stated penalty by person class, in dollars. -/
def penaltyDollars (naturalPerson : Bool) : Nat :=
  if naturalPerson then 250 else 1000

/-- The four classes of information eligible for the original s. 4 dispensation. -/
inductive TransitionalMetric where
  | lifetimeInvestmentsAndWithdrawals
  | lifetimeNonCashFlowValueChange
  | lifetimeDollarWeightedReturn
  | threeFiveOrTenYearDollarWeightedReturn
  deriving DecidableEq

/-- Original s. 4. Whether a post- or pre-commencement transfer has the required data history. -/
def qualifyingDataHistory (priorSystemOptimization priorAcquisition
    priorPartialOrNetTransfer laterAcquisition laterPartialOrNetOnlyBecauseOfPriorEvent : Prop) :
    Prop :=
  ((priorSystemOptimization ∨ priorAcquisition) ∧ priorPartialOrNetTransfer) ∨
    (laterAcquisition ∧ laterPartialOrNetOnlyBecauseOfPriorEvent)

/-- Original s. 4. The omission dispensation still requires available replacement information and a notice. -/
def transitionalPresentationComplies (metric : TransitionalMetric)
    (replacementInformationIfAvailable : TransitionalMetric → Prop)
    (dataDifficultOrImpossible qualifyingHistory noticeOfOmissionAndReason : Prop) :
    Prop :=
  dataDifficultOrImpossible ∧ qualifyingHistory ∧ replacementInformationIfAvailable metric ∧
    noticeOfOmissionAndReason

/-- Original s. 5. Express commencement. -/
def originalCommencementYYYYMMDD : Nat :=
  20260101

/-- Original Schedule 1. Applicable guarantee phase content may be required for more than one phase. -/
structure StatementContent where
  general : Prop
  performance : Prop
  feesAndCharges : Prop
  eachFund : Prop
  maturityAndDeathBenefit : Prop
  accumulation : Prop
  withdrawal : Prop
  benefits : Prop

/-- Original Schedule 1. Core content and disclosure for every applicable withdrawal benefit phase. -/
def scheduleContentComplies (content : StatementContent)
    (accumulationApplies withdrawalApplies benefitsApply : Prop) : Prop :=
  content.general ∧ content.performance ∧ content.feesAndCharges ∧ content.eachFund ∧
    content.maturityAndDeathBenefit ∧
    (accumulationApplies → content.accumulation) ∧
    (withdrawalApplies → content.withdrawal) ∧
    (benefitsApply → content.benefits)

end QuebecLaw.Insurers.SegregatedFundStatementsOriginal
