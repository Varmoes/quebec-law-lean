import Std.Internal.Rat

namespace QuebecLaw.ProvincialElections.ElectorListTransmissionFees

/-- Section 1. The historical fee rules concern transmission from Québec's chief
electoral officer to the federal chief electoral officer. -/
def transmissionCovered (verifiedHistoricalVersion quebecToFederalChiefOfficers
    permanentElectorListInformation : Prop) : Prop :=
  verifiedHistoricalVersion ∧ quebecToFederalChiefOfficers ∧ permanentElectorListInformation

/-- Section 2. Listed estimates in dollars, by the starting year of the fiscal year. -/
def listedEstimate : Nat → Option Nat
  | 2011 => some 427972
  | 2012 => some 438672
  | 2013 => some 449638
  | 2014 => some 460880
  | 2015 => some 472400
  | _ => none

/-- Section 3. Adjustment in the first fiscal quarter uses a 17.5% cost share
of the actual prior-year costs. The arithmetic retains fractional dollars. -/
def firstQuarterAdjustment (transmissionApplicable firstFiscalQuarter : Prop)
    (priorYearActualCosts adjustedShare : Std.Internal.Rat) : Prop :=
  transmissionApplicable ∧ firstFiscalQuarter ∧ adjustedShare = priorYearActualCosts * (7 / 40)

/-- Section 4. The agreed dates are supplied separately from the equal instalment amounts. -/
def quarterlyInstalment (agreementDatesVerified : Prop) (annualFee instalment : Std.Internal.Rat) : Prop :=
  agreementDatesVerified ∧ 4 * instalment = annualFee

/-- Section 5. The instrument ends with the 2015–2016 fiscal year. -/
def withinFiscalYearLimit (verifiedHistoricallyInForce : Prop) (fiscalYearStart : Nat) : Prop :=
  verifiedHistoricallyInForce ∧ fiscalYearStart ≤ 2015

end QuebecLaw.ProvincialElections.ElectorListTransmissionFees
