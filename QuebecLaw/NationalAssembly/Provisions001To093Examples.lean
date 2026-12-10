import QuebecLaw.NationalAssembly.Provisions001To093

namespace QuebecLaw.NationalAssembly.Provisions001To093

private def applicable : Context := ⟨fun _ => True⟩
private def unverified : Context := ⟨fun _ => False⟩

example : ordinaryLegislatureEndDate applicable 2022 2026 8 29 false false := by
  simp [ordinaryLegislatureEndDate, applicable]

example : ordinaryLegislatureEndDate applicable 2019 2024 2 28 true true := by
  simp [ordinaryLegislatureEndDate, applicable]

example : ¬ assemblyQuorum applicable 125 20 True False := by
  simp [assemblyQuorum, applicable]

example : assemblyQuorum applicable 125 13 True True := by
  simp [assemblyQuorum, applicable]

example : ¬ parliamentaryAssistantCeiling applicable 21 false := by
  simp [parliamentaryAssistantCeiling, applicable]

example : parliamentaryAssistantCeiling applicable 25 true := by
  simp [parliamentaryAssistantCeiling, applicable]

example : enactingFormula applicable true "Le Parlement du Québec décrète ce qui suit:" := by
  simp [enactingFormula, applicable]

example : ¬ memberInjunctionApplication applicable True True True True True False := by
  simp [memberInjunctionApplication, applicable]

example : ¬ officeOfAssemblyComposition unverified 9 True := by
  simp [officeOfAssemblyComposition, unverified]

end QuebecLaw.NationalAssembly.Provisions001To093
