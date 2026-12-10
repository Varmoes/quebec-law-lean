import QuebecLaw.FireSafety.MunicipalFunctions

namespace QuebecLaw.FireSafety.MunicipalFunctions

example : directorQualificationComplies ⟨True⟩ 25000 24 (fun _ => False) True := by
  simp [directorQualificationComplies, officerQualificationComplies]

example : ¬ directorQualificationComplies ⟨True⟩ 25000 25 (fun _ => False) True := by
  simp [directorQualificationComplies, officerQualificationComplies]

example : ¬ responseOrSuppressionQualified ⟨True⟩ 200001 10 False False True True True := by
  simp [responseOrSuppressionQualified]

example : ¬ pumperOperatorQualified ⟨False⟩ True True := by
  simp [pumperOperatorQualified]

end QuebecLaw.FireSafety.MunicipalFunctions
