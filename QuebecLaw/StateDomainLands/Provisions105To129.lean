namespace QuebecLaw.StateDomainLands.Provisions105To129

def formerLandRightContinues75 (qualifyingInstrumentOrRight formerActSection7To65
    repealed amended renewed : Prop) : Prop :=
  qualifyingInstrumentOrRight ∧ formerActSection7To65 ∧ ¬ (repealed ∨ amended ∨ renewed)

/-- Identifies a submitted plan to which the transitional deeming rules apply. -/
def qualifyingTransmittedPlan77 (transmittedAsLandUsePlan asPartOfPreparingDevelopmentPlan
    toMunicipalityOrCommunity beforeMay271987 : Prop) : Prop :=
  transmittedAsLandUsePlan ∧ asPartOfPreparingDevelopmentPlan ∧ toMunicipalityOrCommunity ∧
    beforeMay271987

def deemedSection22Approval77 (qualifyingPlan lastPlanTransmitted developmentPlanInForceOnMay271987 :
    Prop) : Prop :=
  qualifyingPlan ∧ lastPlanTransmitted ∧ developmentPlanInForceOnMay271987

def section24Excluded77 (qualifyingPlan transmittedToRegionalCountyMunicipality : Prop) : Prop :=
  qualifyingPlan ∧ transmittedToRegionalCountyMunicipality

def deemedDivisionThreePlanForForestAct77 (qualifyingPlan coveredForestActCrossReference : Prop) :
    Prop :=
  qualifyingPlan ∧ coveredForestActCrossReference

inductive PriorityInstrument78 where
  | jamesBayLandRegime
  | jamesBayNorthernQuebecAgreementApproval
  | northeasternQuebecAgreementApproval
  deriving DecidableEq

def priorityInstruments78 : List PriorityInstrument78 :=
  [.jamesBayLandRegime, .jamesBayNorthernQuebecAgreementApproval,
   .northeasternQuebecAgreementApproval]

def priorityInstrumentApplies78 (instrument : PriorityInstrument78) (relevantToFacts : Prop) :
    Prop :=
  instrument ∈ priorityInstruments78 ∧ relevantToFacts

/-- Supply dates as valid calendar dates in YYYYMMDD format. -/
def forestAmendmentEffective96 (amendingSection date : Nat) : Prop :=
  93 ≤ amendingSection ∧ amendingSection ≤ 95 ∧ 19870401 ≤ date

def formerActReferenceRedirected97 (referenceToLandsAndForestsAct : Prop) (sectionNumber : Nat) :
    Prop :=
  referenceToLandsAndForestsAct ∧
    ((1 ≤ sectionNumber ∧ sectionNumber ≤ 3) ∨ (7 ≤ sectionNumber ∧ sectionNumber ≤ 65))

inductive StatutoryMinister98 where
  | naturalResourcesAndWildlife
  deriving DecidableEq

/-- Identifies the ministerial title appearing in the archived section. -/
def ministerNamedInArchive98 : StatutoryMinister98 := .naturalResourcesAndWildlife

end QuebecLaw.StateDomainLands.Provisions105To129
