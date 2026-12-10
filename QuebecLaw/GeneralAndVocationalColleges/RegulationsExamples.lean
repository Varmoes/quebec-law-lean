import QuebecLaw.GeneralAndVocationalColleges.Regulations

namespace QuebecLaw.GeneralAndVocationalColleges.Regulations

open Std.Internal (Rat)

example : immovableValue true 500000 2 30 = 1000000 := by decide
example : immovableValue false 500000 2 30 = 30 := by decide

example : ¬ ministerialAuthorizationRequired True 500000 :=
  fun h => (by decide : ¬ (500000 : Rat) < 500000) h.2

example : ordinaryTenderProcedureRequired True 100001 :=
  ⟨trivial, by decide⟩

example : servitudeExcluded True True 20000 :=
  ⟨trivial, trivial, by decide⟩

example : ¬ nominalPriceSalePermitted True True True True True False :=
  fun h => h.2.2.2.2.2

end QuebecLaw.GeneralAndVocationalColleges.Regulations
