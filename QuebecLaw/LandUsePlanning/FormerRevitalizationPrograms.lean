namespace QuebecLaw.LandUsePlanning.FormerRevitalizationPrograms

/-- 2023, c. 12, s. 136. Dates are validated civil dates in YYYYMMDD form. -/
def formerProgramMayBeAdopted (date : Nat) (localMunicipality satisfiesFormerSection85_2 : Prop) :
    Prop :=
  20230601 ≤ date ∧ date < 20230901 ∧ localMunicipality ∧ satisfiesFormerSection85_2

/-- 2023, c. 12, s. 137. The rule preserves an already effective former program. -/
def formerProgramRemainsInForce (adoptedUnderFormerSection85_2 inForceSeptember1_2023
    subsequentlyRepealed : Prop) : Prop :=
  adoptedUnderFormerSection85_2 ∧ inForceSeptember1_2023 ∧ ¬ subsequentlyRepealed

end QuebecLaw.LandUsePlanning.FormerRevitalizationPrograms
