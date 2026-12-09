import QuebecLaw.OccupationalHealthAndSafety.ContinuedRegulations

namespace QuebecLaw.OccupationalHealthAndSafety

example : section286_regulationContinuesUnderAct True ⟨True, False⟩ :=
  ⟨trivial, trivial, id⟩

example : ¬ section286_regulationContinuesUnderAct False ⟨True, False⟩ :=
  fun continuation => continuation.1

example : ¬ section294_miningRegulationContinuesUnderAct .section296ParagraphM ⟨True, True⟩ :=
  fun continuation => continuation.2 trivial

example : section294_miningRegulationContinuesUnderAct .section289 ⟨True, False⟩ :=
  ⟨trivial, id⟩

example : ¬ section300_publicHealthRegulationContinuesUnderAct .section69FirstParagraphR ⟨False, False⟩ :=
  fun continuation => continuation.1

example : section300_publicHealthRegulationContinuesUnderAct .section69FirstParagraphO ⟨True, False⟩ :=
  ⟨trivial, id⟩

end QuebecLaw.OccupationalHealthAndSafety
