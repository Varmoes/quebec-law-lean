import QuebecLaw.LegalAid.HistoricalNotarialTariff

namespace QuebecLaw.LegalAid.HistoricalNotarialTariff

example : historicalAgreementApplies True 20040429 20020401 := by
  unfold historicalAgreementApplies
  decide

example : ¬ historicalAgreementApplies True 20210915 20200101 := by
  unfold historicalAgreementApplies
  decide

example : reimbursableTravelKm true true false false 25 300 = none := rfl
example : reimbursableTravelKm true true false false 26 300 = some 300 := rfl
example : reimbursableTravelKm true true true false 26 300 = some 200 := rfl
example : reimbursableTravelKm true true true true 26 300 = some 300 := rfl
example : reimbursableTravelKm false true true true 26 300 = none := rfl
example : travelAndParkingAmount 120 20 130 = 130 := rfl

example : refusalNoticeConforms True True True 30 := by
  unfold refusalNoticeConforms
  decide

example : ¬ refusalNoticeConforms True True True 31 := by
  unfold refusalNoticeConforms
  decide

example : ¬ silencePermitsArbitration True 29 := by
  unfold silencePermitsArbitration
  decide

example : ¬ arbitralOrderAllowed True True True := by
  unfold arbitralOrderAllowed
  decide

example : recordingFeePayer true true true = some .commission := rfl
example : recordingFeePayer true false true = none := rfl

example : ¬ awardDistributionConforms True True True True False := by
  unfold awardDistributionConforms
  decide

end QuebecLaw.LegalAid.HistoricalNotarialTariff
