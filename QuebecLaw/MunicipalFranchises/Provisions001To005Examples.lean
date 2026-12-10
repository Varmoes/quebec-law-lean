import QuebecLaw.MunicipalFranchises.Provisions001To005

namespace QuebecLaw.MunicipalFranchises.Provisions001To005

example : mustSubmitForVoterApproval ⟨True⟩ .operateTramwayOnExistingTracks True True :=
  ⟨trivial, trivial, trivial⟩

example : ¬ mustSubmitForVoterApproval ⟨True⟩ .qualifyingGasOrElectricUtility True False :=
  fun h => h.2.2

example : voidForUntimelySubmission ⟨True⟩ True False :=
  ⟨trivial, trivial, id⟩

example : ¬ voidForUntimelySubmission ⟨True⟩ True True :=
  fun h => h.2.2 trivial

example : ¬ granteeMeetsIncorporationRequirement ⟨True⟩ True False :=
  fun h => h.2.2

example : ¬ granteeMeetsIncorporationRequirement ⟨False⟩ True True :=
  fun h => h.1

end QuebecLaw.MunicipalFranchises.Provisions001To005
