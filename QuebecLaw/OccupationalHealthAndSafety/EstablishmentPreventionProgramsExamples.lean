import QuebecLaw.OccupationalHealthAndSafety.EstablishmentPreventionPrograms

namespace QuebecLaw.OccupationalHealthAndSafety

example : section52RegisterComplies true true false true = false := rfl
example : section53WorkPermitted true false true true = false := rfl
example : section54ConstructionOrAlterationMayProceed true true false = false := rfl
example : section54CopyTransmissionComplies true false false true = true := rfl
example : section55NoticeRequired .french false true false .closing = true := rfl
example : section55NoticeRequired .english false true false .closing = false := rfl
example : section55NoticeComplies true false = false := rfl
example : section56OwnerMeasuresRequired true false = false := rfl
example : section57RegulatedLivingConditionsRequired true = true := rfl
example : section58MeetsWorkforceThreshold (section58WorkerCount 18 2) = true := rfl
example : section58EstablishmentProgramRequired false false true = true := rfl
example : section58MaintenanceRequiredThroughDecember31OfYear true 2026 = some 2027 := rfl
example : section58PreparationImplementationAndUpdatesComply true true true true true false =
    false := rfl
example : section58_1SharedProgramPermitted ⟨true, true, true, true, true, true, 2⟩ = false :=
  rfl
example : section58_1SharedProgramPermitted ⟨true, true, true, true, true, true, 3⟩ = true :=
  rfl
example : section58_1EstablishmentProgramsRequiredPromptly true = true := rfl

private def completeCore : CoreEstablishmentPreventionContents :=
  ⟨true, true, true, true, true, true, true, true⟩

example : section59ProgramContentsComply ⟨completeCore, true, true, true, true, true, false, true⟩ =
    false := rfl
example : section60CommitteeTransmissionComplies false false = true := rfl
example : section60CommissionReportDueAtAnniversary 0 = false := rfl
example : section60CommissionReportDueAtAnniversary 6 = true := rfl
example : section60CommissionReportComplies true true true false true = false := rfl
example : section61CommissionMayOrder .amendContents = true := rfl
example : section61AmendedProgramTransmissionComplies true true false = false := rfl
example : section61_1EstablishmentActionPlanRequired false = true := rfl
example : section61_1ActionPlanCompliance true false true true true true = false := rfl
example : section61_2ActionPlanContentsComply completeCore false false = true := rfl
example : section61_2ActionPlanContentsComply completeCore true false = false := rfl

end QuebecLaw.OccupationalHealthAndSafety
