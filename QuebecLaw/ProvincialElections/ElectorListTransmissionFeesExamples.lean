import QuebecLaw.ProvincialElections.ElectorListTransmissionFees

namespace QuebecLaw.ProvincialElections.ElectorListTransmissionFees

example : listedEstimate 2011 = some 427972 := rfl
example : listedEstimate 2016 = none := rfl
example : firstQuarterAdjustment True True 1000 175 :=
  ⟨trivial, trivial, by decide⟩
example : quarterlyInstalment True 440 110 := ⟨trivial, by decide⟩
example : ¬ withinFiscalYearLimit True 2016 := fun applies => (by decide : ¬ 2016 ≤ 2015) applies.2

end QuebecLaw.ProvincialElections.ElectorListTransmissionFees
