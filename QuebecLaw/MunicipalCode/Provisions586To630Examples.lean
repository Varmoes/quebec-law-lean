import QuebecLaw.MunicipalCode.Provisions586To630

open QuebecLaw.MunicipalCode.Provisions586To630

example : localMunicipalSeizureAuthorized True True True := ⟨trivial, trivial, trivial⟩
example : ¬ localMunicipalSeizureAuthorized True False True := fun h => h.2.1
