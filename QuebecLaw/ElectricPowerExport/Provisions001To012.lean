namespace QuebecLaw.ElectricPowerExport.Provisions001To012

/-- Verify the applicable statutory version and any transition for each provision. -/
structure Context where
  sectionApplies : String → Prop

inductive WaterPowerInstrument
  | lease
  | sale
  | grant

/-- Section 1. Québec title or another proprietary or statutory interest is verified. -/
def waterPowerClauseRequired (c : Context) (_instrument : WaterPowerInstrument)
    (quebecOwnsOrHasOtherRightsInWaterPowers : Prop) : Prop :=
  c.sectionApplies "1" ∧ quebecOwnsOrHasOtherRightsInWaterPowers

inductive InfrastructureInstrument
  | contract
  | permit
  | grant

inductive Infrastructure
  | transmissionLineInstallationOrPassage
  | windFarmConstruction

def infrastructureClauseRequired (c : Context) (_instrument : InfrastructureInstrument)
    (_infrastructure : Infrastructure) (onOrOverStateDomain : Prop) : Prop :=
  c.sectionApplies "2" ∧ onOrOverStateDomain

/-- Section 4. Nullity is conditioned on the Attorney General's request. -/
def nullityConditionMet (c : Context)
    (coveredInstrumentMadeOrGrantedByQuebec violationOfAct attorneyGeneralRequested : Prop) :
    Prop :=
  c.sectionApplies "4" ∧ coveredInstrumentMadeOrGrantedByQuebec ∧ violationOfAct ∧
    attorneyGeneralRequested

inductive LegacyInstrument
  | lease
  | contract
  | permit
  | grant

/-- Section 5. Dates use the calendar representation YYYYMMDD. -/
def legacyInstrumentTransitionMet (c : Context) (_instrument : LegacyInstrument)
    (inForceOnJune28_1983 : Prop) (renewalOrExtension : Option Nat) (eventDate : Nat) : Prop :=
  c.sectionApplies "5" ∧
    (inForceOnJune28_1983 →
      ∃ effectiveDate, renewalOrExtension = some effectiveDate ∧ effectiveDate ≤ eventDate)

def governmentMayAuthorizeExport (c : Context)
    (exportContract governmentDeterminedCase governmentDeterminedConditionsMet : Prop) : Prop :=
  c.sectionApplies "6" ∧ exportContract ∧ governmentDeterminedCase ∧
    governmentDeterminedConditionsMet

/-- Section 6.1. Actual cases and conditions are independently determined by the Government. -/
def hydroExportContractSubmissionRequired (c : Context)
    (hydroQuebecExportContract governmentDeterminedCase : Prop) : Prop :=
  c.sectionApplies "6.1" ∧ hydroQuebecExportContract ∧ governmentDeterminedCase

inductive TablingTrigger
  | orderPassedWhileAssemblyInSession
  | nextSessionOpenedOrSittingResumed

def hydroExportAuthorizationRequirementsMet (c : Context)
    (hydroQuebecExportContract governmentDeterminedCase authorizationGranted
     governmentDeterminedConditionsMet : Prop) : Prop :=
  hydroExportContractSubmissionRequired c hydroQuebecExportContract governmentDeterminedCase ∧
    authorizationGranted ∧ governmentDeterminedConditionsMet

/-- Section 6.2. Determine the applicable trigger from the Assembly's sitting status. -/
def exportOrderTabledOnTime (c : Context) (_trigger : TablingTrigger)
    (orderUnderSection6Or61 : Prop) (daysFromTrigger : Nat) : Prop :=
  c.sectionApplies "6.2" ∧ orderUnderSection6Or61 ∧ daysFromTrigger ≤ 15

def administrationAssignedToEnergyMinister (c : Context) : Prop :=
  c.sectionApplies "9"

end QuebecLaw.ElectricPowerExport.Provisions001To012
