namespace QuebecLaw.CreeNaskapiVillages.Provisions079To104

/-- §39, adapted §444. The usual general-tax collection rules apply. -/
def waterChargesUseGeneralTaxRules (coveredAdaptation waterOrMeterCharge : Prop) : Prop :=
  coveredAdaptation ∧ waterOrMeterCharge

/-- §39, adapted §452. Insufficient supply alone does not excuse the specified tax. -/
def insufficientWaterDoesNotExcusePayment
    (coveredAdaptation coveredWaterTax insufficientWaterOnlyGround : Prop) : Prop :=
  coveredAdaptation ∧ coveredWaterTax ∧ insufficientWaterOnlyGround

/-- §39, adapted §454. Classified bylaw approval and rate gates for a transfer. -/
def waterSupplyTransferGate
    (coveredAdaptation willingRecipient ratesWithinCouncilLimit properVote governmentApproval : Prop) :
    Prop :=
  coveredAdaptation ∧ willingRecipient ∧ ratesWithinCouncilLimit ∧ properVote ∧ governmentApproval

/-- §40, adapted §459(1)(a). Eligible subjects of lighting compensation. -/
def lightingCompensationSubjects : List String := ["light", "rental of meters", "supply of meters"]

/-- §41, adapted §460. General-tax collection rules for §458 and §459 amounts. -/
def lightingChargesUseGeneralTaxRules (coveredAdaptation coveredCharge : Prop) : Prop :=
  coveredAdaptation ∧ coveredCharge

/-- §41.1, adapted §470. Days of non-claim before the covered vehicle sale route. -/
def unclaimedVehicleWaitingDays (motorMissingOrRuinous : Bool) : Nat :=
  if motorMissingOrRuinous then 10 else 60

/-- §42, adapted §473(6). Approved equal annual payments for a covered grant. -/
def municipalInstitutionGrantInstalmentsComply
    (coveredAdaptation approvedByCommission equalAnnualInstalments : Prop) (years : Nat) : Prop :=
  coveredAdaptation ∧ approvedByCommission ∧ equalAnnualInstalments ∧ years ≤ 25

/-- §43, adapted §474. Classified vote and Government approval gate. -/
def coveredBylawApprovalGate (coveredAdaptation properVote approvedByGovernment : Prop) : Prop :=
  coveredAdaptation ∧ properVote ∧ approvedByGovernment

/-- §44, adapted §479(1). Ordinary July budget adoption and budget balance. -/
def annualBudgetBaselineComplies
    (coveredAdaptation adoptedByBylaw : Prop) (julyDay revenues expenditures : Nat) : Prop :=
  coveredAdaptation ∧ adoptedByBylaw ∧ 1 ≤ julyDay ∧ julyDay ≤ 31 ∧ expenditures ≤ revenues

/-- §44, adapted §517. Default tax interest rate in percent per year. -/
def defaultTaxInterestPercent : Nat := 5

/-- §44, adapted §517. Ceiling on the early-payment discount under a resolution. -/
def earlyPaymentDiscountRateComplies (ratePercent : Nat) : Prop := ratePercent ≤ 5

/-- §45, adapted §525. Percentage ceilings on annual stock and rental value
taxes, respectively. -/
def annualMunicipalTaxCeilingsPercent : Nat × Nat := (1, 8)

/-- §46, adapted §534. Effective subrogation through consent and treasurer's receipt. -/
def thirdPartyTaxSubrogationEffective
    (coveredAdaptation qualifyingThirdPartyPayment debtorConsented receiptIdentifiesPayment : Prop) :
    Prop :=
  coveredAdaptation ∧ qualifyingThirdPartyPayment ∧ debtorConsented ∧ receiptIdentifiesPayment

/-- §46, adapted §535. Recovery in full from a member for a partnership business tax. -/
def partnershipTaxRecoverableFromMember
    (coveredAdaptation partnershipBusinessTax partnershipMember : Prop) : Prop :=
  coveredAdaptation ∧ partnershipBusinessTax ∧ partnershipMember

/-- §46, adapted §580. Prior Commission approval and covered borrowing object. -/
def municipalBorrowingAvailable
    (coveredAdaptation objectWithinAuthority bylawPreviouslyApproved conditionsComplied : Prop) :
    Prop :=
  coveredAdaptation ∧ objectWithinAuthority ∧ bylawPreviouslyApproved ∧ conditionsComplied

/-- §46, adapted §605. Expropriation cannot extend to land within the municipality. -/
def municipalExpropriationAvailable
    (coveredAdaptation municipalPurpose proceduresComplied lotWithinMunicipality : Prop) : Prop :=
  coveredAdaptation ∧ municipalPurpose ∧ proceduresComplied ∧ ¬ lotWithinMunicipality

/-- §47, adapted §610(8). Classified conditions for council member liability. -/
def noTenderPersonalLiabilityAvailable
    (coveredAdaptation knowinglyAuthorizedOrProcured publicTenderRequired omittedTender harm : Prop) :
    Prop :=
  coveredAdaptation ∧ knowinglyAuthorizedOrProcured ∧ publicTenderRequired ∧ omittedTender ∧ harm

/-- §48.1, adapted §611. Municipal standing to institute a covered penal proceeding. -/
def municipalityMayInstitutePenalProceeding (coveredAdaptation coveredOffence : Prop) : Prop :=
  coveredAdaptation ∧ coveredOffence

/-- §49, adapted §629. Insufficient available funds after a notified judgment
trigger the assessment route. -/
def municipalJudgmentAssessmentTrigger
    (coveredAdaptation judgmentNotified fundsInsufficient : Prop) : Prop :=
  coveredAdaptation ∧ judgmentNotified ∧ fundsInsufficient

end QuebecLaw.CreeNaskapiVillages.Provisions079To104
