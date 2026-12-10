import QuebecLaw.TransportMinistry.SigningRegulation

namespace QuebecLaw.TransportMinistry.SigningRegulation

example : ¬ maySignAlone False False True True := by
  simp [maySignAlone]

example : taxExclusiveAmount 110 5 5 100 := by
  simp [taxExclusiveAmount]

example : ¬ directorGeneralContractWithinLimit .construction 15000001 := by
  simp [directorGeneralContractWithinLimit]

example : directorContractWithinLimit .legalServices 20000000 := by
  simp [directorContractWithinLimit]

example : headOfOperationsContractWithinLimit .naturalMaterialRemoval 100000 := by
  simp [headOfOperationsContractWithinLimit]

example : ¬ suppliesOrMachineShopContractWithinLimit .ordinaryServices 5000 := by
  simp [suppliesOrMachineShopContractWithinLimit]

example : replacesFormerSigningRegulation "M-28" 5 := by
  simp [replacesFormerSigningRegulation]

end QuebecLaw.TransportMinistry.SigningRegulation
