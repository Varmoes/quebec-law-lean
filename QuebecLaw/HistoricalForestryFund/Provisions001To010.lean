namespace QuebecLaw.HistoricalForestryFund.Provisions001To010

/-- Pair the archive's repeal cutoff with independent confirmation of the applicable version. -/
def historicalApplicability (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) : Prop :=
  verifiedApplicableVersion ∧ dateYYYYMMDD < 19931213

/-- Section 1. The named special fund exists under this historical text. -/
def forestryFundEstablished (historical : Prop) : Prop := historical

/-- Section 2. Both payment streams are prescribed sources. -/
def statutoryFundingSource (historical forestsMinisterSection6Receipts
    financeMinisterPaymentFromAnnualLegislativeVote : Prop) : Prop :=
  historical ∧ (forestsMinisterSection6Receipts ∨ financeMinisterPaymentFromAnnualLegislativeVote)

/-- Section 3. The Finance Minister manages the fund. -/
def responsibleForFundManagement (historical isFinanceMinister : Prop) : Prop :=
  historical ∧ isFinanceMinister

/-- Section 4. The fund and its earnings finance public forest-land works for permanent supply. -/
def fundExpenditureWithinPurpose (historical coveredPublicForestLand
    workMaintainsImprovesOrIncreasesWoodProduction permanentSupplyPurpose : Prop) : Prop :=
  historical ∧ coveredPublicForestLand ∧
    workMaintainsImprovesOrIncreasesWoodProduction ∧ permanentSupplyPurpose

def interventionSelectionComplies (historical forestsMinisterChoosesNatureAndPlace
    consideredProductivityAvailabilityDistanceAndGuarantees : Prop) : Prop :=
  historical ∧ forestsMinisterChoosesNatureAndPlace ∧
    consideredProductivityAvailabilityDistanceAndGuarantees

/-- Section 5. Both ministerial request and government approval precede payment. -/
def financeMinisterPaymentRequired (historical forestsMinisterRequested governmentApproved
    neededForPlanningAndExecution : Prop) : Prop :=
  historical ∧ forestsMinisterRequested ∧ governmentApproved ∧ neededForPlanningAndExecution

/-- Section 6. Qualification accounts for the applicable archival licence/permit wording. -/
def basicLevyPayable (historical qualifyingForestActLicenceOrPermit
    holderCutWoodOnPublicLand firewoodHarvestPermit : Prop) : Prop :=
  historical ∧ qualifyingForestActLicenceOrPermit ∧ holderCutWoodOnPublicLand ∧
    ¬ firewoodHarvestPermit

def basicLevyRateWithinCap (historical : Prop) (centsPerCubicMetre : Nat) : Prop :=
  historical ∧ centsPerCubicMetre ≤ 100

def supplementaryLevyPayable (historical qualifyingForestActLicenceOrPermit
    increasedSupplyGrantedUnderApplicableLaw
    forestsMinisterConsidersAnnualRegionalPotentialAlreadyFullyGranted
    firewoodHarvestPermit : Prop) : Prop :=
  historical ∧ qualifyingForestActLicenceOrPermit ∧ increasedSupplyGrantedUnderApplicableLaw ∧
    forestsMinisterConsidersAnnualRegionalPotentialAlreadyFullyGranted ∧ ¬ firewoodHarvestPermit

/-- Section 7. The supplementary rate is based on total regional development cost. -/
def supplementaryRateBasisComplies (historical basedOnTotalDevelopmentCostInRegion : Prop) :
    Prop :=
  historical ∧ basedOnTotalDevelopmentCostInRegion

def regulationEffectiveDateComplies (historical publishedInGazette
    laterDateSpecifiedInRegulation : Prop) (gazetteDate effectiveDate : Nat) : Prop :=
  historical ∧ publishedInGazette ∧
    ((¬ laterDateSpecifiedInRegulation ∧ effectiveDate = gazetteDate) ∨
      (laterDateSpecifiedInRegulation ∧ gazetteDate < effectiveDate))

/-- Section 8. Starting fiscal year of the first report is 1984. -/
def forestReportScheduled (historical : Prop) (fiscalStartingYear : Nat) : Prop :=
  historical ∧ 1984 ≤ fiscalStartingYear ∧ (fiscalStartingYear - 1984) % 5 = 0

def forestReportTablingComplies (historical assemblyInSession tabledInSession
    tabledWithinThirtyDaysOfNextOpeningOrResumption : Prop) : Prop :=
  historical ∧
    ((assemblyInSession ∧ tabledInSession) ∨
      (¬ assemblyInSession ∧ tabledWithinThirtyDaysOfNextOpeningOrResumption))

/-- Section 10. Models the listed sections only when temporal and constitutional effect is verified. -/
def notwithstandingClauseApplies (historical constitutionalEffectVerified : Prop)
    (constitutionalSection : Nat) : Prop :=
  historical ∧ constitutionalEffectVerified ∧
    (constitutionalSection = 2 ∨ (7 ≤ constitutionalSection ∧ constitutionalSection ≤ 15))

end QuebecLaw.HistoricalForestryFund.Provisions001To010
