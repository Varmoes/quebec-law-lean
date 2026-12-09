import QuebecLaw.Prescription.GeneralRules

namespace QuebecLaw.Prescription

example : article2875Effect .acquisitive = .acquisition := rfl
example : article2876ObjectIsNotExcluded false true false = false := rfl
example : article2877DefaultApplies true = false := rfl
example : article2878OwnMotionRule .prescription = .raisingPrescriptionForbidden := rfl
example : article2878OwnMotionRule .expresslyProvidedForfeiture = .declaringForfeitureRequired := rfl
example : article2879Completed 10 9 .noAdjustment = false := rfl
example : article2879Completed 10 10 .noAdjustment = true := rfl
example : article2879Completed 10 11 (.nominalLastDaySaturdayOrHoliday 2) = false := rfl
example : article2879Completed 10 12 (.nominalLastDaySaturdayOrHoliday 2) = true := rfl
example : article2880StartingEvent .extinctive = .rightOfActionArises := rfl
example : article2881MayPlead true = false := rfl
example : article2882DefenceSurvivesDirectActionExpiry true false = false := rfl
example : article2882AcceptedDefenceRevivesPrescribedAction = false := rfl

end QuebecLaw.Prescription
