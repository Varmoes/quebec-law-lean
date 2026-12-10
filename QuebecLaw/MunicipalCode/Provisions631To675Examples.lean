import QuebecLaw.MunicipalCode.Provisions631To675

open QuebecLaw.MunicipalCode.Provisions631To675

example : fundedMapOrPlanCompliant True 15000 := by
  simp [fundedMapOrPlanCompliant, scaleCompliant]
example : ¬ fundedMapOrPlanCompliant True 15001 := by
  simp [fundedMapOrPlanCompliant, scaleCompliant]
