import QuebecLaw.RealEstateBrokerage.LicensingAndResidentialContracts

open QuebecLaw.RealEstateBrokerage.LicensingAndResidentialContracts

example : ¬ brokerageContract False True False := fun h => h.1

example : brokerLicenceAuthorizesIntermediation True True True :=
  ⟨trivial, trivial, trivial⟩

example : intermediationPermitted False False False False := False.elim

example : ¬ licenceException True True False False False False False False := fun h => h.1 trivial

example : ¬ agencyRepresentationCompliant True True False True :=
  fun h => (h trivial).1 trivial

example : ¬ residentialContractChapterApplies True True False False 5 := by
  simp [residentialContractChapterApplies]

example : residentialContractChapterApplies True False False True 8 :=
  ⟨trivial, Or.inr (Or.inr trivial)⟩

example : contractMediumPermitted False True True := Or.inr ⟨trivial, trivial⟩
