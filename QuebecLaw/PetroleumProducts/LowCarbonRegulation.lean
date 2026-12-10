import Std.Internal.Rat

namespace QuebecLaw.PetroleumProducts.LowCarbonRegulation

open Std.Internal (Rat)

inductive CompliancePeriod where
  | calendarYear (year : Nat)
  | combined2025And2026
  deriving DecidableEq, Repr

inductive Fuel where
  | gasoline
  | diesel
  deriving DecidableEq, Repr

/-- P-30.01, r. 0.1, s. 1. Eligibility of source material. -/
def eligibleMaterial (verifiedApplicableEdition fromOilPalm organic qualifyingResidual carbonMonoxide
    carbonDioxide : Prop) : Prop :=
  verifiedApplicableEdition ∧ ¬ fromOilPalm ∧
    (organic ∨ qualifyingResidual ∨ carbonMonoxide ∨ carbonDioxide)

private def minimumGasolinePercent : CompliancePeriod → Option Nat
  | .combined2025And2026 => some 12
  | .calendarYear year =>
      if year = 2023 ∨ year = 2024 then some 10
      else if year = 2027 then some 12
      else if year = 2028 ∨ year = 2029 then some 14
      else if 2030 ≤ year then some 15 else none

private def minimumDieselPercent : CompliancePeriod → Option Nat
  | .combined2025And2026 => some 5
  | .calendarYear year =>
      if year = 2023 ∨ year = 2024 then some 3
      else if 2027 ≤ year ∧ year ≤ 2029 then some 5
      else if 2030 ≤ year then some 10 else none

/-- P-30.01, r. 0.1, s. 2. The combined period has one minimum. -/
def gasolineRate (verifiedApplicableEdition : Prop) (period : CompliancePeriod)
    (percent : Nat) : Prop :=
  verifiedApplicableEdition ∧ minimumGasolinePercent period = some percent

/-- P-30.01, r. 0.1, s. 3. The combined period has one minimum. -/
def dieselRate (verifiedApplicableEdition : Prop) (period : CompliancePeriod)
    (percent : Nat) : Prop :=
  verifiedApplicableEdition ∧ minimumDieselPercent period = some percent

/-- P-30.01, r. 0.1, s. 4. Measurement rules are verified as inputs. -/
def integrationPercentageBasis (verifiedApplicableEdition reductionInCarbonIntensityOverPeriodUsed : Prop) : Prop :=
  verifiedApplicableEdition ∧ reductionInCarbonIntensityOverPeriodUsed

/-- P-30.01, r. 0.1, s. 5. Exclusion from the gasoline denominator. -/
def gasolineVolumeExcluded (verifiedApplicableEdition premium aircraftBoatOrShip scientificResearch
    nonCombustionIndustry inExclusionZoneA inExclusionZoneB : Prop) (useYear : Nat) : Prop :=
  verifiedApplicableEdition ∧
    (premium ∨ aircraftBoatOrShip ∨ scientificResearch ∨ nonCombustionIndustry ∨ inExclusionZoneA ∨
      (inExclusionZoneB ∧ useYear ≤ 2024))

/-- P-30.01, r. 0.1, s. 6. Exclusion from the diesel denominator. -/
def dieselVolumeExcluded (verifiedApplicableEdition aircraftBoatOrShip heatingApparatus military
    scientificResearch nonCombustionIndustry inExclusionZoneA inExclusionZoneB : Prop)
    (useYear : Nat) : Prop :=
  verifiedApplicableEdition ∧
    (aircraftBoatOrShip ∨ heatingApparatus ∨ military ∨ scientificResearch ∨ nonCombustionIndustry ∨
      inExclusionZoneA ∨ (inExclusionZoneB ∧ useYear ≤ 2024))

/-- P-30.01, r. 0.1, s. 7. Maximum number of counts of a covered volume. -/
def noDoubleCounting (verifiedApplicableEdition : Prop) (numberOfCounts : Nat) : Prop :=
  verifiedApplicableEdition ∧ numberOfCounts ≤ 1

/-- P-30.01, r. 0.1, s. 8. The credited litres come from the certified surplus. -/
def creditEstablishment (verifiedApplicableEdition isDistributor exceedsApplicableMinimum
    certifiedByQuebecOrderEngineerUnderChapterII : Prop)
    (creditedExcessLitres credits : Rat) : Prop :=
  verifiedApplicableEdition ∧ isDistributor ∧ exceedsApplicableMinimum ∧
    certifiedByQuebecOrderEngineerUnderChapterII ∧ 0 < creditedExcessLitres ∧ credits = creditedExcessLitres

private def lastYear : CompliancePeriod → Nat
  | .combined2025And2026 => 2026
  | .calendarYear year => year

/-- P-30.01, r. 0.1, s. 9. The month and day are from a verified civil date. -/
def creditSaleGate (verifiedApplicableEdition establishedUnderSection8 distributorSeller
    distributorPurchaser : Prop) (sourcePeriod : CompliancePeriod) (civilDateVerified : Prop)
    (saleYear saleMonth saleDay : Nat) : Prop :=
  verifiedApplicableEdition ∧ establishedUnderSection8 ∧ distributorSeller ∧ distributorPurchaser ∧
    civilDateVerified ∧ saleYear = lastYear sourcePeriod + 1 ∧
    1 ≤ saleMonth ∧ saleMonth ≤ 4 ∧ 1 ≤ saleDay ∧ saleDay ≤ 31 ∧ (saleMonth = 4 → saleDay ≤ 30)

inductive CompliancePeriod.Follows : CompliancePeriod → CompliancePeriod → Prop
  | from2024 : Follows (.calendarYear 2024) .combined2025And2026
  | fromCombined : Follows .combined2025And2026 (.calendarYear 2027)
  | ordinary (year : Nat) (valid : 2023 ≤ year ∧ (year = 2023 ∨ 2027 ≤ year)) :
      Follows (.calendarYear year) (.calendarYear (year + 1))

/-- P-30.01, r. 0.1, s. 10. Percentages are expressed in percentage points. -/
def creditCarryoverGate (verifiedApplicableEdition establishedUnderSection8 : Prop) (fuel : Fuel)
    (sourcePeriod targetPeriod : CompliancePeriod) (minimumPercent : Nat)
    (carryoverPercent : Rat) : Prop :=
  verifiedApplicableEdition ∧ establishedUnderSection8 ∧ sourcePeriod.Follows targetPeriod ∧
    (match fuel with
    | .gasoline => gasolineRate verifiedApplicableEdition targetPeriod minimumPercent
    | .diesel => dieselRate verifiedApplicableEdition targetPeriod minimumPercent) ∧
    0 ≤ carryoverPercent ∧
    carryoverPercent ≤ Std.Internal.mkRat (Int.ofNat (20 * minimumPercent)) 100

/-- P-30.01, r. 0.1, s. 11. The gasoline-to-diesel factor is exactly 0.33. -/
def crossFuelCreditConversion (verifiedApplicableEdition verifiedEligibleCredit : Prop) (source target : Fuel)
    (original adjusted : Rat) : Prop :=
  verifiedApplicableEdition ∧ verifiedEligibleCredit ∧ 0 ≤ original ∧
    (match source, target with
    | .gasoline, .diesel => adjusted = original * (33 / 100)
    | .diesel, .gasoline => adjusted = original
    | _, _ => False)

/-- P-30.01, r. 0.1, s. 12. Expiry for an omitted sale and carryover. -/
def unusedCreditsExpired (verifiedApplicableEdition soldUnderSection9 carriedOverUnderSection10 : Prop) : Prop :=
  verifiedApplicableEdition ∧ ¬ soldUnderSection9 ∧ ¬ carriedOverUnderSection10

/-- P-30.01, r. 0.1, s. 13. The special 2025 report has a distinct coverage period. -/
inductive ReportPeriod where
  | ordinary (period : CompliancePeriod)
  | transitional2025
  deriving DecidableEq, Repr

private def reportLastYear : ReportPeriod → Nat
  | .ordinary period => lastYear period
  | .transitional2025 => 2025

/-- P-30.01, r. 0.1, s. 13. The date fields come from a verified civil date. -/
def reportFilingTiming (verifiedApplicableEdition usedMinisterialForm civilDateVerified : Prop)
    (period : ReportPeriod) (filedYear filedMonth filedDay : Nat) : Prop :=
  verifiedApplicableEdition ∧ usedMinisterialForm ∧ civilDateVerified ∧
    (filedYear < reportLastYear period + 1 ∨
      (filedYear = reportLastYear period + 1 ∧
        (filedMonth < 4 ∨ (filedMonth = 4 ∧ filedDay ≤ 30))))

/-- P-30.01, r. 0.1, s. 13. The 2025 report excludes the credit information items. -/
def requiredReportItem (verifiedApplicableEdition : Prop) (period : ReportPeriod)
    (itemNumber : Nat) : Prop :=
  verifiedApplicableEdition ∧
    (match period with
    | .ordinary _ => 1 ≤ itemNumber ∧ itemNumber ≤ 12
    | .transitional2025 => (1 ≤ itemNumber ∧ itemNumber ≤ 5) ∨ (9 ≤ itemNumber ∧ itemNumber ≤ 12))

/-- P-30.01, r. 0.1, s. 14. The number of years is measured after the covered calendar year. -/
def annualRegisterRetention (verifiedApplicableEdition coveredQuebecInstallation : Prop)
    (yearsRetained : Nat) : Prop :=
  verifiedApplicableEdition ∧ (coveredQuebecInstallation → 7 ≤ yearsRetained)

/-- P-30.01, r. 0.1, s. 15. Section numbers giving rise to the specified offence. -/
def penalProvision (verifiedApplicableEdition : Prop) (contravenedSection : Nat) : Prop :=
  verifiedApplicableEdition ∧ (contravenedSection = 9 ∨ contravenedSection = 13 ∨ contravenedSection = 14)

end QuebecLaw.PetroleumProducts.LowCarbonRegulation
