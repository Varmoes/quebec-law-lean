/-! Partial historical electoral region rules for C-26, r. 310. -/
namespace QuebecLaw.ProfessionalCode.HistoricalUrbanPlannerElectoralRegions

structure HistoricalContext where
  date : Nat
  archivedVersionApplies : Prop

/-- The verified version is an input, including any application to older elections. -/
def HistoricalContext.applies (c : HistoricalContext) : Prop :=
  c.date < 20230119 ∧ c.archivedVersionApplies

/-- The electoral regions named by section 1. -/
inductive ElectoralRegion where
  | east
  | west
  | centre
  | montreal
  deriving DecidableEq

/-- Section 2. Administrative region codes listed under D-11, r. 1. -/
def ElectoralRegion.administrativeRegions : ElectoralRegion → List Nat
  | .east => [1, 2, 3, 9, 11, 12]
  | .west => [7, 8, 10, 13, 14, 15]
  | .centre => [4, 5, 16]
  | .montreal => [6]

def administrativeRegionAssigned (c : HistoricalContext) (administrativeCode : Nat)
    (region : ElectoralRegion) : Prop :=
  c.applies ∧ administrativeCode ∈ region.administrativeRegions

/-- Statutory regional director allocation. -/
def ElectoralRegion.seats : ElectoralRegion → Nat
  | .east => 2
  | .west => 1
  | .centre => 1
  | .montreal => 2

def regionalSeatsCompliant (c : HistoricalContext) (region : ElectoralRegion) (count : Nat) :
    Prop :=
  c.applies ∧ count = region.seats

inductive PresidencyElectionMethod where
  | universalVote | voteOfElectedDirectors
  deriving DecidableEq

/-- Section 4. Board count includes the president. -/
def boardSizeCompliant (c : HistoricalContext) (method : PresidencyElectionMethod)
    (size : Nat) : Prop :=
  c.applies ∧ size = (match method with
    | .universalVote => 9
    | .voteOfElectedDirectors => 8)

/-- Section 5. Express replacement of R.R.Q., 1981, c. C-26, r. 203. -/
def replacesPriorElectoralRegionsRegulation (c : HistoricalContext) : Prop := c.applies

end QuebecLaw.ProfessionalCode.HistoricalUrbanPlannerElectoralRegions
