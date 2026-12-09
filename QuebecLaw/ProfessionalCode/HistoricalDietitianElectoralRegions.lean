/-! Partial historical electoral region rules for C-26, r. 106. -/
namespace QuebecLaw.ProfessionalCode.HistoricalDietitianElectoralRegions

structure HistoricalContext where
  date : Nat
  archivedVersionApplies : Prop

/-- The verified version is an input, including any application to older elections. -/
def HistoricalContext.applies (c : HistoricalContext) : Prop :=
  c.date < 20181220 ∧ c.archivedVersionApplies

/-- The electoral regions named by section 1. -/
inductive ElectoralRegion where
  | basSaintLaurentAndGaspesieIlesDeLaMadeleine
  | saguenayLacSaintJean
  | capitaleNationaleChaudiereAppalachesAndCoteNord
  | mauricieAndCentreDuQuebec
  | estrie
  | monteregie
  | montreal
  | lavalLaurentidesAndLanaudiere
  | outaouais
  | abitibiTemiscamingueAndNordDuQuebec
  deriving DecidableEq

/-- Section 2. Administrative region codes listed under D-11, r. 1. -/
def ElectoralRegion.administrativeRegions : ElectoralRegion → List Nat
  | .basSaintLaurentAndGaspesieIlesDeLaMadeleine => [1, 11]
  | .saguenayLacSaintJean => [2]
  | .capitaleNationaleChaudiereAppalachesAndCoteNord => [3, 9, 12]
  | .mauricieAndCentreDuQuebec => [4]
  | .estrie => [5]
  | .monteregie => [16]
  | .montreal => [6]
  | .lavalLaurentidesAndLanaudiere => [13, 14, 15]
  | .outaouais => [7]
  | .abitibiTemiscamingueAndNordDuQuebec => [8, 10]

def administrativeRegionAssigned (c : HistoricalContext) (administrativeCode : Nat)
    (region : ElectoralRegion) : Prop :=
  c.applies ∧ administrativeCode ∈ region.administrativeRegions

/-- Statutory regional director allocation. -/
def ElectoralRegion.seats : ElectoralRegion → Nat
  | .basSaintLaurentAndGaspesieIlesDeLaMadeleine => 1
  | .saguenayLacSaintJean => 1
  | .capitaleNationaleChaudiereAppalachesAndCoteNord => 2
  | .mauricieAndCentreDuQuebec => 1
  | .estrie => 1
  | .monteregie => 1
  | .montreal => 3
  | .lavalLaurentidesAndLanaudiere => 1
  | .outaouais => 1
  | .abitibiTemiscamingueAndNordDuQuebec => 1

def regionalSeatsCompliant (c : HistoricalContext) (region : ElectoralRegion) (count : Nat) :
    Prop :=
  c.applies ∧ count = region.seats

/-- Section 3. The original region remains represented until that mandate expires.
The caller independently verifies applicability of the transitional text. -/
def continuesRepresentingOriginalRegion (c : HistoricalContext)
    (electionDate : Nat) (originalRegionStillRepresented mandateUnexpired : Prop) : Prop :=
  c.applies ∧ electionDate < 19950216 ∧ originalRegionStillRepresented ∧ mandateUnexpired

/-- Section 4. Express replacement of R.R.Q., 1981, c. C-26, r. 76. -/
def replacesPriorElectoralRegionsRegulation (c : HistoricalContext) : Prop := c.applies

end QuebecLaw.ProfessionalCode.HistoricalDietitianElectoralRegions
