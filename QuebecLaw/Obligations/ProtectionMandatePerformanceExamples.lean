import QuebecLaw.Obligations.ProtectionMandatePerformance

namespace QuebecLaw.Obligations

example : article2168AdultTutorshipRulesApply true = true := rfl
example : article2168RequiresCuratorOrCourt true true = true := rfl
example : article2169ComplementaryTutorshipPossible false true = true := rfl
example : article2169ReportingDirection true true = some .tutorToPropertyToMandatary := rfl
example : article2169ReportingDirection true false = some .mandataryToTutorToPerson := rfl
example : article2170RemedyGround (.beforeHomologation true) = true := rfl
example : article2170RemedyGround (.afterHomologation true true false) = false := rfl
example : article2170RemedyGround (.afterHomologation true true true) = true := rfl
example : article2171MayPerformForOwnBenefit .expenseInterest false = true := rfl
example : article2171MayPerformForOwnBenefit .other false = false := rfl
example : article2172EffectsCease true = true := rfl
example : article2173CapacityProcedure true false 29 = .noPresumptionEstablished := rfl
example : article2173CapacityProcedure true false 30 =
    .capacityPresumedAndCessationNoticeRequired := rfl
example : article2173CapacityProcedure true true 31 = .noPresumptionEstablished := rfl
example : article2174RenunciationPrerequisite true false true = true := rfl
example : article2174RenunciationPrerequisite false true false = false := rfl
example : article2174_1MustNotifyPublicCurator true = true := rfl
example : article2174_2MayApplyForReplacementAndAccount true false true = true := rfl

end QuebecLaw.Obligations
