namespace QuebecLaw.MunicipalAgglomerations.Provisions166To220

/-- Sections 118.27, 118.31 and 118.42 use the first fiscal year of the section 118.26 decision. -/
def ShareFinancingRegimeApplies (decisionUnder118_26AppliesToAgglomeration : Prop)
    (firstFiscalYear fiscalYear : Nat) : Prop :=
  decisionUnder118_26AppliesToAgglomeration ∧ firstFiscalYear ≤ fiscalYear

def ExpenditureFinancedByShares118_27 (regimeApplies centralMunicipalityExpenditureInAgglomerationPower
    subjectToMunicipalTaxationDivisionIII_6 : Prop) : Prop :=
  regimeApplies ∧ centralMunicipalityExpenditureInAgglomerationPower ∧
    subjectToMunicipalTaxationDivisionIII_6

def EligibleAlternativeRevenue118_27 (isTaxOrCompensation isTariff
    fixedChargeUnder244_2OrSimilarToSubscription : Prop) : Prop :=
  ¬ isTaxOrCompensation ∧ (isTariff → fixedChargeUnder244_2OrSimilarToSubscription)

def ProportionalShare118_28 (municipalityStandardizedValue sumOfStandardizedValues
    totalExpenditureCents allocatedShareCents : Nat) : Prop :=
  0 < sumOfStandardizedValues ∧ municipalityStandardizedValue ≤ sumOfStandardizedValues ∧
    allocatedShareCents * sumOfStandardizedValues =
      totalExpenditureCents * municipalityStandardizedValue

def AlternateApportionment118_28 (councilBylaw everyReconstitutedMunicipalityConsentedBeforehand :
    Prop) : Prop :=
  councilBylaw ∧ everyReconstitutedMunicipalityConsentedBeforehand

def SharePaymentBylaw118_29 (passedByCouncil requiredMajorityOfMembers
    subjectToSection115Objection : Prop) : Prop :=
  passedByCouncil ∧ requiredMajorityOfMembers ∧ subjectToSection115Objection

def ContestationDoesNotSuspendPayment118_30 (reconstitutedMunicipalityDisputesCoveredClaim :
    Prop) : Prop :=
  reconstitutedMunicipalityDisputesCoveredClaim

def CommissionMayApplyForDefault118_30 (formalNoticeReceived unpaidWithinNinetyDays
    centralMunicipalityRequests : Prop) : Prop :=
  formalNoticeReceived ∧ unpaidWithinNinetyDays ∧ centralMunicipalityRequests

def CentralTaxCreditRules118_32 (regimeApplies centralMunicipalityBylaw
    subjectToSection115Objection governsBusinessAssistanceTaxCreditProgram : Prop) : Prop :=
  regimeApplies ∧ centralMunicipalityBylaw ∧ subjectToSection115Objection ∧
    governsBusinessAssistanceTaxCreditProgram

def StatutoryExclusions118_36_38 (regimeApplies : Prop) (targetSection : Nat) : Prop :=
  regimeApplies ∧
    ((79 ≤ targetSection ∧ targetSection ≤ 89) ∨
     (91 ≤ targetSection ∧ targetSection ≤ 99) ∨
     (100 ≤ targetSection ∧ targetSection ≤ 108) ∨ targetSection = 114)

/-- The affected statute sections with wording changes other than the rewritten section 37
and the separate exclusions. String keys retain decimal section numbers. -/
def StatutoryTextChangeTarget : Nat → Option String
  | 33 => some "46"
  | 34 => some "70"
  | 35 => some "76"
  | 37 => some "110"
  | 39 => some "115"
  | 40 => some "115.1"
  | 41 => some "118.1"
  | _ => none

def AuthenticatedCopyRequired118_39 (regimeApplies : Prop) (isResolution : Bool)
    (authorizingSection : String) : Prop :=
  regimeApplies ∧
    if isResolution then authorizingSection = "99.1"
    else authorizingSection ∈
      ["22", "27", "34", "36", "37", "38", "39", "41", "47", "55", "56", "69",
        "99.1.1", "99.2", "118.29"]

def NextYearOffsetAllowed118_40 (regimeApplies shareOverpaidUnder118_27
    managingResolutoryEffectsOfRefusal : Prop) : Prop :=
  regimeApplies ∧ shareOverpaidUnder118_27 ∧ managingResolutoryEffectsOfRefusal

inductive OrderChangeKind where
  | replaceRevenueReference
  | repealFormerProvisions
  | replaceContractShareParagraph
  | insertDelegatedArrearsRule
  deriving DecidableEq, Repr

structure OrderChange where
  orderNumber : String
  affectedSections : List String
  kind : OrderChangeKind
  deriving DecidableEq, Repr

/-- A suffix of section 118 identifies a destination in the named Order in Council.
The table records changes within the section 118.42 regime. -/
def OrderChangeFor118Suffix : Nat → Option OrderChange
  | 43 => some ⟨"1062-2005", ["47"], .replaceRevenueReference⟩
  | 44 => some ⟨"1062-2005", ["47.1", "47.2"], .repealFormerProvisions⟩
  | 45 => some ⟨"1062-2005", ["49"], .replaceContractShareParagraph⟩
  | 46 => some ⟨"1062-2005", ["50.7"], .insertDelegatedArrearsRule⟩
  | 47 => some ⟨"1055-2005", ["50"], .replaceRevenueReference⟩
  | 48 => some ⟨"1055-2005", ["50.1", "50.2"], .repealFormerProvisions⟩
  | 49 => some ⟨"1055-2005", ["52"], .replaceContractShareParagraph⟩
  | 50 => some ⟨"1055-2005", ["52.7"], .insertDelegatedArrearsRule⟩
  | 51 => some ⟨"1130-2005", ["45"], .replaceRevenueReference⟩
  | 52 => some ⟨"1130-2005", ["45.1", "45.2"], .repealFormerProvisions⟩
  | 53 => some ⟨"1130-2005", ["47"], .replaceContractShareParagraph⟩
  | 54 => some ⟨"1130-2005", ["47.7"], .insertDelegatedArrearsRule⟩
  | 55 => some ⟨"1059-2005", ["46"], .replaceRevenueReference⟩
  | 56 => some ⟨"1059-2005", ["46.1", "46.2"], .repealFormerProvisions⟩
  | 57 => some ⟨"1059-2005", ["48"], .replaceContractShareParagraph⟩
  | 58 => some ⟨"1059-2005", ["48.7"], .insertDelegatedArrearsRule⟩
  | 59 => some ⟨"846-2005", ["43"], .replaceRevenueReference⟩
  | 60 => some ⟨"846-2005", ["43.1", "43.2"], .repealFormerProvisions⟩
  | 61 => some ⟨"846-2005", ["45"], .replaceContractShareParagraph⟩
  | 62 => some ⟨"846-2005", ["45.7"], .insertDelegatedArrearsRule⟩
  | 63 => some ⟨"1068-2005", ["43"], .replaceRevenueReference⟩
  | 64 => some ⟨"1068-2005", ["43.1", "43.2"], .repealFormerProvisions⟩
  | 65 => some ⟨"1068-2005", ["45"], .replaceContractShareParagraph⟩
  | 66 => some ⟨"1068-2005", ["45.7"], .insertDelegatedArrearsRule⟩
  | 67 => some ⟨"1072-2005", ["44"], .replaceRevenueReference⟩
  | 68 => some ⟨"1072-2005", ["44.1", "44.2"], .repealFormerProvisions⟩
  | 69 => some ⟨"1072-2005", ["46"], .replaceContractShareParagraph⟩
  | 70 => some ⟨"1072-2005", ["47.7"], .insertDelegatedArrearsRule⟩
  | 71 => some ⟨"1065-2005", ["45"], .replaceRevenueReference⟩
  | 72 => some ⟨"1065-2005", ["45.1", "45.2"], .repealFormerProvisions⟩
  | 73 => some ⟨"1065-2005", ["47"], .replaceContractShareParagraph⟩
  | _ => none

def OrderChangeApplies (regimeApplies : Prop) (amendingSuffix : Nat)
    (change : OrderChange) : Prop :=
  regimeApplies ∧ OrderChangeFor118Suffix amendingSuffix = some change

def ContractSharesMayBeSet (matchingOrderChangeApplies coveredContractOrAgreementExpenditure
    urbanAgglomerationCouncilActsByBylaw : Prop) : Prop :=
  matchingOrderChangeApplies ∧ coveredContractOrAgreementExpenditure ∧
    urbanAgglomerationCouncilActsByBylaw

def DelegatedArrearsTaxSale (matchingOrderChangeApplies centralDelegationByAgreement
    arrearsForFiscalYearBeforeEffectiveYear underlyingTaxOnImmovableInDelegateTerritory
    saleImmovableInSellingMunicipalityTerritory : Prop) : Prop :=
  matchingOrderChangeApplies ∧ centralDelegationByAgreement ∧
    arrearsForFiscalYearBeforeEffectiveYear ∧ underlyingTaxOnImmovableInDelegateTerritory ∧
    saleImmovableInSellingMunicipalityTerritory

def DelegatedArrearsProceedsUse (matchingOrderChangeApplies centralDelegationByAgreement
    arrearsForFiscalYearBeforeEffectiveYear underlyingTaxOnImmovableInDelegateTerritory
    agreementAllowsUse exercisingApplicableMunicipalPowers : Prop) : Prop :=
  matchingOrderChangeApplies ∧ centralDelegationByAgreement ∧
    arrearsForFiscalYearBeforeEffectiveYear ∧ underlyingTaxOnImmovableInDelegateTerritory ∧
    agreementAllowsUse ∧ exercisingApplicableMunicipalPowers

end QuebecLaw.MunicipalAgglomerations.Provisions166To220
