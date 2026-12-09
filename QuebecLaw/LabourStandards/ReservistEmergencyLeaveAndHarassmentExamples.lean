import QuebecLaw.LabourStandards.ReservistEmergencyLeaveAndHarassment

open QuebecLaw.LabourStandards

example : section81_17ImportedRules = [.section79_5, .section79_6] := rfl
example : section81_17_1UnpaidLeaveAvailable true 2 .overseasOperation = false := rfl
example : section81_17_1UnpaidLeaveAvailable true 3 .overseasOperation = true := rfl
example : section81_17_1UnpaidLeaveAvailable true 0 .domesticDisaster = true := rfl
example : section81_17_2ExclusionApplies false true false false = true := rfl
example : section81_17_3StartNoticeCompliant true true true false 2 = false := rfl
example : section81_17_3EarlyReturnNoticeCompliant true true 4 = true := rfl
example : section81_17_4DocumentRequired true = true := rfl
example : section81_17_5DurationPermitted false none 25 = false := rfl
example : section81_17_5DurationPermitted true none 25 = true := rfl
example : section81_17_6ReservistImportedRules.length = 3 := rfl
example : section81_17_7DocumentationRequestPermitted true true = false := rfl
example : section81_17_8EmergencyImportedRules.length = 5 := rfl
example : section81_18RepeatedHarassment true false true true true = false := rfl
example : section81_18SingleOccurrenceHarassment true true true true = true := rfl
example : section81_19PolicyContentsMet ⟨true, true, true, true, true, true, true, 1⟩ = false := rfl
example : section81_19EmployerDutiesMet true true false true true true = false := rfl
example : section81_20AgreementRecourseRequired true false = false := rfl
example : section81_20JointMediationRequestPermitted true true true = true := rfl

example : section81_20_1TribunalRecourseApplies (.employeeAppointedUnderPublicServiceAct true) =
    false := rfl
example : section81_20_1TribunalRecourseApplies .memberOrOfficerOfBody = true := rfl
