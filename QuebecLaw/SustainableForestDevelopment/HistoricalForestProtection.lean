namespace QuebecLaw.SustainableForestDevelopment.HistoricalForestProtection

/-- The historic 100% exception is inclusive at both endpoints.
    The input uses a verified calendar date in YYYYMMDD form. -/
def archivedRefundRatePercent (date : Nat) : Nat :=
  if 20070401 ≤ date ∧ date ≤ 20110331 then 100 else 50

/-- A-18.1, r. 10, s. 1. Rate for classified expenses under s. 184. -/
def section184RefundRate (verifiedHistoricalApplicability refundableUnder184 : Prop)
    (date percent : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ refundableUnder184 ∧
    percent = archivedRefundRatePercent date

/-- A-18.1, r. 10, s. 2. Rate for classified expenses under s. 200. -/
def section200RefundRate (verifiedHistoricalApplicability refundableUnder200 : Prop)
    (date percent : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ refundableUnder200 ∧
    percent = archivedRefundRatePercent date

/-- A-18.1, r. 10, s. 3. Classified legal conditions for the s. 190 permit. -/
def forestFirePermitAvailable
    (verifiedHistoricalApplicability onsiteEquipmentComplies materialArrangementComplies
      separationComplies blueberryConditionsApplicable blueberryConditionsComply : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ onsiteEquipmentComplies ∧ materialArrangementComplies ∧
    separationComplies ∧ (blueberryConditionsApplicable → blueberryConditionsComply)

/-- A-18.1, r. 10, s. 4. Compliance for a site within the archived F-4.1, s. 139 reference. -/
def wasteSiteProtectionCompliant
    (verifiedHistoricalApplicability siteCovered perimeterComplies containmentComplies
      rangerRequestAndForestDanger disposalDirectionSatisfied : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ siteCovered ∧ perimeterComplies ∧ containmentComplies ∧
    (rangerRequestAndForestDanger → disposalDirectionSatisfied)

/-- A-18.1, r. 10, s. 5. Classified safety controls and inspection access. -/
def machineryInspectionRequired
    (verifiedHistoricalApplicability coveredOwnerOrOperator machineryUsedInForest : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ coveredOwnerOrOperator ∧ machineryUsedInForest

/-- A-18.1, r. 10, s. 6. Core contents and prescribed form of a protection plan. -/
def protectionPlanCompliant
    (verifiedHistoricalApplicability coveredForestWork sentToMinister usedMinisterForm
      parties workDescription protectionOrganization budgetEstimates : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ coveredForestWork ∧ sentToMinister ∧ usedMinisterForm ∧
    parties ∧ workDescription ∧ protectionOrganization ∧ budgetEstimates

end QuebecLaw.SustainableForestDevelopment.HistoricalForestProtection
