import QuebecLaw.CivilProcedure.ExternalWitnessExamination

open QuebecLaw.CivilProcedure

example : article295OutsideCourtExaminationPermitted false true = true := rfl
example : article295DepositionHasInCourtEffect true true true false = false := rfl
example : article296CourtMayArrangeRemoteOrCommissionedExamination false true = true := rfl
example : article296RepresentativeNoticeCompliant true true true 4 = false := rfl
example : article296RepresentativeNoticeCompliant true true true 5 = true := rfl
example : article297WitnessMayRefrainFromAnswering .fundamentalRights = true := rfl
example : article297WitnessMayRefrainFromAnswering .other = false := rfl
example : article298MinisterBearsInterpreterRemuneration .mingan true false = false := rfl
example : article298MinisterBearsInterpreterRemuneration .roberval true false = true := rfl
example : article299WitnessAccessibilityRoute true false = .interpreterAtMinisterExpense := rfl
example : article300PartySelectedSiteRecordingCompliant false true = true := rfl
example : article300FiledTranscriptCompliant false = false := rfl
example : article301TranscriptionRequiredOnAppeal true false = true := rfl
example : article301EachPartyAdvancesOwnWitnessTranscriptionCost false = false := rfl
