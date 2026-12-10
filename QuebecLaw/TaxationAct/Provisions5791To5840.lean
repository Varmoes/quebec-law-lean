import Std.Internal.Rat

namespace QuebecLaw.TaxationAct.Provisions5791To5840

open Std.Internal (Rat)

structure Context where
  sectionApplies : String → Prop

/-- Section 1029.8.36.0.3.72. All wage amounts are expressed in dollars. -/
def qualifiedContractWages (c : Context)
    (qualifiedCorporation eligibleEmployeeInRespectOfEligibleContract : Prop)
    (eligibleDays : Nat) (paidWages assistance benefits qualifiedWages : Rat) : Prop :=
  c.sectionApplies "1029.8.36.0.3.72" ∧ qualifiedCorporation ∧
    eligibleEmployeeInRespectOfEligibleContract ∧
    let dayCap := 60000 * Std.Internal.mkRat (Int.ofNat eligibleDays) 365
    let netWages := if paidWages < assistance + benefits then 0 else paidWages - (assistance + benefits)
    qualifiedWages = (if dayCap < netWages then dayCap else netWages)

/-- Section 1029.8.36.0.3.73, the first-paragraph amount before instalment coordination. -/
def eligibleContractCredit (c : Context)
    (qualifiedCorporationWithQuebecEstablishmentAndBusiness excludedCorporation
      requiredDocumentsEnclosed withinApplicableEmployeeLimit
      qualifiedWagesIncurredInYearAndStatutoryWindow : Prop)
    (qualifiedWages claimed : Rat) : Prop :=
  c.sectionApplies "1029.8.36.0.3.73" ∧ qualifiedCorporationWithQuebecEstablishmentAndBusiness ∧
    ¬ excludedCorporation ∧ requiredDocumentsEnclosed ∧ withinApplicableEmployeeLimit ∧
    qualifiedWagesIncurredInYearAndStatutoryWindow ∧
    claimed = qualifiedWages / 5

/-- Section 1029.8.36.0.3.74, the proportional limit when the agreement exceeds 2,000. -/
def rescaledEmployeeAllocation (c : Context) (qualifyingAssociatedGroupAgreement : Prop)
    (corporationEmployees totalAllocated : Nat) (limit : Rat) : Prop :=
  c.sectionApplies "1029.8.36.0.3.74" ∧ qualifyingAssociatedGroupAgreement ∧ 2000 < totalAllocated ∧
    limit = Std.Internal.mkRat (Int.ofNat (2000 * corporationEmployees)) totalAllocated

/-- Section 1029.8.36.0.3.76. Supplied recalculation already accounts for repaid assistance. -/
def reimbursedAssistanceCredit (c : Context)
    (legalObligation qualifyingAssistanceAndOriginalCredit prescribedFormFiled : Prop)
    (repaymentDate : Nat) (recalculated original priorRepaymentCredits deemedPayment : Rat) : Prop :=
  c.sectionApplies "1029.8.36.0.3.76" ∧ legalObligation ∧ qualifyingAssistanceAndOriginalCredit ∧
    prescribedFormFiled ∧ repaymentDate < 20180101 ∧
    original + priorRepaymentCredits < recalculated ∧
    deemedPayment = recalculated - (original + priorRepaymentCredits)

def unreceivedAssistanceDeemedRepaid (c : Context)
    (reducedPreviouslyCreditedQualifiedWages wasReceived expectationCeasedInYear : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.3.77" ∧ reducedPreviouslyCreditedQualifiedWages ∧
    ¬ wasReceived ∧ expectationCeasedInYear

def separateCorporationsDeemedAssociated (c : Context)
    (avoidLowerEmployeeLimitOneOfMainReasonsForSeparateExistence : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.3.78" ∧ avoidLowerEmployeeLimitOneOfMainReasonsForSeparateExistence

/-- Section 1029.8.36.0.3.79, prorated excluded wage amount. -/
def biotechnologyExcludedWages (c : Context)
    (eligibleEmployee : Prop) (eligibleDays : Nat) (applicableIndexedAmount excludedWages : Rat) : Prop :=
  c.sectionApplies "1029.8.36.0.3.79" ∧ eligibleEmployee ∧
    excludedWages = applicableIndexedAmount * Std.Internal.mkRat (Int.ofNat eligibleDays) 365

/-- Section 1029.8.36.0.3.80, basis points by the calendar year in which the taxation year begins. -/
def biotechnologyCreditRateBasisPoints (year : Nat) (certificateRevenueShareAtLeastHalf : Bool) : Nat :=
  if year < 2025 then 2400
  else if year = 2025 then 2300
  else if year = 2026 then
    if certificateRevenueShareAtLeastHalf then 1100 else 2200
  else if year = 2027 then
    if certificateRevenueShareAtLeastHalf then 1050 else 2100
  else if certificateRevenueShareAtLeastHalf then 1000 else 2000

def biotechnologyWageCredit (c : Context)
    (qualifiedCorporation validInvestissementQuebecCertificate allDocumentsEnclosed : Prop)
    (year : Nat) (certificateRevenueShareAtLeastHalf : Bool) (qualifiedWages credit : Rat) : Prop :=
  c.sectionApplies "1029.8.36.0.3.80" ∧ qualifiedCorporation ∧
    validInvestissementQuebecCertificate ∧ allDocumentsEnclosed ∧
    credit = qualifiedWages *
      Std.Internal.mkRat
        (Int.ofNat (biotechnologyCreditRateBasisPoints year certificateRevenueShareAtLeastHalf)) 10000

end QuebecLaw.TaxationAct.Provisions5791To5840
