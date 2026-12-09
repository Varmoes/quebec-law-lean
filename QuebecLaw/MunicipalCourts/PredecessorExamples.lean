import QuebecLaw.MunicipalCourts.Predecessor

namespace QuebecLaw.MunicipalCourts.Predecessor

example : ¬ appealGate ⟨True⟩ 50000 True True False := by simp [appealGate]

example : appealGate ⟨True⟩ 50000 True False True := by simp [appealGate]

example : ¬ appealGate ⟨False⟩ 50100 True True False := by simp [appealGate]

example : ¬ revocationProclamation ⟨True⟩ 29 True True := by simp [revocationProclamation]

example : revocationProclamation ⟨True⟩ 30 True True := by simp [revocationProclamation]

example : predecessorRevisedStatutesRepeal ⟨True⟩ True True := by
  simp [predecessorRevisedStatutesRepeal]

end QuebecLaw.MunicipalCourts.Predecessor
