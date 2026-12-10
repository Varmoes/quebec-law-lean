import QuebecLaw.PublicInfrastructure.ServicesTariff

open QuebecLaw.PublicInfrastructure.ServicesTariff

example : section17Applies False True := by simp [section17Applies]
example : ¬ section17Applies False False := by simp [section17Applies]
example : ¬ generalClientResponsibility True True True True := by simp [generalClientResponsibility]
example : generalClientResponsibility True True False True := by simp [generalClientResponsibility]
example : societeSoleResponsibility True True True .material := by simp [societeSoleResponsibility]
example : ¬ societeSoleResponsibility True True True .bodily := by simp [societeSoleResponsibility]
example : immediateWrittenNoticeRequired True True := by simp [immediateWrittenNoticeRequired]
