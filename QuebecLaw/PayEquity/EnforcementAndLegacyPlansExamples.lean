import QuebecLaw.PayEquity.EnforcementAndLegacyPlans

namespace QuebecLaw.PayEquity.EnforcementAndLegacyPlans

example : commissionResponse true true false false = .mustRefuseOrCease := by decide
example : commissionResponse true false false true = .mayRefuseOrCease := by decide
example : tribunalReferralWithin90Days 91 = false := by decide
example : regulationSubjectApplies 49 false .typicalClassesForSmallEmployer = true := by decide
example : regulationSubjectApplies 50 false .typicalClassesForSmallEmployer = false := by decide
example : listedContravention "76.4" 1 = false := by decide
example : listedContravention "76.4" 2 = true := by decide
example : listedContravention "76.5.2" 1 = true := by decide
example : fineRangeDollars (some 49) false = (1000, 15000) := by decide
example : fineRangeDollars (some 50) true = (4000, 60000) := by decide
example : fineRangeDollars (some 100) true = (6000, 90000) := by decide
example : legacyPlanDeemedCompliant ⟨true, true, true, true, true⟩ false true false true =
    true := by decide
example : legacyPlanDeemedCompliant ⟨true, true, true, true, true⟩ false true false false =
    false := by decide
example : legacyReportContentSufficient true true false = false := by decide
example : completedPlanFirstAdjustmentInTime 4 = false := by decide
example : ministerialReportTablingStart false 20190528 20190601 = 20190601 := by decide

end QuebecLaw.PayEquity.EnforcementAndLegacyPlans
