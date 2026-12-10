import QuebecLaw.EnvironmentQuality.Provisions721To781

namespace QuebecLaw.EnvironmentQuality.Provisions721To781

example : screeningCommunicationTimely 30 False := Or.inl (by decide)

example : jamesBayReviewRecommendationTimely 46 True := Or.inr trivial

example : ¬ kativikChapterApplies True True := fun h => h.2 trivial

example : ordinaryCommissionAppointments 5 4 True True := ⟨rfl, rfl, trivial, trivial⟩

example : kativikProjectAuthorizationGate False False True := Or.inr (Or.inr trivial)

example : commissionDecisionBaselineDays true = 90 := rfl

example : commissionDecisionBaselineDays false = 45 := rfl

example : multipleNorthernAssessmentException True False := Or.inl trivial

end QuebecLaw.EnvironmentQuality.Provisions721To781
