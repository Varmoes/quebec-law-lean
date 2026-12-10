import QuebecLaw.HealthInformation.ImplementationOrders

namespace QuebecLaw.HealthInformation.ImplementationOrders

example : wholeSectionCommencedByOrderOn 77 20240701 := by
  unfold wholeSectionCommencedByOrderOn wholeSectionListed orderCommencementDate
  decide

example : ¬ wholeSectionCommencedByOrderOn 103 20240701 := by
  unfold wholeSectionCommencedByOrderOn wholeSectionListed orderCommencementDate
  decide

example : ¬ section90SecondParagraphItemListed 3 := by
  unfold section90SecondParagraphItemListed
  decide

example : designatedResearchAccessCentre = .santeQuebec := rfl

example : temporaryDesignationApplies .chuDeQuebecUniversiteLaval True 20241130 :=
  ⟨trivial, trivial, by decide⟩

example : ¬ temporaryDesignationApplies .chuDeQuebecUniversiteLaval True 20241201 := by
  simp [temporaryDesignationApplies]

end QuebecLaw.HealthInformation.ImplementationOrders
