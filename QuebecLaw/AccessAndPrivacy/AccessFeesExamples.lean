import QuebecLaw.AccessAndPrivacy.AccessFees

namespace QuebecLaw.AccessAndPrivacy.AccessFees

example : feeSource true true = .specialChapter := rfl
example : feeAfterExemption true false 1000 = 25 := rfl
example : feeAfterExemption true true 1000 = 1000 := rfl
example : ¬ depositAvailable 9999 := by unfold depositAvailable; decide
example : computerizedSeriesFee 1000 4 = 520 := rfl
example : roundingIncrementCents 1000 = some 5 := by unfold roundingIncrementCents; decide
example : highwayRecordFee (.personalFile true) = 0 := rfl
example : individualizedFileFee 500001 = 700000 := rfl
example : municipalRecordFee (.byLaw 100) = 3500 := rfl
example : (scheduleOneRate .videoThreeQuarter).recordingCentsPerHour = 8596 := rfl
example : manualTranscriptionCentsPerHour = 3375 := rfl

end QuebecLaw.AccessAndPrivacy.AccessFees
