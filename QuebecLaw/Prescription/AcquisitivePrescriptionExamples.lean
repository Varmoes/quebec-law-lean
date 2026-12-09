import QuebecLaw.Prescription.AcquisitivePrescription

namespace QuebecLaw.Prescription

example : Article2910RightKind.ownership.acquirableThroughPossession = true := by decide
example : Article2910RightKind.dismembermentOfOwnership.acquirableThroughPossession = true :=
  by decide
example : Article2910RightKind.other.acquirableThroughPossession = false := by decide
example : article2911PossessionQualifies false = false := rfl
example : Article2912SuccessorTitle.particular.possessionEffect = .mayJoinPossessionToPredecessors :=
  rfl
example : Article2912SuccessorTitle.universal.possessionEffect = .continuesPredecessorsPossession :=
  rfl
example : Article2912SuccessorTitle.general.possessionEffect = .continuesPredecessorsPossession :=
  rfl
example : article2913DetentionCanGroundPrescription true = false := rfl
example : article2914EffectiveFrom (some .titleFromThirdPerson) (some 12) = some 12 := rfl
example : article2914EffectiveFrom (some .actIncompatibleWithPrecariousHolding) none = none := rfl
example : article2914EffectiveFrom none (some 12) = none := rfl
example : article2915ThirdPersonMayPrescribeAgainstOwner true true = true := rfl
example : article2915ThirdPersonMayPrescribeAgainstOwner false true = false := rfl

example : Article2916PossessorRole.institute.barredBeforeOpening false = true := by decide
example : Article2916PossessorRole.universalSuccessorOfInstitute.barredBeforeOpening true =
    false := by decide
example : Article2916PossessorRole.other.barredBeforeOpening false = false := by decide
example : article2917AcquisitivePeriod none = ⟨10, .years⟩ := rfl
example : article2917AcquisitivePeriod (some ⟨3, .years⟩) = ⟨3, .years⟩ := rfl

example : article2918ConditionsMetForJudicialRoute true true 10 = true := by decide
example : article2918ConditionsMetForJudicialRoute true true 9 = false := by decide
example : article2918ConditionsMetForJudicialRoute true false 15 = false := by decide

example : article2919MayAcquireMovable true 3 = true := by decide
example : article2919MayAcquireMovable true 2 = false := by decide
example : article2919MayAcquireMovable false 3 = false := by decide
example : article2919RevindicationAvailableWithinPeriod false 2 = true := by decide
example : article2919RevindicationAvailableWithinPeriod false 3 = false := by decide
example : article2919RevindicationAvailableWithinPeriod true 2 = false := by decide

example : article2920GoodFaithRequirementMet true [true, true] = true := rfl
example : article2920GoodFaithRequirementMet true [true, false] = false := rfl
example : article2920GoodFaithRequirementMet false [] = false := rfl

end QuebecLaw.Prescription
