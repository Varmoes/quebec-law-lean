import QuebecLaw.ElectedMunicipalPension.PartitionRegulation

namespace QuebecLaw.ElectedMunicipalPension.PartitionRegulation

example : statementProvidedOnTime True True True 90 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : creditedService 10 20 100 = some 2 := by decide
example : creditedService 10 20 0 = none := by decide
example : actuarialValue 100 200 = 130 := by decide
example : permittedDestination false false .contributionRefund .lockedInAccount = false := rfl
example : permittedDestination false true .contributionRefund .lockedInAccount = true := rfl
example : permittedDestination true false .pensionOrDeferredPension .successors = true := rfl
example : assessmentRate 20070531 none = some 410 := rfl
example : assessmentRate 20070601 none = none := rfl

end QuebecLaw.ElectedMunicipalPension.PartitionRegulation
