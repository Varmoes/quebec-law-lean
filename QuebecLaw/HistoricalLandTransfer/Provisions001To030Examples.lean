import QuebecLaw.HistoricalLandTransfer.Provisions001To030

namespace QuebecLaw.HistoricalLandTransfer.Provisions001To030

example : TransferDuties4 ⟨19960509, True, True⟩ True 100 3300 := by
  simp [TransferDuties4, HistoricalScope]
example : ¬ TransferDuties4 ⟨19960510, True, True⟩ True 100 3300 := by
  simp [TransferDuties4, HistoricalScope]
example : ¬ TransferDuties4 ⟨19760511, True, True⟩ True 100 3300 := by
  simp [TransferDuties4, HistoricalScope]
example : ¬ RegistrarCollects9 ⟨19960509, True, False⟩ True False False := by
  simp [RegistrarCollects9, HistoricalScope]
example : LandShareThreshold25 ⟨19960509, True, True⟩ 50 100 := by
  simp [LandShareThreshold25, HistoricalScope]

end QuebecLaw.HistoricalLandTransfer.Provisions001To030
