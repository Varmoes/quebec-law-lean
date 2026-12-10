import QuebecLaw.TaxationAct.Provisions4211To4230

namespace QuebecLaw.TaxationAct.Provisions4211To4230

private def verified : Context := ⟨fun _ => True⟩

example : yearEndDeemedDispositionAndReacquisition verified True True 100 100 100 :=
  ⟨trivial, trivial, trivial, rfl, rfl⟩

example : negativeInsurerTransitionAmountIncluded verified True (-40) 40 :=
  ⟨trivial, trivial, by decide, rfl⟩

example : subsequentInsurerTransitionDeduction verified True True 1825 365 365 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : ¬ relatedInsurerTransferQualifies verified True False True True False :=
  fun h => h.2.2.elim id (fun alternative => alternative.2.2)

end QuebecLaw.TaxationAct.Provisions4211To4230
