import QuebecLaw.EnvironmentQuality.BiomedicalWasteRecordkeeping

namespace QuebecLaw.EnvironmentQuality.BiomedicalWasteRecordkeeping

example : ¬ guaranteeRequired True True := fun h => h.2 trivial
example : guaranteeTermAndClaimPeriodComply 12 6 := ⟨by decide, by decide⟩
example : renewalOrReplacementComplies False True 0 0 := Or.inr ⟨id, trivial⟩
example : guaranteeChangeNoticeComplies True 30 := ⟨trivial, by decide⟩
example : administrativePenaltyDollars .section64_2 false = 1500 := rfl
example : offenceFineBounds .section66_4 true = (8000, 500000) := rfl
example : maximumImprisonmentMonths .section66_5 true = some 36 := rfl
example : maximumImprisonmentMonths .section66_5 false = none := rfl
example : ¬ fallbackPenaltyAvailable True True := fun h => h.2 trivial

end QuebecLaw.EnvironmentQuality.BiomedicalWasteRecordkeeping
