import QuebecLaw.PublicEducation.Provisions601To650

namespace QuebecLaw.PublicEducation.Provisions601To650

private def applicable : Context := ⟨fun _ => True⟩

example : coveredBylawAdoptionNotice applicable True False True True 30 30 := by
  simp [coveredBylawAdoptionNotice, applicable]

example : ¬ coveredBylawAdoptionNotice applicable True False True True 30 29 := by
  simp [coveredBylawAdoptionNotice, applicable]

example : coveredBylawAdoptionNotice applicable True True False False 0 0 := by
  simp [coveredBylawAdoptionNotice, applicable]

example : ¬ governmentOrderResolutionNotice applicable True True True 29 30 := by
  simp [governmentOrderResolutionNotice, applicable]

example : bylawCommencementDate applicable True 20260101 (some 20260201) 20260201 := by
  exact ⟨trivial, trivial, by decide⟩

example : ¬ publicNoticeContentAndTiming applicable True False False False := by
  simp [publicNoticeContentAndTiming, applicable]

example : montrealCommitteeJurisdiction applicable True False True := by
  simp [montrealCommitteeJurisdiction, applicable]

end QuebecLaw.PublicEducation.Provisions601To650
