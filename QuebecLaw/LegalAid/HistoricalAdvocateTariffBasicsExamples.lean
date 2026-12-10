import QuebecLaw.LegalAid.HistoricalAdvocateTariffBasics

namespace QuebecLaw.LegalAid.HistoricalAdvocateTariffBasics

example : historicallyApplicable True 20130326 := by
  unfold historicallyApplicable
  decide

example : ¬ historicallyApplicable True 20130327 := by
  unfold historicallyApplicable
  decide

example : ¬ historicallyApplicable False 20130326 := by
  unfold historicallyApplicable
  decide

example : ¬ dailyPeriodsValid True 20130326 2 0 1 := by
  unfold dailyPeriodsValid historicallyApplicable
  decide

example : fullFlatRateEntitled True 20130326 True True False False True := by
  unfold fullFlatRateEntitled historicallyApplicable
  decide

example : sameDayMultiInformationFee True 20130326 True 301 100 702 := by
  unfold sameDayMultiInformationFee historicallyApplicable
  decide

example : multipleClientFee True 20130326 True 7 100 600 := by
  unfold multipleClientFee historicallyApplicable
  decide

example : ¬ contestedBailHearingFeeCorrect True 20130326 True False 160 := by
  unfold contestedBailHearingFeeCorrect historicallyApplicable
  decide

end QuebecLaw.LegalAid.HistoricalAdvocateTariffBasics
