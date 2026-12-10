namespace QuebecLaw.FinancialCooperatives.PredecessorTariffAmendment2000

/-- Section 2. The amending regulation began on April 1, 2000. The date is YYYYMMDD. -/
def commencementDate : Nat := 20000401

def amendmentApplicable (date : Nat) (verifiedTariffVersionApplicable : Prop) : Prop :=
  commencementDate ≤ date ∧ verifiedTariffVersionApplicable

inductive FeePayer where
  | creditUnion
  | federation
  | confederation
  | other
  deriving DecidableEq

inductive FeeCategory where
  | organizationalAct
  | articlesAmendmentOrUpdate
  | incorporationAttestationOrCorrectionOrSameDistrictHeadOfficeAddress
  | registeredDocumentCopiesOrAttestationOrInspectorGeneralCertificate

/-- Section 1, substituted tariff section 1. Unindexed dollar amounts. -/
def baseFeeDollars : FeeCategory → Nat
  | .organizationalAct => 388
  | .articlesAmendmentOrUpdate => 194
  | .incorporationAttestationOrCorrectionOrSameDistrictHeadOfficeAddress => 56
  | .registeredDocumentCopiesOrAttestationOrInspectorGeneralCertificate => 61

/-- Organizational acts are incorporation, amalgamation, winding-up, dissolution
or revocation of dissolution. Classification of the requested act is independently verified. -/
def baseCharge (date : Nat) (verifiedTariffVersionApplicable verifiedBaseAmountStillApplies : Prop)
    (payer : FeePayer) (category : FeeCategory) (amountDollars : Nat) : Prop :=
  amendmentApplicable date verifiedTariffVersionApplicable ∧
    verifiedBaseAmountStillApplies ∧ payer ≠ .other ∧ amountDollars = baseFeeDollars category

/-- Section 1, substituted tariff section 1.1. A scheduled April 1 indexing date assumes
the clause still applies; the later revocation is assessed independently. -/
def indexingScheduled (year month day : Nat) : Prop :=
  2002 ≤ year ∧ (year - 2002) % 3 = 0 ∧ month = 4 ∧ day = 1

/-- The nonnegative cumulative increase is expressed as rateNumerator / rateDenominator.
The model rounds the exact amount to the nearest dollar, rounding halves upward. -/
def indexedAmountDollars (currentDollars rateNumerator rateDenominator : Nat) : Nat :=
  (2 * currentDollars * (rateDenominator + rateNumerator) + rateDenominator) /
    (2 * rateDenominator)

def historicalIndexation (year month day : Nat)
    (versionAndClauseStillApplicable officialCanadaCpiIncreaseForPrecedingThreeYears : Prop)
    (currentDollars rateNumerator rateDenominator resultDollars : Nat) : Prop :=
  indexingScheduled year month day ∧ versionAndClauseStillApplicable ∧
    officialCanadaCpiIncreaseForPrecedingThreeYears ∧ 0 < rateDenominator ∧
    resultDollars = indexedAmountDollars currentDollars rateNumerator rateDenominator

/-- Section 1.1 requires Gazette notice and makes any further means discretionary. -/
def indexingNoticeCompliant (indexingUnderClause inspectorGeneralPublishedInGazette : Prop) :
    Prop :=
  indexingUnderClause → inspectorGeneralPublishedInGazette

end QuebecLaw.FinancialCooperatives.PredecessorTariffAmendment2000
