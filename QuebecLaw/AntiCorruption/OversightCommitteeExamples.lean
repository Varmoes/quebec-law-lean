import QuebecLaw.AntiCorruption.OversightCommittee

namespace QuebecLaw.AntiCorruption

example : section35_1PenalProceedingWithinLimitation true false = false := rfl
example : section35_2OversightCommitteeName =
    "Comité de surveillance des activités de l’Unité permanente anticorruption" := rfl
example : section35_3OpinionWithinMandate (.followUpOfDisclosureToCommissioner true) = false :=
  rfl
example : section35_3OpinionWithinMandate .administrationOfUnitPenalOrCriminalInvestigations =
    true := rfl
example : section35_3OpinionRequiredOnMinisterRequest true false = false := rfl
example : section35_4ActionPermitted false true false = false := rfl
example : section35_4ActionPermitted false false true = false := rfl
example : section35_5PublicReleaseComplies true false true = false := rfl
example : section35_6ExaminationPermitted true true true true (.documentBookRegisterOrAccount false) =
    false := rfl
example : section35_6ExaminationPermitted true true false true (.personWithinUnit true) = false :=
  rfl
example : section35_6RecordsProductionAndFacilitationRequired true true = true := rfl
example : section35_7DirectOffence false .refusesInformation = false := rfl
example : section35_7SecondaryOffence true false = true := rfl
example : section35_7Fine true true true = some ⟨10000, 60000⟩ := rfl
example : section35_7Fine true false false = some ⟨15000, 100000⟩ := rfl
example : section35_8CommitteeCompositionComplies 3 false = false := rfl
example : section35_8AppointmentComplies true true 83 125 = false := rfl
example : section35_8AppointmentComplies true true 84 125 = true := rfl
example : section35_9ConvictionDisqualifies true true false true true = false := rfl
example : section35_9MinimumQualification true true = false := rfl
example : section35_10SelectionPanelComplies true true false true = false := rfl
example : section35_10RequiredCandidateCount 1 = some 3 := rfl
example : section35_10RequiredCandidateCount 2 = some 4 := rfl
example : section35_10RequiredCandidateCount 3 = some 5 := rfl
example : section35_10InformationConfidential true = true := rfl
example : section35_11TermYears true = 7 := rfl
example : section35_11TermYears false = 5 := rfl
example : section35_11ReappointmentPermitted = false := rfl
example : section35_11DismissalPermitted true 83 125 = false := rfl
example : section35_12GovernmentDeterminesPayAndEmploymentConditions = true := rfl
example : section35_13Quorum false true = false := rfl
example : section35_13Quorum true true = true := rfl

end QuebecLaw.AntiCorruption
