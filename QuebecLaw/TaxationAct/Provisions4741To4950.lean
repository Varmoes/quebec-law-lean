import Std.Internal.Rat

namespace QuebecLaw.TaxationAct.Provisions4741To4950

open Std.Internal (Rat)

/-- Verify the applicable edition and the provision’s application to the facts. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 965.29. Captures incorporation of full-voting-rights common share definition. -/
def fullVotingCommonShareMeaning (c : Context) (shareQualifiesUnderQuebecBusinessInvestmentCompaniesAct : Prop) : Prop :=
  c.sectionApplies "965.29" ∧
    (shareQualifiesUnderQuebecBusinessInvestmentCompaniesAct)

/-- Section 965.30. Captures positive excess of preceding five years’ adjusted interest over attributable deductions. -/
def unusedQualifiedInvestmentDeduction (c : Context) (verifiedFiveYearAdjustedInterest verifiedFiveYearPriorDeductions unusedDeduction : Rat) : Prop :=
  c.sectionApplies "965.30" ∧
    (verifiedFiveYearPriorDeductions < verifiedFiveYearAdjustedInterest ∧ unusedDeduction = verifiedFiveYearAdjustedInterest - verifiedFiveYearPriorDeductions)

/-- Section 965.31.1. Captures paragraph a’s 100% branch for pre-May 2, 1986 qualified investments. -/
def qualifiedInvestmentPreMay1986 (c : Context) (qualifiedInvestment : Prop) (investmentDate : Nat) (interest adjustedInterest : Rat) : Prop :=
  c.sectionApplies "965.31.1" ∧
    (qualifiedInvestment ∧ investmentDate < 19860502 ∧ adjustedInterest = interest)

/-- Section 965.31.2. Captures financial commitment difference on independently verified amounts. -/
def shareholderFinancialCommitment (c : Context) (smallerOfPaidUpCapitalAndAdjustedShareCost loansAndAdvances surplusShare heldInvestmentInterest rawCommitment : Rat) : Prop :=
  c.sectionApplies "965.31.2" ∧
    (rawCommitment = smallerOfPaidUpCapitalAndAdjustedShareCost + loansAndAdvances + surplusShare - heldInvestmentInterest)

/-- Section 965.31.3. Captures deemed successor acquisition cost under paragraph a. -/
def successionShareCost (c : Context) (inheritedQuebecBusinessInvestmentShare : Prop) (deceasedCostExcludingSpecifiedCosts successorCost : Rat) : Prop :=
  c.sectionApplies "965.31.3" ∧
    (inheritedQuebecBusinessInvestmentShare ∧ successorCost = deceasedCostExcludingSpecifiedCosts)

/-- Section 965.31.4. Captures annuitant replacing the plan trust as deemed owner for this Title. -/
def selfDirectedPlanShareholderDeeming (c : Context) (selfDirectedRrspOrRrifTrustActuallyOwnsFullVotingCommonShare annuitantVerified : Prop) : Prop :=
  c.sectionApplies "965.31.4" ∧
    (selfDirectedRrspOrRrifTrustActuallyOwnsFullVotingCommonShare ∧ annuitantVerified)

/-- Section 965.31.5. Captures AMF and time gates and lesser of expense and 15% proceeds ceilings. -/
def qualifiedIssueRenunciationCap (c : Context) (qualifyingAmfFiling : Prop) (finalReceiptOrExemptionDate : Nat) (verifiedIssueExpenses verifiedIssueProceeds renunciation : Rat) : Prop :=
  c.sectionApplies "965.31.5" ∧
    (qualifyingAmfFiling ∧ 19910502 < finalReceiptOrExemptionDate ∧ renunciation ≤ verifiedIssueExpenses ∧ renunciation ≤ verifiedIssueProceeds * 15 / 100)

/-- Section 965.31.6. Captures cumulative qualification and exclusion gates for renounced expense. -/
def renouncedExpenseEligibility (c : Context) (deductibleUnderAdapted147 previouslyDeducted reimbursedOrExpected assistedOrExpected transferredReimbursementOrAssistanceRight : Prop) : Prop :=
  c.sectionApplies "965.31.6" ∧
    (deductibleUnderAdapted147 ∧ ¬ previouslyDeducted ∧ ¬ reimbursedOrExpected ∧ ¬ assistedOrExpected ∧ ¬ transferredReimbursementOrAssistanceRight)

/-- Section 965.32. Captures claim scope and separate 30% total income ceiling. -/
def investmentDeductionCeiling (c : Context) (individualIsTrust quebecResidentDecember31 : Prop) (currentAdjustedInterest unusedQualifiedDeduction totalIncome claimedDeduction : Rat) : Prop :=
  c.sectionApplies "965.32" ∧
    (¬ individualIsTrust ∧ quebecResidentDecember31 ∧ claimedDeduction ≤ currentAdjustedInterest + unusedQualifiedDeduction ∧ claimedDeduction * 100 ≤ totalIncome * 30)

/-- Section 965.34. Captures both required election return enclosures. -/
def investmentElectionReturnEnclosures (c : Context) (individualElected filedSection1000Return enclosedPrescribedFormAndInformationReturnCopies : Prop) : Prop :=
  c.sectionApplies "965.34" ∧
    (individualElected ∧ filedSection1000Return ∧ enclosedPrescribedFormAndInformationReturnCopies)

/-- Section 965.34.2. Captures deadline at end of following month using sequential month indices. -/
def renunciationPrescribedFilingMonth (c : Context) (renunciationUnder965315 filedPrescribedForm : Prop) (renunciationMonth filingMonth : Nat) : Prop :=
  c.sectionApplies "965.34.2" ∧
    (renunciationUnder965315 ∧ filedPrescribedForm ∧ filingMonth ≤ renunciationMonth + 1)

/-- Section 965.34.4. Captures excess renunciation reduction branch. -/
def excessRenunciationCorrection (c : Context) (renouncedAmount eligibleAmount correctedAmount : Rat) : Prop :=
  c.sectionApplies "965.34.4" ∧
    (eligibleAmount < renouncedAmount ∧ correctedAmount = eligibleAmount)

/-- Section 965.35. Captures incorporated qualified cooperative meaning. -/
def qualifiedCooperativeDefinitionScope (c : Context) (qualifiesUnderCooperativeInvestmentPlan : Prop) : Prop :=
  c.sectionApplies "965.35" ∧
    (qualifiesUnderCooperativeInvestmentPlan)

/-- Section 965.36. Captures 100% and 75% ordinary first-paragraph rates excluding financing and specified acquisition costs. -/
def baseHistoricalCooperativeAdjustedCost (c : Context) (qualifyingNonWorkerProgramSecurity : Prop) (acquiredOn : Nat) (netSecurityCost adjustedCost : Rat) : Prop :=
  c.sectionApplies "965.36" ∧
    (qualifyingNonWorkerProgramSecurity ∧ 19851231 < acquiredOn ∧ acquiredOn < 20050101 ∧ adjustedCost = (if acquiredOn < 20030613 then netSecurityCost else netSecurityCost * 75 / 100))

/-- Section 965.36.1. Captures 25-point and 18.75-point increases across qualifying acquisition windows. -/
def smallCooperativeRateIncrease (c : Context) (qualifyingSecurityIssuedByCertifiedCooperative : Prop) (acquiredOn : Nat) (percentagePointIncrease : Rat) : Prop :=
  c.sectionApplies "965.36.1" ∧
    (qualifyingSecurityIssuedByCertifiedCooperative ∧ 19910502 < acquiredOn ∧ acquiredOn < 20050101 ∧ percentagePointIncrease = (if acquiredOn < 20030613 then 25 else 75 / 4))

/-- Section 965.36.2. Captures deemed annuitant first purchaser and equal acquisition cost. -/
def selfDirectedRrspFirstPurchaserDeeming (c : Context) (selfDirectedRrspTrustFirstPurchaser qualifiedCooperativeInvestorAnnuitant : Prop) (trustCost deemedAnnuitantCost : Rat) : Prop :=
  c.sectionApplies "965.36.2" ∧
    (selfDirectedRrspTrustFirstPurchaser ∧ qualifiedCooperativeInvestorAnnuitant ∧ deemedAnnuitantCost = trustCost)

/-- Section 965.37. Captures six-year acquisition-period scope and unused-cost ceiling. -/
def cooperativeSecurityCarryForwardDeduction (c : Context) (individualIsTrust residentQuebecDecember31 acquiredDuringYearOrPrecedingFive : Prop) (adjustedCost priorDeductions claimedDeduction : Rat) : Prop :=
  c.sectionApplies "965.37" ∧
    (¬ individualIsTrust ∧ residentQuebecDecember31 ∧ acquiredDuringYearOrPrecedingFive ∧ claimedDeduction ≤ adjustedCost - priorDeductions)

/-- Section 965.37.1. Captures member deemed acquisition cost from agreed proportion. -/
def qualifiedPartnershipDeemedSecurityCost (c : Context) (qualifiedMemberAtFiscalPeriodEnd mainlyFarmingOrMainlyActiveInPartnership : Prop) (partnershipCost agreedFraction deemedMemberCost : Rat) : Prop :=
  c.sectionApplies "965.37.1" ∧
    (qualifiedMemberAtFiscalPeriodEnd ∧ mainlyFarmingOrMainlyActiveInPartnership ∧ deemedMemberCost = partnershipCost * agreedFraction)

/-- Section 965.38. Captures overriding 30% total income ceiling. -/
def cooperativeDeductionTotalIncomeCap (c : Context) (claimedDeduction totalIncome : Rat) : Prop :=
  c.sectionApplies "965.38" ∧
    (claimedDeduction * 100 ≤ totalIncome * 30)

/-- Section 965.39. Captures election return enclosures for ordinary or deemed cooperative investment. -/
def cooperativeElectionReturnEnclosures (c : Context) (individualElected filedSection1000Return enclosedPrescribedFormAndCooperativeInformationReturns : Prop) : Prop :=
  c.sectionApplies "965.39" ∧
    (individualElected ∧ filedSection1000Return ∧ enclosedPrescribedFormAndCooperativeInformationReturns)

/-- Section 965.39.1. Captures source of eligible member, cooperative, federation and security definitions. -/
def cooperativePlanDefinitions (c : Context) (verifiesCooperativeInvestmentPlanActSection2Status : Prop) : Prop :=
  c.sectionApplies "965.39.1" ∧
    (verifiesCooperativeInvestmentPlanActSection2Status)

/-- Section 965.39.2. Captures 125% before March 26, 2025 and 100% thereafter on verified net cost. -/
def adjustedSecurityCost2025Boundary (c : Context) (qualifyingSecurity : Prop) (acquiredOn : Nat) (netSecurityCost adjustedCost : Rat) : Prop :=
  c.sectionApplies "965.39.2" ∧
    (qualifyingSecurity ∧ adjustedCost = (if acquiredOn < 20250326 then netSecurityCost * 125 / 100 else netSecurityCost))

end QuebecLaw.TaxationAct.Provisions4741To4950
