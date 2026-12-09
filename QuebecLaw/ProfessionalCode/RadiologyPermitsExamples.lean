import QuebecLaw.ProfessionalCode.RadiologyPermits

namespace QuebecLaw.ProfessionalCode.RadiologyPermits

example : coveredOrder .podiatrists = true := rfl
example : coveredOrder .other = false := rfl
example : minimumHours .radiobiology = 25 := rfl

example : recentTraining 2019 2024 := by
  unfold recentTraining
  decide

example : ¬ recentTraining 2018 2024 := by
  unfold recentTraining
  decide

example : examPassed (fun _ _ => True) (fun _ _ => 3) (fun _ _ => 5) := by
  intro _ _ _
  change (0 < 5 ∧ 3 ≤ 5 ∧ 60 * 5 ≤ 100 * 3)
  decide

example : ¬ examPassed (fun _ _ => True) (fun _ _ => 59) (fun _ _ => 100) := by
  intro passed
  have bounds := passed .radiobiology .written True.intro
  have impossible : ¬ (60 * 100 ≤ 100 * 59) := by decide
  exact impossible bounds.2.2

example : cycleStartsIn 2024 := by
  unfold cycleStartsIn
  decide

example : ¬ examSuspensionContinues True False True := by
  unfold examSuspensionContinues
  decide

example : rollDisposition false true = .revoke := rfl

example : ¬ permitApplicationFormComplete ⟨True, True, True, True⟩ 3 True True True True := by
  unfold permitApplicationFormComplete CommonFormFields.complete
  decide

example : examinationFormComplete ⟨True, True, True, True⟩ True := by
  unfold examinationFormComplete CommonFormFields.complete
  decide

end QuebecLaw.ProfessionalCode.RadiologyPermits
