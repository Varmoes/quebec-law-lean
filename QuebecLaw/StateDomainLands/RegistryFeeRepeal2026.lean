namespace QuebecLaw.StateDomainLands.RegistryFeeRepeal2026

def revokedOrder : String := "235-89"

def publicationDate : Nat := 20260401

/-- Fifteenth day following publication, encoded as YYYYMMDD. -/
def commencementDate : Nat := 20260416

def commencedBy (date : Nat) : Prop :=
  commencementDate ≤ date

/-- The revoking clause identifies the regulation enacted by O.C. 235-89. -/
def regulationRevokedBy (enactingOrder : String) (date : Nat) : Prop :=
  enactingOrder = revokedOrder ∧ commencedBy date

end QuebecLaw.StateDomainLands.RegistryFeeRepeal2026
