import QuebecLaw.EnvironmentQuality.Provisions271To315

open QuebecLaw.EnvironmentQuality.Provisions271To315

example : wetlandsStartDeadlineCompliant False True True := ⟨fun _ => trivial, fun h => h trivial⟩

example : ¬ municipalPriorWorkNoticeCompliant 14 True True True False True := by
  simp [municipalPriorWorkNoticeCompliant]

example : municipalPriorWorkNoticeCompliant 0 False False False True True :=
  Or.inr ⟨trivial, trivial⟩

example : ¬ municipalityFailureImmunity True True True True := fun h => h.2.2.2 trivial

example : overallReductionTargetCompliant 3750 True True :=
  ⟨by decide, trivial, trivial⟩

example : ¬ ordinaryAllowanceMeasureAvailable True False False True 9 := by
  simp [ordinaryAllowanceMeasureAvailable]

example : immediateAllowanceSuspensionAvailable False True False :=
  Or.inr (Or.inl trivial)

example : annualEmissionsInventoryPeriod 2024 2026 := rfl
