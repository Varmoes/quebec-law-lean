namespace QuebecLaw.NorthernPlanFund.Provisions001To028

/-- F-3.2.1.1.1, s. 1. -/
def northernPlanTerritory (inQuebec northOfLatitude49 northOfRiverAndGulf : Prop) : Prop :=
  inQuebec ∧ northOfLatitude49 ∧ northOfRiverAndGulf

/-- F-3.2.1.1.1, s. 2. -/
def fundFinancingPurpose
    (societeAdministration qualifyingSocieteActivity qualifyingInvestissementQuebecMandate : Prop) : Prop :=
  societeAdministration ∨ qualifyingSocieteActivity ∨ qualifyingInvestissementQuebecMandate

/-- F-3.2.1.1.1, s. 3. -/
def fundReceiptCredited
    (revenueMinisterTransfer hydroQuebecPayment appropriationsTransfer financialAdministrationTransfer qualifyingContribution creditedRevenue : Prop) : Prop :=
  revenueMinisterTransfer ∨ hydroQuebecPayment ∨ appropriationsTransfer ∨ financialAdministrationTransfer ∨ qualifyingContribution ∨ creditedRevenue

/-- F-3.2.1.1.1, s. 4. -/
def annualTaxTransferCaps (individualIncome corporateIncome utilityTax : Nat) : Prop :=
  individualIncome ≤ 75000000 ∧ corporateIncome ≤ 75000000 ∧ utilityTax ≤ 20000000

/-- F-3.2.1.1.1, s. 5. -/
def hydroQuebecPaymentTimely (daysAfterFiscalYear : Nat) : Prop :=
  daysAfterFiscalYear ≤ 30

/-- F-3.2.1.1.1, s. 6. -/
def paymentMayBeDebited (ministerPaysSociete : Prop) : Prop :=
  ministerPaysSociete

/-- F-3.2.1.1.1, s. 9. -/
def surplusTransferAuthorized
    (accumulatedFundSurplus dateDetermined amountWithinGovernmentExtent : Prop) : Prop :=
  accumulatedFundSurplus ∧ dateDetermined ∧ amountWithinGovernmentExtent

/-- F-3.2.1.1.1, s. 10. -/
def annualFundAuditSatisfied (booksAndAccountsAudited byAuditorGeneral : Prop) : Prop :=
  booksAndAccountsAudited ∧ byAuditorGeneral

/-- F-3.2.1.1.1, s. 17. -/
def initialTransitionalReadingApplies (calendarDate : Nat) : Prop :=
  20110613 ≤ calendarDate ∧ calendarDate ≤ 20120331

/-- F-3.2.1.1.1, s. 19. -/
def initialFundPaymentRequired (fiscalYearStart amount : Nat) : Prop :=
  fiscalYearStart = 2011 ∧ amount = 19000000

/-- F-3.2.1.1.1, s. 20. -/
def taxTransferOrderYearAllowed (fiscalYearStart : Nat) : Prop :=
  2012 ≤ fiscalYearStart

/-- F-3.2.1.1.1, s. 21. -/
def northernPlanFundAdministrator (isMinisterOfFinance : Prop) : Prop :=
  isMinisterOfFinance

end QuebecLaw.NorthernPlanFund.Provisions001To028
