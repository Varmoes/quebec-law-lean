import QuebecLaw.CivilProcedure.ContemptAndCourtAdministration

namespace QuebecLaw.CivilProcedure

example : article56PersonalDamagesAvailable true (.legalPersonDirectorOrOfficer false) = false := rfl
example : article57SuperiorCourtRoute true true = true := rfl
example : article58ContemptGroundAvailable (.disobedienceOfInjunction false false) = false := rfl
example : article58ContemptGroundAvailable (.disobedienceOfInjunction false true) = true := rfl
example : article59SummonsRequirements true true false = false := rfl
example : article60OrderNotificationValid false false true = false := rfl
example : article60ImmediateProcedureAvailable true true false = false := rfl
example : article61JudgeEligible true false = false := rfl
example : article61AppealClockStart 8 11 true = 8 := rfl
example : article61AppealClockStart 8 11 false = 11 := rfl
example : article62PunitiveAmountWithinCap .naturalPerson 10001 = false := by decide
example : article62PunitiveAmountWithinCap .partnership 100000 = true := by decide
example : article62AdditionalImprisonmentAvailable true true true false = false := rfl
example : article63RegulationAdoptable .court true true 3 6 = false := by decide
example : article63RegulationAdoptable .court true true 4 6 = true := by decide
example : article64DraftProcessValid ⟨true, true, true, true, true, true, false⟩ 44 = false :=
  by decide
example : article64DraftProcessValid ⟨true, true, true, true, true, true, true⟩ 44 = true :=
  by decide
example : article65RegulationEffectiveDay 10 (some 23) = 25 := by decide
example : article65RegulationEffectiveDay 10 (some 30) = 30 := by decide
example : article66CourtOfficeFunctionRecognized .preserveCourtRecords = true := rfl
example : article67StaffDelegationAuthorized true false true = false := rfl
example : article68AppealAuthority .clerk false = false := rfl
example : article69ChambersDecisionAvailable true false = true := rfl
example : article69ChambersDecisionAvailable false false = false := rfl
example : article70ClerkMayRefer true true = true := rfl

end QuebecLaw.CivilProcedure
