import QuebecLaw.OccupationalHealthAndSafety.FinalTransitionsAndSectorRules

namespace QuebecLaw.OccupationalHealthAndSafety

example : section328CommissionSucceeds .obligation = true := rfl
example : section330OfficerTransfers false = false := rfl
example : section331AppointeePublicServiceAndPensionConsequences true = true := rfl
example : section332FilesAndRecordsTransfer true = true := rfl
example : section333ReferenceReadsAsCorrespondingCurrentProvisions .contract true = true := rfl
example : section335ImplementationCostsFromConsolidatedRevenueFund true 19801231 = true := by decide
example : section335ImplementationCostsFromConsolidatedRevenueFund true 19810101 = false := by decide
example : section335_1SpecialChapterApplies .santeQuebec false = false := rfl
example : section335_2EmployerProtectiveEquipmentDutyComplies true false = false := rfl
example : section335_3DefaultWorkerRepresentativeCount false 50 = some 2 := by decide
example : section335_3DefaultWorkerRepresentativeCount false 51 = some 3 := by decide
example : section335_3DefaultWorkerRepresentativeCount false 1001 = some 6 := by decide
example : section335_3CommitteeMemberTrainingComplies true false 121 = true := by decide
example : section335_4RepresentativeTrainingComplies true 121 = false := by decide
example : section335_4DefaultMinimumTimeAppliesTo 7 = false := rfl
example : section335_4DefaultRepresentativeMinutes false 500 = some 4095 := by decide
example : section335_4DefaultRepresentativeMinutes false 600 = some 4875 := by decide
example : section335_5AdditionalFunctionMayBeAssigned .representative false true = false := rfl
example : section336MinisterResponsibleWhenDesignated true = true := rfl
example : repealScheduleCoversFormerProvision .originalRevision1980 true true 329 none = false :=
  by decide
example : repealScheduleCoversFormerProvision .updateDecember1981 true true 247 (some 2) = true :=
  by decide
example : repealScheduleCoversFormerProvision .updateDecember1981 true true 247 none = false :=
  by decide
example : repealScheduleCoversFormerProvision .updateMarch1985 false true 95 none = false :=
  by decide

end QuebecLaw.OccupationalHealthAndSafety
