import QuebecLaw.LabourStandards.EmploymentCostsAndAgencyLicensing

namespace QuebecLaw.LabourStandards

example : specialClothingWageBasis true 1300 300 1300 1600 = (1600, 1600) := by decide
example : specialClothingChargeProhibited false false true false = true := by decide
example : workMaterialsOrBusinessChargeProhibited false false true = true := by decide
example : travelOrTrainingReimbursementRequired true true = true := by decide
example : statusComplaintReferralRequestTimely true true 31 = false := by decide
example : statusComplaintTribunalDecisionTimely 60 = true := by decide
example : hiringDateDistinctionProhibited .pensionOrEmployeeBenefits true true false false false =
    true := by decide
example : hiringDateDistinctionProhibited .applicableStandardInListedDivisions true true false
    false true = false := by decide
example : conditionDisregardedForHiringDateComparison false false true true false = false := by decide
example : divisionIWageRegulationCategoryCovered .other = false := by decide
example : youngWorkerRegulatoryExceptionAuthorized .section84_7 false = false := by decide
example : divisionVI_1AndSection122_1ExemptionAuthorized true 7 = false := by decide
example : clothingIndustryRegulationAuthorized true true .mealPeriod = true := by decide
example : clientRetainingAgencyProhibited .personnelPlacement true false = true := by decide
example : revenueCertificateWithinValidityWindow 3 = true := by decide
example : revenueCertificateWithinValidityWindow 4 = false := by decide
example : agencyLicensingTribunalContestTimely .administrativeMeasureUnder92_7_4 30 = true := by decide
example : temporaryForeignWorkerReportContentComplete true true true false = false := by decide
example : commissionMayExerciseTemporaryForeignWorkerRecourse true true true = false := by decide
example : temporaryForeignWorkerRecruitmentFeeProhibited true true = false := by decide

end QuebecLaw.LabourStandards
