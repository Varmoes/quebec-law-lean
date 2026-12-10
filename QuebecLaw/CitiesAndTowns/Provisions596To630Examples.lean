import QuebecLaw.CitiesAndTowns.Provisions596To630

open QuebecLaw.CitiesAndTowns.Provisions596To630

example : inspectionAuthorized True True False True := by simp [inspectionAuthorized]
example : ¬ inspectionAuthorized True False True True := by simp [inspectionAuthorized]
example : ¬ seizureAuthorized True False True := by simp [seizureAuthorized]
example : ¬ inspectionCredentialsSatisfied True True False := by
  simp [inspectionCredentialsSatisfied]
