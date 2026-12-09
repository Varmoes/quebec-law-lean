import QuebecLaw.CivilProcedure.CrossBorderNotificationAndEvidence

namespace QuebecLaw.CivilProcedure

example : article495JudgmentWithoutNotificationCertificateAvailable true true true false = false :=
  rfl
example : article495RevocationApplicationAvailable true false true true = false := rfl
example : article496ForeignPleadingNotificationRequirements true false true false = false := rfl
example : article496NotificationCostRequirements false true = true := rfl
example : article497TestimonyMode false = .atDistance := rfl
example : article497WitnessImmune .notifyPleading true true = false := rfl
example : article497DefaultPunishableOnlyByResidenceCourt true true false = true := rfl
example : article498IncomingSubpoenaHomologationRequirements true true true true false = false :=
  rfl
example : article498IncomingSubpoenaHomologationRequirements true true true false false = true :=
  rfl
example : article498IncomingSubpoenaNotificationTimely true 9 = false := by decide
example : article499CommissionerMayBeAppointed true true false = false := rfl
example : article500PromptDeliveryAndExecutionDuty false true true = true := rfl
example : article501RepresentativeNoticeSufficient true 5 = true := by decide
example : article502CommissionerMayAskOrAllowQuestion true false = true := rfl
example : article503CommissionReportComplies ⟨true, true, true, false, true⟩ = false := rfl
example : article504CourtMayAppointCommissioner true false = false := rfl
example : article505Procedure true = .differentProcedureRequested := rfl
example : article505ExecutionRequirements false true = false := rfl
example : article506ResponseTransmissionComplies .courtRefusalDecision true = true := rfl
example : article507ApplicationRouteAvailable true (.incidental false) = false := rfl
example : article508AttachmentsComplete true true true false = false := rfl
example : article508TranslationRequirements false true true false = false := rfl

end QuebecLaw.CivilProcedure
