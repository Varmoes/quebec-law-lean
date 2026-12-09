import QuebecLaw.GeneralLease.GeneralLeaseObligations

namespace QuebecLaw.GeneralLease

example : article1860Violation .personPermittedToUseOrAccess true = true := rfl
example : article1860Violation .otherPerson true = false := rfl
example : article1860RequiresReparation .lessee true false = false := rfl
example : article1860RequiresReparation .personPermittedToUseOrAccess true true = true := rfl

example : article1861CanSeekReductionOrResiliation true true = true := rfl
example : article1861CanSeekReductionOrResiliation false true = false := rfl
example : article1861CanSeekReductionOrResiliation true false = false := rfl
example : article1861DamagesNotDefeated true = false := rfl
example : article1861LessorMaySeekIndemnity true false = false := rfl
example : article1861LessorMaySeekIndemnity true true = true := rfl

example : (Article1862Loss.ordinary false).requiresReparation = true := rfl
example : (Article1862Loss.ordinary true).requiresReparation = false := rfl
example : (Article1862Loss.fireInImmovable false).requiresReparation = false := rfl
example : (Article1862Loss.fireInImmovable true).requiresReparation = true := rfl

example : Article1863NonperformanceFacts.maySeekSpecificPerformance
    ⟨true, true, false, false, false⟩ = true := rfl
example : Article1863NonperformanceFacts.maySeekResiliation
    ⟨true, false, false, true, true⟩ = true := rfl
example : Article1863NonperformanceFacts.maySeekResiliation
    ⟨true, false, false, false, true⟩ = false := rfl
example : Article1863NonperformanceFacts.lesseeMaySeekRentReduction
    ⟨true, false, false, false, false⟩ = true := rfl
example : article1863LessorEntitledToProspectiveRestoration true false = false := rfl
example : article1863LessorEntitledToProspectiveRestoration true true = true := rfl

example : article1864ResponsibleParty true false = .lessee := rfl
example : article1864ResponsibleParty true true = .lessor := rfl
example : article1864ResponsibleParty false false = .lessor := rfl

example : article1865LesseeMustAllow true true = true := rfl
example : article1865LesseeMustAllow false true = false := rfl
example : article1865LessorMayRequireTemporaryVacating true false false = false := rfl
example : article1865LessorMayRequireTemporaryVacating true false true = true := rfl
example : article1865LessorMayRequireTemporaryVacating true true false = true := rfl
example : article1865LesseeMayDemandIndemnity true = true := rfl

example : article1866NotificationDutyTriggered false = false := rfl
example : article1866NotificationDutyTriggered true = true := rfl

example : article1867LesseeMayApply true true = true := rfl
example : article1867LesseeMayApply true false = false := rfl
example : article1867PermittedWithholdingInCents 20000 15000 true = 15000 := by decide
example : article1867PermittedWithholdingInCents 12000 15000 true = 12000 := by decide
example : article1867PermittedWithholdingInCents 12000 15000 false = 0 := rfl

example : article1868EmergencyWorkPermitted true true .attemptedToInformWithoutSuccess =
    true := rfl
example : article1868EmergencyWorkPermitted true true .informedAndLessorFailedToActInDueTime =
    true := rfl
example : article1868EmergencyWorkPermitted true true .other = false := rfl
example : article1868EmergencyWorkPermitted false true .attemptedToInformWithoutSuccess =
    false := rfl
example : article1868PermittedWithholdingInCents 5000 true = 5000 := rfl
example : article1868PermittedWithholdingInCents 5000 false = 0 := rfl

end QuebecLaw.GeneralLease
