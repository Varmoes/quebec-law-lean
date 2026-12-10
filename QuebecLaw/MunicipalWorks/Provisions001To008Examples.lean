import QuebecLaw.MunicipalWorks.Provisions001To008

namespace QuebecLaw.MunicipalWorks.Provisions001To008

example : ordinaryWorksBylawRequired True False False False False := by
  simp [ordinaryWorksBylawRequired]
example : ¬ ordinaryWorksBylawRequired True False True False False := by
  simp [ordinaryWorksBylawRequired]
example : worksResolutionFundsSufficient True True [40, 60] 100 := by
  simp [worksResolutionFundsSufficient]
example : ¬ worksBylawFundingSatisfied True False True False := by
  simp [worksBylawFundingSatisfied]
example : ¬ municipalWorksDisqualificationGround True False True := by
  simp [municipalWorksDisqualificationGround]
example : municipalWorksFineWithinStatutoryCeiling 5000 := by
  simp [municipalWorksFineWithinStatutoryCeiling]
example : ¬ urgentMunicipalDerogationAuthorized True False := by
  simp [urgentMunicipalDerogationAuthorized]

end QuebecLaw.MunicipalWorks.Provisions001To008
