import QuebecLaw.PublicEducation.ImmovableDisposalRegulation

namespace QuebecLaw.PublicEducation.ImmovableDisposalRegulation

open Std.Internal (Rat)

example : standardizedAssessment 50000 2 = 100000 := by decide

example : ¬ exceedsDisposalThreshold True 100000 :=
  fun proof => (by decide : ¬ (100000 : Rat) < 100000) proof.2

example : exceedsDisposalThreshold True 100001 :=
  ⟨trivial, by decide⟩

example : servitudeExcluded True True 20000 :=
  ⟨trivial, trivial, by decide⟩

example : ¬ awardFollowingPublicCallComplies True False :=
  fun proof => proof.2

example : ¬ nominalPriceDisposalAllowed True True True True True False :=
  fun proof => proof.2.2.2.2.2

end QuebecLaw.PublicEducation.ImmovableDisposalRegulation
