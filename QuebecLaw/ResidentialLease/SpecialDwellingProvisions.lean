namespace QuebecLaw.ResidentialLease

inductive TimelySubleasedDwellingResponse where
  | refusesTermination
  | willVacate
  | none
  deriving Repr, DecidableEq

inductive Article1944_1ResponseEffect where
  | refusedTermination
  | willVacate
  | awaitingResponse
  | deemedRefusalToVacate
  deriving Repr, DecidableEq

/--
Effect after receipt of a qualifying article 1944 notice for a dwelling
subleased for more than twelve months. The caller determines whether the
response was effective and whether the month from receipt has expired.
-/
def article1944_1ResponseEffect (response : TimelySubleasedDwellingResponse)
    (monthFromReceiptExpired : Bool) : Article1944_1ResponseEffect :=
  match response with
  | .refusesTermination => .refusedTermination
  | .willVacate => .willVacate
  | .none => if monthFromReceiptExpired then .deemedRefusalToVacate else .awaitingResponse

theorem article1944_1_deemedRefusal_iff (response : TimelySubleasedDwellingResponse)
    (expired : Bool) :
    article1944_1ResponseEffect response expired = .deemedRefusalToVacate ↔
      response = .none ∧ expired = true := by
  cases response <;> cases expired <;> decide

/--
Whether article 1983.1 preserves the lessee's existing right to maintain
occupancy after the owner obtains recognition. Student status is immaterial.
-/
def article1983_1PreservesOccupancyRight (ownerObtainedRecognition
    leaseConcludedBeforeRecognition heldOccupancyRight : Bool) : Bool :=
  ownerObtainedRecognition && leaseConcludedBeforeRecognition && heldOccupancyRight

theorem article1983_1_preservesOccupancyRight_iff (recognized priorLease priorRight : Bool) :
    article1983_1PreservesOccupancyRight recognized priorLease priorRight = true ↔
      recognized = true ∧ priorLease = true ∧ priorRight = true := by
  simp [article1983_1PreservesOccupancyRight, and_assoc]

end QuebecLaw.ResidentialLease
