namespace QuebecLaw.SustainableForestDevelopment.HistoricalForestRoyaltiesEarly

/-- Confirm independently that this text applies to the event and provision.
    The replacement date is a cutoff, with no inferred retroactive start date. -/
def historicalApplicability (verifiedApplicableVersion : Prop) (eventDateYYYYMMDD : Nat) :
    Prop :=
  verifiedApplicableVersion ∧ eventDateYYYYMMDD < 20180816

/-- Section 1. The numbered zones support the general tariff, subject to named exceptions. -/
def generalZonesApply (historical coveredTariff excludedPermitRate : Prop) : Prop :=
  historical ∧ coveredTariff ∧ ¬ excludedPermitRate

def generalTariffZoneCount : Nat := 187

/-- Section 2. Annual valuation and quarterly rate adjustment and publication baseline. -/
def standingTimberRateProcessComplies (historical valuedApril1ByZoneSpeciesAndQuality
    parityComparisonInDollarsPerCubicMetre quarterlyIndexAdjustment gazettePublication : Prop) :
    Prop :=
  historical ∧ valuedApril1ByZoneSpeciesAndQuality ∧ parityComparisonInDollarsPerCubicMetre ∧
    quarterlyIndexAdjustment ∧ gazettePublication

/-- Section 3. Fixed dollar rate per green metric ton for the qualifying permit and species. -/
def canadianYewRateApplies (historical qualifyingProcessingSupplyPermit canadianYew : Prop) :
    Prop :=
  historical ∧ qualifyingProcessingSupplyPermit ∧ canadianYew

def canadianYewDollarsPerGreenMetricTon : Nat := 200

inductive SugarBushZone where
  | one | two | three | four | five | six | seven
  deriving DecidableEq

/-- Section 4. Published amounts per hectare in this edition, before any further adjustment. -/
def archivedSugarBushDollarsPerHectare : SugarBushZone → Nat
  | .one => 121
  | .two | .three => 93
  | .four => 84
  | .five | .six => 65
  | .seven => 56

def sugarBushAreaRateApplies (historical qualifyingAcericulturalManagementPermit : Prop) : Prop :=
  historical ∧ qualifyingAcericulturalManagementPermit

inductive SugarBushTimberDues where
  | exempt | domesticHeatingRate | otherUseRate
  deriving DecidableEq

/-- Section 4. Classification after verifying the silvicultural work and applicable version. -/
def sugarBushTimberDuesClass (usedInAcericulturalActivities intendedForDomesticHeating : Bool) :
    SugarBushTimberDues :=
  if usedInAcericulturalActivities then .exempt
  else if intendedForDomesticHeating then .domesticHeatingRate
  else .otherUseRate

/-- Section 5. Archived rate and the amount to which the specified CPI change is applied. -/
def archivedDomesticFirewoodCentsPerApparentCubicMetre : Nat := 140

def domesticFirewoodIndexingBaseCents : Nat := 115

/-- Section 5. Input represents a pre-rounding indexed rate exactly in thousandths of a dollar.
    Output is in cents. The three cutoffs are three and eight cents above the lower dime. -/
def roundedDomesticFirewoodCents (indexedThousandths : Nat) : Nat :=
  let lowerDimeInCents := 10 * (indexedThousandths / 100)
  let fraction := indexedThousandths % 100
  if fraction < 30 then lowerDimeInCents
  else if fraction < 80 then lowerDimeInCents + 5
  else lowerDimeInCents + 10

def domesticFirewoodRateApplies (historical permitForDomesticFirewood : Prop) : Prop :=
  historical ∧ permitForDomesticFirewood

/-- Section 6. Listed permit routes refer to the timber supply and processing-plant rate. -/
def referenceSupplyRateApplies (historical coveredPurposeManagementPermit
    coveredPlantOperatorHarvestingUnderSupplyPermit : Prop) : Prop :=
  historical ∧ (coveredPurposeManagementPermit ∨ coveredPlantOperatorHarvestingUnderSupplyPermit)

/-- Section 7. Annual dues become payable on presentation of the Minister's invoice. -/
def shrubsPermitDuesPayable (historical qualifyingSection3Permit ministerInvoicePresented :
    Prop) : Prop :=
  historical ∧ qualifyingSection3Permit ∧ ministerInvoicePresented

/-- Section 8. The two statutory annual installment dates, as month and day. -/
def sugarBushInstallmentMonthDays : List (Nat × Nat) := [(1, 31), (7, 31)]

def sugarBushInstallmentsComply (historical qualifyingSugarBushPermit equalInstallments : Prop)
    (installmentMonthDays : List (Nat × Nat)) : Prop :=
  historical ∧ qualifyingSugarBushPermit ∧ equalInstallments ∧
    installmentMonthDays = sugarBushInstallmentMonthDays

/-- Section 9. Dues for the domestic firewood permit are payable on issuance. -/
def domesticFirewoodDuesPayable (historical qualifyingSection5Permit permitIssued : Prop) : Prop :=
  historical ∧ qualifyingSection5Permit ∧ permitIssued

/-- Section 10. The exception uses the volume authorized, with two exclusions. -/
def smallHarvestPaymentRoute (historical otherManagementPermitOrAuthorizedMiningRight
    processingPlantSupplyPermit coveredSection14_3Dues : Prop) (authorizedCubicMetres : Nat) :
    Prop :=
  historical ∧ otherManagementPermitOrAuthorizedMiningRight ∧ ¬ processingPlantSupplyPermit ∧
    ¬ coveredSection14_3Dues ∧ authorizedCubicMetres < 500

def smallHarvestDuesPayable (smallHarvestRoute paymentRequested permitOrAuthorizationIssued
    ministerInvoicePresented : Prop) : Prop :=
  smallHarvestRoute ∧ (paymentRequested ∨ permitOrAuthorizationIssued ∨ ministerInvoicePresented)

def ordinaryHarvestDuesPayable (historical otherManagementPermitOrAuthorizedMiningRight
    smallHarvestRoute monthlyMinisterInvoiceBasedOnScalingOrInventoryPresented : Prop) :
    Prop :=
  historical ∧ otherManagementPermitOrAuthorizedMiningRight ∧ ¬ smallHarvestRoute ∧
    monthlyMinisterInvoiceBasedOnScalingOrInventoryPresented

end QuebecLaw.SustainableForestDevelopment.HistoricalForestRoyaltiesEarly
