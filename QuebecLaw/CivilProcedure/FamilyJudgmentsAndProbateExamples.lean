import QuebecLaw.CivilProcedure.FamilyJudgmentsAndProbate

namespace QuebecLaw.CivilProcedure

example : article450SupportRegisterDuties true true true false = false := rfl
example : article450RegisterInformationConfidential true = true := rfl
example : article451DeprivationOrWithdrawalProcedure true false = false := rfl
example : article451DirectorMayInterveneAsOfRight true true = true := rfl
example : article451RestorationProcedure true true false = false := rfl
example : article452CourtMayEstablishCouncilFor .tutorAppointment = true := rfl
example : article453AncillaryApplicationsDecidedAtJudgment .divorce false = false := rfl
example : article453PatrimonialDeterminationTimingCompliant .divorce false true = true := rfl
example : article454IdentifiedResponseAvailable true (.amend false) = false := rfl
example : article454IdentifiedResponseAvailable true .denyAndProceedingContinues = true := rfl
example : article455RequiredEntriesSpecified .alterRegister false = false := rfl
example : article455BindingOnRegistrar .drawUpAct = true := rfl
example : article456ClerkNoticesCompliant .divorce ⟨true, true, false, true, true⟩ = false := rfl
example : article456DepositaryDisclosureCompliant true true false = false := rfl
example : article456_1AdoptionNoticeCompliant true true true true false = false := rfl
example : article456_1AdoptionNoticeCompliant true true false false false = true := rfl
example : article456_2HealthMinisterNoticeRequired true true = true := rfl
example : article457InitialDistrictClerkMustReceive true false = false := rfl
example : article457_1JudgmentTransmissionRequired true true false = false := rfl
example : article457_1TransmissionCompliant true false = false := rfl
example : article458OppositionNoticeCompliant 4 true = false := rfl
example : article458OppositionNoticeCompliant 5 true = true := rfl
example : article458CourtMustAdmitAndSetEarlyHearing true = false := rfl
example : article458SolemnizationStayed true = true := rfl
example : article458PartyMayObtainDefaultCertificate true = true := rfl
example : article458OfficiantMayProceedAfterDefault false = false := rfl
example : article458CourtMayAwardOrHearDamagesOnDismissal true false = false := rfl
example : article458CourtMayAwardReprisalDamages true true = true := rfl
example : article459SpecialClerkMayExemptAndDesignateRecipients true = true := rfl
example : article460SpecialClerkMayOrderDestination .designatedNotaryForExamination true = true := rfl
example : article461RecordLocation .notary = .attachedToMinutesInNotarysRecords := rfl
example : article461CopiesOnRequest .court true = [.will, .probateJudgment, .supportingEvidenceIfProduced] := rfl
example : article462SubsequentContestAvailable true true true false = false := rfl
example : article463MayRequestLetters true true .legateeByParticularTitle = true := rfl
example : article463LettersContentsCompliant true true (.lastWill true true false) = false := rfl
example : article464VerificationNoticeCompliant false false true = true := rfl
example : article464VerificationNoticeCompliant true false true = false := rfl

end QuebecLaw.CivilProcedure
