namespace QuebecLaw.SustainableForestDevelopment.HistoricalForestRoyaltiesLate

/-- A-18.1, r. 11 was replaced on August 16, 2018. A caller must establish
    that this historical text governs the transaction, including any applicable
    transitional provisions. -/
structure HistoricalContext where
  archivedVersionApplies : Prop

/-- Section 10.1. Supply the verified area in hundredths of a hectare. -/
def qualifiesAsForestManagementSector (context : HistoricalContext)
    (treatedInRelevantYear : Prop) (areaHundredthsOfHectare : Nat) : Prop :=
  context.archivedVersionApplies ∧ treatedInRelevantYear ∧ areaHundredthsOfHectare ≤ 25000

/-- Section 10.2. The apprentice alternative requires qualified supervision. -/
def scheduleIITreatmentValueAttributed (context : HistoricalContext)
    (listedAcceptedAndAdmissible certifiedMarker apprenticeCard supervisedByCertifiedJourneyman :
      Prop) : Prop :=
  context.archivedVersionApplies ∧ listedAcceptedAndAdmissible ∧
    (certifiedMarker ∨ (apprenticeCard ∧ supervisedByCertifiedJourneyman))

/-- Section 10.3. These findings concern legal treatment classification and certification. -/
def noncommercialTreatmentValueAttributed (context : HistoricalContext)
    (qualifyingNoncommercialWorkAcceptedAndAdmissible certifiedEnterprise
      enterpriseHasCertificationApplicationAttestation : Prop) : Prop :=
  context.archivedVersionApplies ∧ qualifyingNoncommercialWorkAcceptedAndAdmissible ∧
    (certifiedEnterprise ∨ enterpriseHasCertificationApplicationAttestation)

structure ExpenseComparison where
  authorizedCost : Nat
  actualCost : Nat

def lesserCost (cost : ExpenseComparison) : Nat :=
  min cost.authorizedCost cost.actualCost

/-- Sections 11 and 11.1 require an individual execution-cost comparison and a
    separate aggregate planning-cost comparison. Order rates times verified
    quantities are already included in the authorized cost inputs. -/
def aggregateCappedCosts (executionCosts : List ExpenseComparison)
    (planningAndMonitoring : ExpenseComparison) : Nat :=
  (executionCosts.map lesserCost).sum + lesserCost planningAndMonitoring

/-- Section 11. The equality keeps the 90% ratio exact and leaves rounding open. -/
def annualYieldTreatmentValueMatches (context : HistoricalContext)
    (acceptedAdmissibleAnnualYieldTreatment : Prop)
    (executionCosts : List ExpenseComparison) (planningAndMonitoring : ExpenseComparison)
    (credit : Nat) : Prop :=
  context.archivedVersionApplies ∧ acceptedAdmissibleAnnualYieldTreatment ∧
    100 * credit = 90 * aggregateCappedCosts executionCosts planningAndMonitoring

/-- Section 11.1. The cost cap for other qualifying activities has no 90% multiplier. -/
def otherEligibleActivityValueMatches (context : HistoricalContext)
    (otherActivityAcceptedAndAdmissible : Prop) (executionCosts : List ExpenseComparison)
    (planningAndMonitoring : ExpenseComparison) (credit : Nat) : Prop :=
  context.archivedVersionApplies ∧ otherActivityAcceptedAndAdmissible ∧
    credit = aggregateCappedCosts executionCosts planningAndMonitoring

/-- Section 11.2. Classifications are accounting categories, supplied independently
    of the calculation. -/
inductive CostComponent
  | carryingOut
  | planningAndMonitoring
  deriving DecidableEq

inductive ExpenseCategory
  | executionLabor
  | onSiteWorkerSupervision
  | contractPreparation
  | pretreatmentInventoryAndIdentification
  | generalSupervisionAndQualityMonitoring
  | posttreatmentInventoryAndSurvey
  | mappingAndReporting
  deriving DecidableEq

def expenseComponent : ExpenseCategory → CostComponent
  | .executionLabor | .onSiteWorkerSupervision => .carryingOut
  | .contractPreparation | .pretreatmentInventoryAndIdentification
  | .generalSupervisionAndQualityMonitoring | .posttreatmentInventoryAndSurvey
  | .mappingAndReporting => .planningAndMonitoring

def expenseHasComponent (context : HistoricalContext) (category : ExpenseCategory)
    (component : CostComponent) : Prop :=
  context.archivedVersionApplies ∧ expenseComponent category = component

/-- Section 11.3. The expense list accompanies the report under former s. 70. -/
def expenseListComplies (context : HistoricalContext) (submittedWithSection70Report
    separatesExecutionPlanningAndMonitoring approvedByAccountantInProfessionalOrder
    usesMinisterialFormAndTenor : Prop) : Prop :=
  context.archivedVersionApplies ∧ submittedWithSection70Report ∧
    separatesExecutionPlanningAndMonitoring ∧ approvedByAccountantInProfessionalOrder ∧
    usesMinisterialFormAndTenor

/-- Section 11.4. Dates, index calculations and publication are verified inputs. -/
def annualValuationProceduralRequirements (context : HistoricalContext)
    (fixedOnApril1 componentsStatedInMinisterialOrder adjustedQuarterlyByFuelPriceIndex
      publishedInPartOneOfGazette : Prop) : Prop :=
  context.archivedVersionApplies ∧ fixedOnApril1 ∧ componentsStatedInMinisterialOrder ∧
    adjustedQuarterlyByFuelPriceIndex ∧ publishedInPartOneOfGazette

/-- Section 12. The caps apply only to activities under a qualifying concluded protocol. -/
def experimentalCreditWithinLimits (context : HistoricalContext)
    (qualifyingConcludedProtocol : Prop) (ordinaryValue increasedValue firstCredit : Nat) : Prop :=
  context.archivedVersionApplies ∧ qualifyingConcludedProtocol ∧ ordinaryValue ≤ increasedValue ∧
    2 * increasedValue ≤ 3 * ordinaryValue ∧ 4 * firstCredit ≤ 3 * increasedValue

/-- Section 13. Applies in the private-forest case when the prescribed list supplies costs. -/
def privateForestThirdPartyActivityValueMatches (context : HistoricalContext)
    (qualifyingAgreementAndActivity rateListApplies : Prop)
    (listedExecutionCost listedTechnicalCost admissibleValue : Nat) : Prop :=
  context.archivedVersionApplies ∧ qualifyingAgreementAndActivity ∧ rateListApplies ∧
    5 * admissibleValue = 4 * (listedExecutionCost + listedTechnicalCost)

def thirdPartyInitialCreditWithinLimit (context : HistoricalContext)
    (proofOfPaymentSubmitted : Prop) (admissibleValue firstCredit : Nat) : Prop :=
  context.archivedVersionApplies ∧ proofOfPaymentSubmitted ∧ 4 * firstCredit ≤ 3 * admissibleValue

/-- Section 15. The single or joint filing details remain supplied as verified facts. -/
def progressReportRequirements (context : HistoricalContext)
    (approvedByForestEngineer containsActivityCostAndProviderInformation identifiesMunicipalities
      containsContractDeclarationAndRequiredJointFilingDetails : Prop) : Prop :=
  context.archivedVersionApplies ∧ approvedByForestEngineer ∧
    containsActivityCostAndProviderInformation ∧ identifiesMunicipalities ∧
    containsContractDeclarationAndRequiredJointFilingDetails

/-- Section 16. Use a valid calendar date encoded YYYYMMDD. -/
def managementUnitReferenceMeansCommonArea (context : HistoricalContext)
    (activityDate : Nat) : Prop :=
  context.archivedVersionApplies ∧ activityDate < 20060401

end QuebecLaw.SustainableForestDevelopment.HistoricalForestRoyaltiesLate
