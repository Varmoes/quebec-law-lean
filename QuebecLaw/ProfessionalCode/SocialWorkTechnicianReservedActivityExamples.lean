import QuebecLaw.ProfessionalCode.SocialWorkTechnicianReservedActivity

namespace QuebecLaw.ProfessionalCode.SocialWorkTechnicianReservedActivity

example : technicianQualification False True := Or.inr trivial
example : assessmentAllowedFrenchReading True True True := ⟨trivial, trivial, trivial⟩
example : ¬ assessmentAllowedEnglishReading True True False := fun h => h.2.2

end QuebecLaw.ProfessionalCode.SocialWorkTechnicianReservedActivity
