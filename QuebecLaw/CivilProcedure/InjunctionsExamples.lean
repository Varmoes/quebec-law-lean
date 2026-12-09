import QuebecLaw.CivilProcedure.Injunctions

open QuebecLaw.CivilProcedure

example : (Article509Injunction.mk true .cease .individual).direction = .cease := rfl
example : InjunctionDirection.cease ≠ .performSpecifiedAct := by decide
example : article509JudgmentServiceCompliant true false = false := rfl
example : article510MayApplyForInterlocutoryInjunction true false true = true := rfl
example : article510MayGrantProvisionalBeforeService false = false := rfl
example : article510ProvisionalDurationPermitted 10 false = true := rfl
example : article510ProvisionalDurationPermitted 11 false = false := rfl
example : article510ProvisionalDurationPermitted 11 true = true := rfl
example : article511InterlocutoryGroundsMet false true true = false := rfl
example : article511InterlocutoryGroundsMet true false true = true := rfl
example : article512OriginatingApplicationServiceRoute false false = .serveWithinCourtDeadline := rfl
example : article512OriginatingApplicationServiceRoute true false = .serveWithInjunction := rfl
example : article513BarApplies .judicialProceedings true = true := rfl
example : article513BarApplies .exerciseOfOfficeInLegalPerson true = false := rfl
