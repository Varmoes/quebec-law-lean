import Std.Internal.Rat

namespace QuebecLaw.ElectedMunicipalPension.PartitionRegulation

/-- Section 2. The deadline runs from receipt of the duly completed application. -/
def statementProvidedOnTime (verifiedRegulationApplies completedApplicationReceived
    bothStatementsProvided : Prop) (daysAfterReceipt : Nat) : Prop :=
  verifiedRegulationApplies ∧ completedApplicationReceived ∧ bothStatementsProvided ∧
    daysAfterReceipt ≤ 90

/-- Section 4. Proportion of redeemed service for capital paid, before rounding.
    The caller supplies the capital paid in the relevant marriage or union period. -/
def creditedService
    (redeemedYears capitalPaid totalCapital : Std.Internal.Rat) : Option Std.Internal.Rat :=
  if 0 < totalCapital then some (redeemedYears * capitalPaid / totalCapital) else none

/-- Section 7. Archived actuarial weighting of results computed under the applicable standards. -/
def actuarialValue (maleValue femaleValue : Std.Internal.Rat) : Std.Internal.Rat :=
  (7 / 10) * maleValue + (3 / 10) * femaleValue

/-- Section 12. Selected ordinary transfer route with prescribed steps completed.
    The 120-day interval runs from expiry of the spouse's response period. -/
def chosenInstitutionTransferTimely
    (verifiedRegulationApplies spouseProvidedDetails stepsCompleted spouseNotOtherwisePaid : Prop)
    (responseDays transferDaysAfterResponsePeriod : Nat) : Prop :=
  verifiedRegulationApplies ∧ spouseProvidedDetails ∧ stepsCompleted ∧ spouseNotOtherwisePaid ∧
    responseDays ≤ 60 ∧ transferDaysAfterResponsePeriod ≤ 120

inductive SourceBenefit where
  | pensionOrDeferredPension
  | contributionRefund

inductive Destination where
  | annuity | lockedInAccount | lifeIncomeFund | registeredSavings
  | registeredIncome | successors
  deriving DecidableEq

/-- Section 13. Uses the statutory distinction between pension and refund.
    Payment to successors applies on death. -/
def permittedDestination (spouseDied requestedLockedInRoute : Bool) (source : SourceBenefit)
    (destination : Destination) : Bool :=
  if spouseDied then destination == .successors else
  let lockedIn := destination == .annuity || destination == .lockedInAccount ||
    destination == .lifeIncomeFund
  match source with
  | .pensionOrDeferredPension => lockedIn
  | .contributionRefund =>
    destination == .registeredSavings || destination == .registeredIncome ||
      (requestedLockedInRoute && lockedIn)

/-- Section 14. Basis-point rate. The later rate is supplied under R-9.3, r. 1, s. 1.1.
    Dates must be independently validated and compounding is outside this lookup. -/
def assessmentRate (assessmentDate : Nat) (applicableRegulationRate : Option Nat) : Option Nat :=
  if assessmentDate < 20070601 then some 410 else applicableRegulationRate

end QuebecLaw.ElectedMunicipalPension.PartitionRegulation
