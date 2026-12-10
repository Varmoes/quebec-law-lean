import Std.Internal.Rat

namespace QuebecLaw.TaxationAct.Provisions4211To4230

open Std.Internal (Rat)

structure Context where
  sectionApplies : String → Prop

def debtPaymentDeemedReceivedBeforeDisposition (c : Context)
    (paymentUnderSpecifiedObligation receivedOnOrAfterDisposition proceedsOfDisposition : Prop) : Prop :=
  c.sectionApplies "851.22.13.2" ∧ paymentUnderSpecifiedObligation ∧
    receivedOnOrAfterDisposition ∧ ¬ proceedsOfDisposition

/-- Positive results are included in income and negative results represent a deduction. -/
def markToMarketDispositionIncome (c : Context)
    (financialInstitutionInYear disposedOfMarkToMarketProperty : Prop) (yearStart : Nat)
    (netDispositionResult signedIncomeAdjustment : Int) : Prop :=
  c.sectionApplies "851.22.14" ∧ financialInstitutionInYear ∧ disposedOfMarkToMarketProperty ∧
    19941031 < yearStart ∧ signedIncomeAdjustment = netDispositionResult

def yearEndDeemedDispositionAndReacquisition (c : Context)
    (financialInstitutionInYear heldMarkToMarketPropertyAtYearEnd : Prop)
    (fairMarketValue proceeds reacquisitionCost : Rat) : Prop :=
  c.sectionApplies "851.22.15" ∧ financialInstitutionInYear ∧ heldMarkToMarketPropertyAtYearEnd ∧
    proceeds = fairMarketValue ∧ reacquisitionCost = proceeds

/-- Section 851.22.16(b), with the verified prior-year interest inclusion. -/
def markToMarketDebtInterestInclusion (c : Context)
    (financialInstitutionInYear markedSpecifiedDebt interestReceivedDuringYear : Prop)
    (yearStart interestReceived priorInterestInclusion incomeInclusion : Nat) : Prop :=
  c.sectionApplies "851.22.16" ∧ financialInstitutionInYear ∧ markedSpecifiedDebt ∧
    interestReceivedDuringYear ∧ 19941031 < yearStart ∧
    incomeInclusion = interestReceived - priorInterestInclusion

def excludeDeemedDividendFromShareProceeds (c : Context)
    (financialInstitutionDisposedOfMarkedShare : Prop)
    (unadjustedProceeds section508Dividend section568NonDividend adjustedProceeds : Nat) : Prop :=
  c.sectionApplies "851.22.16.1" ∧ financialInstitutionDisposedOfMarkedShare ∧
    adjustedProceeds = unadjustedProceeds - (section508Dividend - section568NonDividend)

def historicalDebtDispositionInclusion (c : Context)
    (specifiedDebtMarkedNextYear disposedUnder851Point22Point15 yearIncludesOctober31_1994
      disposedUnder851Point22Point23b section92Point22Applies : Prop)
    (yearEnd section141Deductions section87iInclusions inclusion : Nat) : Prop :=
  c.sectionApplies "851.22.21" ∧ specifiedDebtMarkedNextYear ∧ 19941030 < yearEnd ∧
    ((disposedUnder851Point22Point15 ∧ yearIncludesOctober31_1994) ∨ disposedUnder851Point22Point23b) ∧
    ¬ section92Point22Applies ∧ inclusion = section141Deductions - section87iInclusions

def transitionDebtDispositionQualifies (c : Context)
    (specifiedDebtDeemedDisposedImmediatelyBeforeTransitionYearEnd ownedAtBaseYearEnd
      markedInBaseYear : Prop) : Prop :=
  c.sectionApplies "851.22.21.1" ∧ specifiedDebtDeemedDisposedImmediatelyBeforeTransitionYearEnd ∧
    ownedAtBaseYearEnd ∧ ¬ markedInBaseYear

def transitionDebtDispositionInclusion (c : Context)
    (qualifyingDisposition section92Point22Applies : Prop)
    (deductionsUnder140And141 inclusionsUnder87dAnd87i inclusion : Nat) : Prop :=
  c.sectionApplies "851.22.21.2" ∧ qualifyingDisposition ∧ ¬ section92Point22Applies ∧
    inclusion = deductionsUnder140And141 - inclusionsUnder87dAnd87i

def historicalDispositionDeferralQualifies (c : Context)
    (deemedDispositionInYearContainingOctober31_1994 acquiredBeforeThatDate
      transferorWouldNotHaveBeenFinancialInstitution costBelowAcquisitionValueBecauseOf518 : Prop) : Prop :=
  c.sectionApplies "851.22.22" ∧ deemedDispositionInYearContainingOctober31_1994 ∧
    acquiredBeforeThatDate ∧ transferorWouldNotHaveBeenFinancialInstitution ∧
    costBelowAcquisitionValueBecauseOf518

def negativeInsurerTransitionAmountIncluded (c : Context)
    (insurerInTransitionYear : Prop) (transitionAmount inclusion : Int) : Prop :=
  c.sectionApplies "851.22.22.1" ∧ insurerInTransitionYear ∧
    transitionAmount < 0 ∧ inclusion = -transitionAmount

def positiveInsurerTransitionAmountDeducted (c : Context)
    (insurerInTransitionYear : Prop) (transitionAmount deduction : Int) : Prop :=
  c.sectionApplies "851.22.22.2" ∧ insurerInTransitionYear ∧
    0 < transitionAmount ∧ deduction = transitionAmount

def allocatedInsurerTransitionAmount (priorAmount : Rat) (qualifyingDays : Nat) : Rat :=
  priorAmount * (Std.Internal.mkRat (Int.ofNat qualifyingDays) 1825)

def subsequentInsurerTransitionDeduction (c : Context)
    (priorInclusion insurerInQualifyingLaterYear : Prop)
    (priorAmount deduction : Rat) (qualifyingDays : Nat) : Prop :=
  c.sectionApplies "851.22.22.3" ∧ priorInclusion ∧ insurerInQualifyingLaterYear ∧
    deduction = allocatedInsurerTransitionAmount priorAmount qualifyingDays

def subsequentInsurerTransitionInclusion (c : Context)
    (priorDeduction insurerInQualifyingLaterYear : Prop)
    (priorAmount inclusion : Rat) (qualifyingDays : Nat) : Prop :=
  c.sectionApplies "851.22.22.4" ∧ priorDeduction ∧ insurerInQualifyingLaterYear ∧
    inclusion = allocatedInsurerTransitionAmount priorAmount qualifyingDays

/-- Section 851.22.22.5(b) uses a supplied count of days strictly before the start day. -/
def insurerWindUpCutsOffTransferorDays (c : Context)
    (section556WindUp parentInsurerImmediatelyAfter yearEndsOnOrAfterStartDay : Prop)
    (qualifyingDaysBeforeStart statutoryDays : Nat) : Prop :=
  c.sectionApplies "851.22.22.5" ∧ section556WindUp ∧ parentInsurerImmediatelyAfter ∧
    yearEndsOnOrAfterStartDay ∧ statutoryDays = qualifyingDaysBeforeStart

def relatedInsurerTransferQualifies (c : Context)
    (canadianBusinessPropertyTransferToRelatedCorporation section832Point3Or832Point9Applies
      section518Applies substantiallyAllPropertyAndLiabilities insurerImmediatelyAfterTransfer : Prop) : Prop :=
  c.sectionApplies "851.22.22.6" ∧ canadianBusinessPropertyTransferToRelatedCorporation ∧
    (section832Point3Or832Point9Applies ∨
      (section518Applies ∧ substantiallyAllPropertyAndLiabilities ∧ insurerImmediatelyAfterTransfer))

def transferredBusinessAmountDeemedNilForTransferor (c : Context)
    (qualifyingTransfer determiningLaterTransferredBusinessAdjustment : Prop) (deemedBase : Rat) : Prop :=
  c.sectionApplies "851.22.22.7" ∧ qualifyingTransfer ∧
    determiningLaterTransferredBusinessAdjustment ∧ deemedBase = 0

end QuebecLaw.TaxationAct.Provisions4211To4230
