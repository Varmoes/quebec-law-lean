import QuebecLaw.ElectedMunicipalPension.PartitionRegulationAdditional

namespace QuebecLaw.ElectedMunicipalPension.PartitionRegulationAdditional

example : reducedTransferServiceDuringUnion ⟨True⟩ 6 8 4 3 :=
  ⟨True.intro, by decide, by decide, by decide⟩

example : destinationDefinitionReference ⟨True⟩ .lockedInAccount [29, 30] :=
  ⟨True.intro, rfl⟩

example : deferredPensionEarlyReduction ⟨True⟩ 12 10000 9604 :=
  ⟨True.intro, by decide⟩

example : electionLinkedEarlyReduction ⟨True⟩ 300 10000 3500 :=
  ⟨True.intro, by decide⟩

example : ¬ deathRefundReduction ⟨False⟩ 100 40 5 55 := by
  intro h
  exact h.1

end QuebecLaw.ElectedMunicipalPension.PartitionRegulationAdditional
