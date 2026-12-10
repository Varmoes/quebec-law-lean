import QuebecLaw.NationalBargainingCoordination.Schedules

namespace QuebecLaw.NationalBargainingCoordination.Schedules

example : selectedGovernmentBodyListed True .revenuQuebec := trivial

example : selectedCastingVoteMatter True True True .recognitionOfLocalParties False :=
  ⟨trivial, trivial, trivial, trivial⟩

example : ¬ selectedCastingVoteMatter True True True .grievanceOrArbitration False :=
  fun h => h.2.2.2

end QuebecLaw.NationalBargainingCoordination.Schedules
