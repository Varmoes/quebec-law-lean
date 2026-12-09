import QuebecLaw.Police.PoliceTransitionAndFinalProvisions

namespace QuebecLaw.Police

example : section353_1MunicipalityWithinTransition 50000 true false true = false := by decide
example : section353_1MunicipalityWithinTransition 49999 true false true = true := by decide
example : section353_1OrganizationPlanComplies true true 31 = false := by decide
example : section353_2ExtendedDeadlineClass true true 100000 = true := by decide
example : section353_2DeadlineDates true = (20020701, 20030101) := rfl
example : section353_3BecomesSureteMember true true false false 65 = false := by decide
example : section353_3QualifiesForAuxiliaryTransfer true false true = false := rfl
example : section353_4EligibilityService true true 5 1900 1800 = (5, 1800) := by decide
example : section353_4WordingSupportsRequiredRetirementAtAge .french true 65 = true := by decide
example : section353_4WordingSupportsRequiredRetirementAtAge .english true 65 = false := rfl
example : section353_5TransferAgreementRequiredBeforeAbolition true true = false := rfl
example : section353_6ConcurrentPensionAndPayBarred true true false = false := rfl
example : section353_7BecomesQuebecEmployeeDeemedAppointedUnderPublicServiceAct
    ⟨true, true, true, false⟩ = false := rfl
example : section353_10CostRegulationCommencement 50 (some 60) = 60 := by decide
example : section353_12ScheduleGLevelsApply 20080723 = true := by decide
example : section353_12ScheduleGLevelsApply 20080724 = false := by decide
example : section354MunicipalProvisionExtends .montrealPolice true = false := rfl
example : section354_1RoleSubstitute .municipalForceDirector = .municipalDirectorGeneral := rfl
example : section355ActPreservesProvisionalReliefAuthority true true false = false := rfl

end QuebecLaw.Police
