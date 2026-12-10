import QuebecLaw.HistoricalLandTransfer.RepealSchedule

namespace QuebecLaw.HistoricalLandTransfer.RepealSchedule

example : predecessorVersionDate = 19771231 := rfl
example : predecessorProvisionRepealed 50 True := ⟨trivial, by decide⟩
example : ¬ predecessorProvisionRepealed 51 True := fun h => h.2 rfl
example : ¬ predecessorProvisionRepealed 50 False := fun h => h.1

end QuebecLaw.HistoricalLandTransfer.RepealSchedule
