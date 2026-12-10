import QuebecLaw.PublicInquiryCommissions.Schedules

namespace QuebecLaw.PublicInquiryCommissions.Schedules

example : consolidationRepeals True True True := ⟨trivial, trivial, trivial⟩

example : ¬ consolidationRepeals True True False := fun h => h.2.2

end QuebecLaw.PublicInquiryCommissions.Schedules
