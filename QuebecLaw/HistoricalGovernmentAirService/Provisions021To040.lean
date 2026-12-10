/-! Partial models for F-3.2.2 archive positions 21–40. -/

namespace QuebecLaw.HistoricalGovernmentAirService.Provisions021To040

/-- Verify the historical edition separately from the repeal date and any saving. -/
def historicalApplicability (verifiedVersion : Prop) (eventDate : Nat)
    (verifiedSaving : Prop) : Prop :=
  verifiedVersion ∧ (eventDate < 20110701 ∨ verifiedSaving)


/-- Section 20. Fund fiscal year ends on March 31. -/
def isFiscalYearEnd (applies : Prop) (month day : Nat) : Prop :=
  applies ∧ (month = 3 ∧ day = 31)

/-- Section 21. Minister of Finance pays execution sums from the fund on consolidated revenue fund deficiency and final judgment against the State. -/
def judgmentPaymentOutOfFundRequired (applies : Prop) (revenueFundDeficiency finalJudgmentAgainstState sumsRequiredForExecution : Prop) : Prop :=
  applies ∧ (revenueFundDeficiency ∧ finalJudgmentAgainstState ∧ sumsRequiredForExecution)

/-- Section 21.1. Authorized sinking fund deposits and qualifying loan or contract obligations. -/
def sinkingFundDepositPermitted (applies : Prop) (responsibleMinister governmentAuthorization prescribedConditionsMet governmentAirServicePurpose sumsFromSpecialFund depositedWithFinanceMinister : Prop) : Prop :=
  applies ∧ (responsibleMinister ∧ governmentAuthorization ∧ prescribedConditionsMet ∧ governmentAirServicePurpose ∧ sumsFromSpecialFund ∧ depositedWithFinanceMinister)

/-- Section 21.1. Authorized sinking fund deposits and qualifying loan or contract obligations. -/
def sinkingFundPurposeCovered (applies : Prop) (repayableLoanPrincipalOrInterest dueOnAppointedMaturity financedContractObligation : Prop) : Prop :=
  applies ∧ ((repayableLoanPrincipalOrInterest ∧ dueOnAppointedMaturity) ∨ financedContractObligation)

/-- Section 21.2. Gate to specified fund transaction. -/
def fundManagementTransactionPermitted (applies : Prop) (responsibleMinister managesSection11Fund section16Transaction betweenSpecialAndRevenueFunds : Prop) : Prop :=
  applies ∧ (responsibleMinister ∧ managesSection11Fund ∧ section16Transaction ∧ betweenSpecialAndRevenueFunds)

/-- Section 21.3. Unused sinking fund sums paid into consolidated revenue fund at prescribed dates and extent. -/
def surplusTransferRequired (applies : Prop) (sinkingFundSurplus governmentSpecifiedDate governmentSpecifiedExtent : Prop) : Prop :=
  applies ∧ (sinkingFundSurplus ∧ governmentSpecifiedDate ∧ governmentSpecifiedExtent)

/-- Section 30. Government designates administering minister. -/
def ministerHoldsAdministrativeResponsibility (applies : Prop) (governmentDesignationApplies : Prop) : Prop :=
  applies ∧ (governmentDesignationApplies)

end QuebecLaw.HistoricalGovernmentAirService.Provisions021To040
