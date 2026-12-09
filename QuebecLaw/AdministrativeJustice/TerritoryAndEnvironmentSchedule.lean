namespace QuebecLaw.AdministrativeJustice.TerritoryAndEnvironmentSchedule

inductive EnablingInstrument where
  | nonResidentFarmLand
  | montrealMetropolitanCommunity
  | quebecCityCharter
  | gatineauCharter
  | naturalGasStorageAndPipelines
  | culturalHeritage
  | agriculturalLandProtection
  | roadsideAdvertising
  | richelieuWatersAndWetlands
  | naturalHeritageConservation
  | environmentQuality
  | pesticides
  | watercourses
  | damSafety
  | environmentalPerformanceOfBuildings
  | roads
  | zeroEmissionMotorVehicles
  | environmentalAndDamSafetyEnforcement
  deriving DecidableEq

/-- The exact section designators are strings to preserve decimal and inserted article numbers. -/
def listedSections : EnablingInstrument → List String
  | .nonResidentFarmLand => ["34"]
  | .montrealMetropolitanCommunity => ["159.2", "159.14"]
  | .quebecCityCharter => ["104"]
  | .gatineauCharter => ["66"]
  | .naturalGasStorageAndPipelines => ["193"]
  | .culturalHeritage => ["75.2", "75.6"]
  | .agriculturalLandProtection => ["21.1"]
  | .roadsideAdvertising => ["10.1"]
  | .richelieuWatersAndWetlands => ["9"]
  | .naturalHeritageConservation => ["24", "65"]
  | .environmentQuality => ["31.100", "118.12"]
  | .pesticides => ["68"]
  | .watercourses => ["84.10"]
  | .damSafety => ["2.3", "14", "34.2", "35.4"]
  | .environmentalPerformanceOfBuildings => ["12", "13"]
  | .roads => ["27"]
  | .zeroEmissionMotorVehicles => ["30", "31"]
  | .environmentalAndDamSafetyEnforcement => ["41", "65", "84"]

inductive ChallengedAct where
  | decision
  | order
  | other
  deriving DecidableEq

inductive Authority where
  | agriculturalLandProtectionCommission
  | montrealMetropolitanCommunity
  | quebecCity
  | gatineauCity
  | transportMinister
  | environmentMinister
  | executiveCommittee
  | departmentHead
  | officer
  | other
  deriving DecidableEq

/-- The schedule's named-decision-maker restrictions supplement the enabling
    provision. Delegation is supplied as a fact for the particular act. -/
def authorityAndActMatch (authority : Authority) (act : ChallengedAct)
    (validDelegation : Prop) : EnablingInstrument → Prop
  | .nonResidentFarmLand =>
    authority = .agriculturalLandProtectionCommission ∧ act = .decision
  | .montrealMetropolitanCommunity =>
    (act = .decision ∨ act = .order) ∧
      (authority = .montrealMetropolitanCommunity ∨
        (validDelegation ∧ (authority = .departmentHead ∨ authority = .officer)))
  | .quebecCityCharter =>
    (act = .decision ∨ act = .order) ∧
      (authority = .quebecCity ∨
        (validDelegation ∧ (authority = .executiveCommittee ∨ authority = .departmentHead)))
  | .gatineauCharter =>
    (act = .decision ∨ act = .order) ∧
      (authority = .gatineauCity ∨
        (validDelegation ∧ (authority = .executiveCommittee ∨ authority = .departmentHead)))
  | .agriculturalLandProtection =>
    authority = .agriculturalLandProtectionCommission ∧ (act = .decision ∨ act = .order)
  | .roadsideAdvertising => authority = .transportMinister ∧ act = .decision
  | .richelieuWatersAndWetlands | .naturalHeritageConservation | .environmentQuality | .pesticides =>
    authority = .environmentMinister ∧ (act = .decision ∨ act = .order)
  | _ => True

/-- The two identified paragraphs carry explicit archived commencement dates. -/
def commencementConditionMet (date : Nat) : EnablingInstrument → Prop
  | .quebecCityCharter => 20020101 ≤ date
  | .damSafety => 20020411 ≤ date
  | _ => True

/-- Schedule III jurisdiction, conditional on the proceeding actually being
    brought under a listed provision. Substantive admissibility is external. -/
def divisionJurisdiction (instrument : EnablingInstrument) (sectionNumber : String)
    (authority : Authority) (act : ChallengedAct) (date : Nat)
    (validDelegation broughtUnderEnablingProvision : Prop) : Prop :=
  sectionNumber ∈ listedSections instrument ∧ commencementConditionMet date instrument ∧
    broughtUnderEnablingProvision ∧
    authorityAndActMatch authority act validDelegation instrument

end QuebecLaw.AdministrativeJustice.TerritoryAndEnvironmentSchedule
