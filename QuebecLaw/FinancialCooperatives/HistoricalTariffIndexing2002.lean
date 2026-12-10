import Std

namespace QuebecLaw.FinancialCooperatives.HistoricalTariffIndexing2002

/-- Publication date of O.C. 309-2002 and its annexed regulation.
Dates use Gregorian YYYYMMDD. -/
def publicationDate : Nat := 20020327

/-- Section 2 of the annexed regulation. -/
def commencementDate : Nat := 20020401

def hasCommencedBy (date : Nat) : Bool := decide (commencementDate ≤ date)

/-- The predecessor tariff is the Tariff of fees exigible under the Savings
and Credit Unions Act, made by O.C. 1703-91. This type identifies provisions
within that predecessor instrument. -/
inductive PredecessorTariffProvision where
  | section1_1
  | other
  deriving DecidableEq

/-- Section 1(8) directs revocation of predecessor tariff section 1.1.
Verify that this predecessor instrument is the relevant instrument for the
historical inquiry before using the revocation in a legal analysis. -/
def revocationTookEffectBy (provision : PredecessorTariffProvision) (date : Nat)
    (predecessorTariffApplicabilityIndependentlyVerified : Prop) : Prop :=
  predecessorTariffApplicabilityIndependentlyVerified ∧
    provision = .section1_1 ∧ hasCommencedBy date = true

end QuebecLaw.FinancialCooperatives.HistoricalTariffIndexing2002
