namespace QuebecLaw.JamesBayHarvestRights.Renewal2025

/-- The three rights identified by O.C. 1446-2025, ss. 1–3. -/
inductive Right where
  | commercialHunting
  | keepingOrBreedingSchedule9Wildlife
  | firstRefusalCategoryIIIOutfitting
  deriving DecidableEq

def enablingStatuteSection : Right → String
  | .commercialHunting => "32.1"
  | .keepingOrBreedingSchedule9Wildlife => "32.2"
  | .firstRefusalCategoryIIIOutfitting => "48"

/-- Dates are encoded as ordered YYYYMMDD values for valid calendar dates. -/
def renewalBegins : Nat := 20241110

def fifthAnniversary : Nat := 20291110

def withinRenewedPeriod (date : Nat) : Prop :=
  renewalBegins ≤ date ∧ date < fifthAnniversary

def publicationDate : Nat := 20251217

/-- Section 4: the fifteenth day after publication. -/
def regulationCommences : Nat := 20260101

def regulationCommencedBy (date : Nat) : Prop :=
  regulationCommences ≤ date

end QuebecLaw.JamesBayHarvestRights.Renewal2025
