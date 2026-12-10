namespace QuebecLaw.MedicalAct.ElectionRegions

/-- Independently confirm that the historical regulation applies to the question. -/
def inHistoricalEdition (verified : Prop) (rule : Prop) : Prop :=
  verified ∧ rule

inductive Region where
  | basSaintLaurentGaspesie
  | saguenayCoteNordNordDuQuebec
  | quebec
  | chaudiereAppalaches
  | mauricieCentreDuQuebec
  | estrie
  | montreal
  | monteregie
  | outaouaisAbitibiTemiscamingue
  | laval
  | lanaudiereLaurentides
  deriving DecidableEq, Repr

/-- M-9, r. 29, s. 1. Historical director count by electoral region. -/
def directors : Region → Nat
  | .montreal => 8
  | .quebec | .monteregie => 2
  | _ => 1

/-- M-9, r. 29, s. 2. Administrative region numbers in the referenced decree. -/
def administrativeRegions : Region → List Nat
  | .basSaintLaurentGaspesie => [1, 11]
  | .saguenayCoteNordNordDuQuebec => [2, 9, 10]
  | .quebec => [3]
  | .chaudiereAppalaches => [12]
  | .mauricieCentreDuQuebec => [4, 17]
  | .estrie => [5]
  | .montreal => [6]
  | .monteregie => [16]
  | .outaouaisAbitibiTemiscamingue => [7, 8]
  | .laval => [13]
  | .lanaudiereLaurentides => [14, 15]

/-- M-9, r. 29, ss. 3–4. The first Wednesday in October of the given year
for each cohort. Montérégie had one seat in each cohort. -/
def seatsFirstElectedInOctober (region : Region) (year : Nat) : Nat :=
  match region with
  | .montreal | .laval => if year = 1998 then directors region else 0
  | .monteregie => if year = 1996 ∨ year = 1998 then 1 else 0
  | _ => if year = 1996 then directors region else 0

end QuebecLaw.MedicalAct.ElectionRegions
