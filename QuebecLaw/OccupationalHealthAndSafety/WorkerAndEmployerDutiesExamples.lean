import QuebecLaw.OccupationalHealthAndSafety.WorkerAndEmployerDuties

open QuebecLaw.OccupationalHealthAndSafety

example : section49DutiesMet ⟨true, true, true, false, true, true⟩ = false := rfl
example : section49_1WorkProhibited ⟨false, true, true⟩ = true := rfl
example : section49_1WorkProhibited ⟨false, false, true⟩ = false := rfl
example : EmployerSafetyService.counselling ∈ section50EnumeratedServices := by decide
example : section51ViolenceProtectionRequired .spousalOrFamily true false = false := rfl
example : section51ViolenceProtectionRequired .sexual true false = true := rfl
example : section51_1EmployerDutiesExtend false true = true := rfl
example : section51_1_1LimitationOrTransferClauseIneffective true true = true := rfl
example : section51_2EmployerMustPreventWork ⟨false, true, true⟩ = true := rfl
