import Std.Internal.Rat

namespace QuebecLaw.MiningTax.Provisions136To180
open Std.Internal (Rat mkRat)

private def lesserAmount (left right : Rat) : Rat :=
  if left ≤ right then left else right

/-- I-0.4, s. 29.3. -/
def indefiniteCessationProfitTax (verifiedApplicableVersion : Prop)
    (fiscalStart : Nat) (yearDeemedToEndUnderSection2Point1 : Prop) (grossOutput annualProfit tax : Rat) : Prop :=
  verifiedApplicableVersion ∧ (20131231 < fiscalStart ∧ yearDeemedToEndUnderSection2Point1 ∧ grossOutput = 0 ∧ tax = annualProfit * (16 / 100))

/-- I-0.4, s. 30. -/
def pre2014AnnualProfitDuties (verifiedApplicableVersion : Prop)
    (fiscalStart : Nat) (annualProfit taxRate duties : Rat) : Prop :=
  verifiedApplicableVersion ∧ (fiscalStart < 20140101 ∧ duties = annualProfit * taxRate)

/-- I-0.4, s. 30.1. -/
def minimumMiningTax (verifiedApplicableVersion : Prop)
    (fiscalStart : Nat) (aggregateMineMouthValue reducedRateAmount tax : Rat) : Prop :=
  verifiedApplicableVersion ∧ (20131231 < fiscalStart ∧ 0 ≤ aggregateMineMouthValue ∧ 0 ≤ reducedRateAmount ∧ tax = lesserAmount aggregateMineMouthValue reducedRateAmount * (1 / 100) + (if reducedRateAmount < aggregateMineMouthValue then aggregateMineMouthValue - reducedRateAmount else 0) * (4 / 100))

/-- I-0.4, s. 30.2. -/
def independentOperatorReducedRateAmount (verifiedApplicableVersion : Prop)
    (associatedGroupMember : Prop) (amountDollars : Rat) : Prop :=
  verifiedApplicableVersion ∧ (¬ associatedGroupMember ∧ amountDollars = 80000000)

/-- I-0.4, s. 30.3. -/
def ministerialGroupAttributionGate (verifiedApplicableVersion : Prop)
    (associatedGroupMember writtenAssessmentNotice agreementUnfiledAfterThirtyDays : Prop) (aggregateAllocatedDollars : Rat) : Prop :=
  verifiedApplicableVersion ∧ (associatedGroupMember ∧ writtenAssessmentNotice ∧ agreementUnfiledAfterThirtyDays ∧ aggregateAllocatedDollars = 80000000)

/-- I-0.4, s. 30.4. -/
def shortYearReducedRateAmount (verifiedApplicableVersion : Prop)
    (fewerThanTwelveMonths : Prop) (fiscalDays : Nat) (baseAmount adjustedAmount : Rat) : Prop :=
  verifiedApplicableVersion ∧ (fewerThanTwelveMonths ∧ adjustedAmount = baseAmount * (mkRat (Int.ofNat fiscalDays) 365))

/-- I-0.4, s. 31.3. -/
def miningTaxCreditDeduction (verifiedApplicableVersion : Prop)
    (fiscalStart : Nat) (annualProfitTax minimumTax cumulativeBalance deduction : Rat) : Prop :=
  verifiedApplicableVersion ∧ (20131231 < fiscalStart ∧ minimumTax ≤ annualProfitTax ∧ 0 ≤ cumulativeBalance ∧ deduction = lesserAmount (annualProfitTax - minimumTax) cumulativeBalance)

/-- I-0.4, s. 32. -/
def annualLossCreditClaimTiming (verifiedApplicableVersion : Prop)
    (sustainedAnnualLoss filedClaimBySection36Deadline : Prop) : Prop :=
  verifiedApplicableVersion ∧ (sustainedAnnualLoss ∧ filedClaimBySection36Deadline)

/-- I-0.4, s. 32.0.1. -/
def adjustedAnnualLoss2014Onward (verifiedApplicableVersion : Prop)
    (fiscalStart : Nat) (loss qualifyingAllowance adjustedLoss : Rat) : Prop :=
  verifiedApplicableVersion ∧ (20131231 < fiscalStart ∧ 0 ≤ loss ∧ 0 ≤ qualifyingAllowance ∧ adjustedLoss = loss - lesserAmount qualifyingAllowance (loss * (75 / 100)))

/-- I-0.4, s. 35.2. -/
def amalgamationFiscalYearBoundary (verifiedApplicableVersion : Prop)
    (coveredAmalgamation predecessorEndsImmediatelyBefore newEntityStartsAtAmalgamation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredAmalgamation → predecessorEndsImmediatelyBefore ∧ newEntityStartsAtAmalgamation)

/-- I-0.4, s. 35.3. -/
def amalgamationCapitalCostContinuity (verifiedApplicableVersion : Prop)
    (coveredPredecessorProperty : Prop) (predecessorCost newEntityCost : Rat) : Prop :=
  verifiedApplicableVersion ∧ (coveredPredecessorProperty → newEntityCost = predecessorCost)

/-- I-0.4, s. 35.4. -/
def relatedAssetTransferDeemedProceeds (verifiedApplicableVersion : Prop)
    (ordinaryParagraphOneCase : Prop) (classUndepreciatedCost propertyOriginalCost totalClassCost deemedProceeds : Rat) : Prop :=
  verifiedApplicableVersion ∧ (ordinaryParagraphOneCase ∧ 0 < totalClassCost ∧ deemedProceeds = classUndepreciatedCost * (propertyOriginalCost / totalClassCost))

/-- I-0.4, s. 35.5. -/
def dividendInKindFairMarketTreatment (verifiedApplicableVersion : Prop)
    (coveredDividendSubjectToSection35Point4 payerIsOperator : Prop) (fairMarketValue recipientCost payerProceeds : Rat) : Prop :=
  verifiedApplicableVersion ∧ (coveredDividendSubjectToSection35Point4 → recipientCost = fairMarketValue ∧ (payerIsOperator → payerProceeds = fairMarketValue))

/-- I-0.4, s. 35.6. -/
def associatedMineralsDeemingGate (verifiedApplicableVersion : Prop)
    (coveredTransferToAssociatedEntity miningWorkIfEntityHadExtracted ministerConsidersQualifyingTaxOrCreditPurpose : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredTransferToAssociatedEntity ∧ miningWorkIfEntityHadExtracted ∧ ministerConsidersQualifyingTaxOrCreditPurpose)

/-- I-0.4, s. 36. -/
def miningReturnFilingDuty (verifiedApplicableVersion : Prop)
    (coveredOperator filedConformingReturnWithinSixMonths attachedRequiredStatements attachedReconciliation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredOperator → filedConformingReturnWithinSixMonths ∧ attachedRequiredStatements ∧ attachedReconciliation)

/-- I-0.4, s. 36.1. -/
def formalNoticeReturnDuty (verifiedApplicableVersion : Prop)
    (formalNoticeReceived returnSentAsPrescribedWithinNoticeTime : Prop) : Prop :=
  verifiedApplicableVersion ∧ (formalNoticeReceived → returnSentAsPrescribedWithinNoticeTime)

/-- I-0.4, s. 37. -/
def administratorReturnDuty (verifiedApplicableVersion : Prop)
    (controlsOrAdministersOperator operatorReturnMissing filedReturnForMissingYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (controlsOrAdministersOperator ∧ operatorReturnMissing → filedReturnForMissingYear)

/-- I-0.4, s. 38. -/
def returnDutyEstimate (verifiedApplicableVersion : Prop)
    (mustFileReturn includesDutiesEstimate : Prop) : Prop :=
  verifiedApplicableVersion ∧ (mustFileReturn → includesDutiesEstimate)

/-- I-0.4, s. 39. -/
def assessmentExaminationDuty (verifiedApplicableVersion : Prop)
    (annualOperatorReturnReceived examinedWithDispatch determinesDutiesInterestPenaltiesAndLossCredit : Prop) : Prop :=
  verifiedApplicableVersion ∧ (annualOperatorReturnReceived → examinedWithDispatch ∧ determinesDutiesInterestPenaltiesAndLossCredit)

/-- I-0.4, s. 40. -/
def assessmentNoticeDuty (verifiedApplicableVersion : Prop)
    (returnExamined assessmentNoticeSentToOperatorOrFiler : Prop) : Prop :=
  verifiedApplicableVersion ∧ (returnExamined → assessmentNoticeSentToOperatorOrFiler)

/-- I-0.4, s. 42. -/
def originalMiningAssessmentPower (verifiedApplicableVersion : Prop)
    (assessmentOfDutiesInterestOrPenalties noDutyNoticeToOperatorWhoFiled : Prop) : Prop :=
  verifiedApplicableVersion ∧ (assessmentOfDutiesInterestOrPenalties ∨ noDutyNoticeToOperatorWhoFiled)

/-- I-0.4, s. 43. -/
def miningReassessmentGate (verifiedApplicableVersion : Prop)
    (qualifyingMisrepresentationOrFraud prescribedWaiver withinFourYearsOfLaterAssessmentNoticeOrFiling : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingMisrepresentationOrFraud ∨ prescribedWaiver ∨ withinFourYearsOfLaterAssessmentNoticeOrFiling)

/-- I-0.4, s. 43.0.1. -/
def legacyOrebodyCreditReassessmentGate (verifiedApplicableVersion : Prop)
    (priorAdvanceUnderFormerSection32Point3 qualifyingMisrepresentationOrFraud qualifyingWaiver withinFourYearsOfCreditStatement : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((priorAdvanceUnderFormerSection32Point3 ∧ (qualifyingMisrepresentationOrFraud ∨ qualifyingWaiver)) ∨ withinFourYearsOfCreditStatement)

/-- I-0.4, s. 43.0.2. -/
def miningReassessmentClockSuspensionGate (verifiedApplicableVersion : Prop)
    (returnFiled formalDemandConcernsSameYear qualifyingSection39Notification : Prop) : Prop :=
  verifiedApplicableVersion ∧ (returnFiled ∧ formalDemandConcernsSameYear ∧ qualifyingSection39Notification)

/-- I-0.4, s. 46. -/
def miningInstalmentExemption (verifiedApplicableVersion : Prop)
    (yearDuties firstProvisionalAccount : Rat) : Prop :=
  verifiedApplicableVersion ∧ (yearDuties ≤ 3000 ∨ firstProvisionalAccount ≤ 3000)

end QuebecLaw.MiningTax.Provisions136To180
