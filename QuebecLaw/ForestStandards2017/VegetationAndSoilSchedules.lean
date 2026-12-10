import QuebecLaw.ForestStandards2017.Provisions001To028
import QuebecLaw.ForestStandards2017.Provisions029To056

namespace QuebecLaw.ForestStandards2017.VegetationAndSoilSchedules

inductive VegetationZone where
  | arctic | boreal | northTemperate
  deriving DecidableEq, Repr

/-- Schedule 1 legend. Membership of a parcel in a domain is a verified map finding. -/
inductive BioclimaticDomain where
  | herbaceousArcticTundra | shrubArcticTundra
  | forestTundra | spruceLichen | spruceMoss | firWhiteBirch
  | firYellowBirch | mapleYellowBirch | mapleBasswood | mapleBitternutHickory
  deriving DecidableEq, Repr

def BioclimaticDomain.zone : BioclimaticDomain → VegetationZone
  | .herbaceousArcticTundra | .shrubArcticTundra => .arctic
  | .forestTundra | .spruceLichen | .spruceMoss | .firWhiteBirch => .boreal
  | .firYellowBirch | .mapleYellowBirch | .mapleBasswood | .mapleBitternutHickory => .northTemperate

/-- Section 1 uses the verified northern boundary of the mapped forest tundra. -/
def scopeFromVerifiedMap (verifiedOriginalEdition : Prop) (dateYYYYMMDD : Nat)
    (stateForest atOrSouthOfMappedNorthernForestTundraBoundary : Prop) : Prop :=
  Provisions001To028.territorialScope
    (Provisions001To028.originalEditionApplies verifiedOriginalEdition dateYYYYMMDD)
    stateForest atOrSouthOfMappedNorthernForestTundraBoundary

/-- Schedule 3 reproduces the listed ecological type and subregion pairings.
    The repeated 6iT entry in each of RE39 and RS39 contributes one membership. -/
def listedSubregions : String → List String
  | "FC10" => ["2aT"]
  | "FE30" => ["2bT", "4cT"]
  | "FE31" => ["3aS", "4bT", "4cM", "4dT"]
  | "FE35" => ["4cM"]
  | "FE40" => ["4dM"]
  | "FE42" | "FE50" => ["2bT"]
  | "FE60" => ["2aT", "3cM"]
  | "FO14" => ["1aT"]
  | "FO18" => ["3aM", "3bM"]
  | "MF14" => ["1aT", "2aT", "3cT"]
  | "MJ11" => ["3cS", "3cT", "4aT"]
  | "MJ14" => ["3cT"]
  | "MS11" => ["4dM"]
  | "MJ26" => ["4cT"]
  | "MJ21" => ["3cM", "4bT"]
  | "MS20" => ["3cM"]
  | "MS21" => ["3aM", "6dT"]
  | "RC38" => ["3bM"]
  | "RE24" => ["3cS"]
  | "RE39" =>
      ["1aT", "2aT", "2bT", "2cT", "3aM", "3aS", "3aT", "3bM",
       "3bT", "3cM", "3cS", "3cT", "3dM", "3dT", "4aT", "4bM",
       "4bS", "4bT", "4cM", "4cT", "4dM", "4dT", "4eT", "4fS", "4fT",
       "4gT", "4hT", "5aT", "5bT", "5cM", "5cS", "5cT", "5dM", "5dT",
       "5eS", "5eT", "5fS", "5fT", "5gT", "5hT", "5jT", "6aT", "6bT",
       "6cT", "6dT", "6eT", "6fT", "6gT", "6hT", "6iS", "6iT", "6jS",
       "6jT", "6kT", "6mT", "6nT", "6pT"]
  | "RP14" => ["2aT"]
  | "RS11" => ["3cM"]
  | "RS14" => ["3cT"]
  | "RS39" =>
      ["1aT", "2aT", "2bT", "2cT", "3aM", "3aS", "3aT", "3bM",
       "3bT", "3cM", "3cS", "3cT", "3dM", "3dT", "4aT", "4bM",
       "4bS", "4bT", "4cM", "4cT", "4dM", "4dT", "4eT", "4gT", "4hT",
       "5aT", "5bT", "5cM", "5cS", "5cT", "5dM", "5dT", "5eT", "5fS",
       "5fT", "5gT", "5hT", "5iS", "5iT", "5jT", "6aT", "6cT", "6dT",
       "6eT", "6fT", "6gT", "6hT", "6iS", "6iT", "6jS", "6jT", "6kT",
       "6mT", "6nT", "6pT"]
  | "RT10" | "RT12" => ["3cS"]
  | "RT11" => ["3cM"]
  | _ => []

def listedSoilFertilitySite (ecologicalSubregion ecologicalType : String) : Bool :=
  (listedSubregions ecologicalType).contains ecologicalSubregion

/-- Section 46 and Schedule 3. Verification of stand classification and scope precedes lookup. -/
def branchesMustRemainNearStumps (verifiedOriginalEdition : Prop) (dateYYYYMMDD : Nat)
    (verifiedCoveredForestStand : Prop) (ecologicalSubregion ecologicalType : String) : Prop :=
  Provisions029To056.branchRetentionRequired
    (Provisions001To028.originalEditionApplies verifiedOriginalEdition dateYYYYMMDD)
    (verifiedCoveredForestStand ∧ listedSoilFertilitySite ecologicalSubregion ecologicalType = true)

end QuebecLaw.ForestStandards2017.VegetationAndSoilSchedules
