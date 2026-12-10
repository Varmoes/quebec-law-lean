import QuebecLaw.ForestryPermits2018.Provisions049To060

namespace QuebecLaw.ForestryPermits2018.Provisions049To060

open QuebecLaw.ForestryPermits2018.Provisions013To024 (OriginalEditionContext)

example : ¬ permitRequiredContents ⟨20180816, True⟩ True True True True False False := by
  simp [permitRequiredContents, OriginalEditionContext.applies]

example : ¬ permitModificationWithinScope ⟨20180816, True⟩ True False
    .harvestVolumeQuantityOrSpecies := by
  simp [permitModificationWithinScope, OriginalEditionContext.applies]

example : ¬ section57OffenceScope ⟨20180816, True⟩ 24 4 := by
  simp [section57OffenceScope, OriginalEditionContext.applies]

example : section57OffenceScope ⟨20180816, True⟩ 24 5 := by
  simp [section57OffenceScope, OriginalEditionContext.applies]

example : temporarySection24ReadingApplies ⟨20221231, True⟩ := by
  simp [temporarySection24ReadingApplies, OriginalEditionContext.applies]

example : ¬ temporarySection24ReadingApplies ⟨20230101, True⟩ := by
  simp [temporarySection24ReadingApplies, OriginalEditionContext.applies]

example : originalProvisionApplies ⟨20180816, True⟩ .ordinarilyCommencing := by
  simp [originalProvisionApplies, originalCommencementDate]

example : ¬ originalProvisionApplies ⟨20180919, True⟩ .section45Paragraph3 := by
  simp [originalProvisionApplies, originalCommencementDate]

example : originalProvisionApplies ⟨20180920, True⟩ .section46Paragraph3 := by
  simp [originalProvisionApplies, originalCommencementDate]

example : ¬ originalProvisionApplies ⟨20180920, False⟩ .section47SecondParagraphSubparagraph4 := by
  simp [originalProvisionApplies, originalCommencementDate]

end QuebecLaw.ForestryPermits2018.Provisions049To060
