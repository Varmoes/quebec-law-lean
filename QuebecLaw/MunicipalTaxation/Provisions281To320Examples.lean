import QuebecLaw.MunicipalTaxation.Provisions281To320
namespace QuebecLaw.MunicipalTaxation.Provisions281To320
example : ¬ delegationComplaintTimely True True 31 := by simp [delegationComplaintTimely]
example : ¬ municipalServiceLandRateWithinCap 10001 12000 := by unfold municipalServiceLandRateWithinCap; decide
example : twoRecognitionRetroactiveDate 20210101 20200101 = 20210101 := by decide
example : assessmentGrantCappedProduct 55000 2200 = 52200 := by decide
example : roundNonnegativeGrantAtTenths 37 5 = 38 := by decide
example : grantAveragingProductRatio 3 2 = some (2, 3) := by decide
example : ¬ assessmentGrantApplicationDeadlineSatisfied 2021 2026 := by simp [assessmentGrantApplicationDeadlineSatisfied]
end QuebecLaw.MunicipalTaxation.Provisions281To320
