/-! C-25.01, r. 13, small claims judicial fees. Amounts use cents and rates are
from the archived tariff effective January 10, 2026. -/

namespace QuebecLaw.CivilProcedure.SmallClaimsJudicialFeesTariff

inductive Payer where
  | naturalPerson
  | legalPerson

private def amountForPayer (payer : Payer) (naturalCents legalCents : Nat) : Nat :=
  match payer with
  | .naturalPerson => naturalCents
  | .legalPerson => legalCents

private def claimBasedFee (payer : Payer) (claimCents : Nat) : Option Nat :=
  if claimCents = 0 then none
  else if claimCents ≤ 500000 then some (amountForPayer payer 12100 19100)
  else if claimCents ≤ 1000000 then some (amountForPayer payer 22300 31800)
  else if claimCents ≤ 1500000 then some (amountForPayer payer 24100 38200)
  else none

/-- Section 1. Fee transmitted or filed with an application or cross-application. -/
def applicationFeeUnder2026Tariff (payer : Payer) (claimCents : Nat) : Option Nat :=
  claimBasedFee payer claimCents

/-- Section 2. The relevant amount is the underlying recovery claim or cross-claim. -/
def defenceFeeUnder2026Tariff (payer : Payer) (underlyingRecoveryClaimCents : Nat) : Option Nat :=
  claimBasedFee payer underlyingRecoveryClaimCents

/-- Section 3. Fee for an application to revoke a judgment. -/
def revocationFeeUnder2026Tariff (payer : Payer) (claimCents : Nat) : Option Nat :=
  claimBasedFee payer claimCents

/-- Section 4. The tariff's charge is additional to bailiff expenses. -/
def initialExecutionFeeUnder2026Tariff (payer : Payer)
    (initialNoticeSignedAndFiled searchApplicable : Bool) : Nat :=
  if initialNoticeSignedAndFiled then
    amountForPayer payer 5200 6375 + (if searchApplicable then 600 else 0)
  else 0

/-- Section 4. A tariff charge for the initial notice can be claimed from the judgment debtor. -/
def executionFeeRecoverableFromJudgmentDebtor (tariffFeeForInitialNotice : Prop) : Prop :=
  tariffFeeForInitialNotice

/-- Section 5. The fee applies to each filed opposition to seizure. -/
def oppositionFeeUnder2026Tariff (payer : Payer) (filedOppositions : Nat) : Nat :=
  filedOppositions * amountForPayer payer 12100 19100

/-- Section 6. The tariff also applies to the State and state bodies. -/
def stateAndBodiesCovered (stateOrStateBody : Prop) : Prop :=
  stateOrStateBody

/-- Section 7. Use a valid filing or production date encoded as YYYYMMDD. -/
def tariffTemporalApplication (applicationPleadingOrDocumentFiledOrProduced : Prop)
    (filingOrProductionDate : Nat) : Prop :=
  applicationPleadingOrDocumentFiledOrProduced ∧ 20160101 ≤ filingOrProductionDate

/-- Section 8. The predecessor tariff is C-25, r. 16. -/
def priorSmallClaimsTariffReplaced (isC25Regulation16 : Prop) : Prop :=
  isC25Regulation16

end QuebecLaw.CivilProcedure.SmallClaimsJudicialFeesTariff
