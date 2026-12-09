import QuebecLaw.CivilProcedure.FamilyMediationAssessmentAndFiliation

namespace QuebecLaw.CivilProcedure

private def jan31 : Std.Time.PlainDate := Std.Time.PlainDate.ofYearMonthDayClip 2026 1 31
private def apr30 : Std.Time.PlainDate := Std.Time.PlainDate.ofYearMonthDayClip 2026 4 30
private def may1 : Std.Time.PlainDate := Std.Time.PlainDate.ofYearMonthDayClip 2026 5 1

example : Article420MediationConsiderations.requirementsMet ⟨true, true, false, true⟩
    .requestFamilyMediationService = false := rfl
example : article420MediationProcedureComplies true true = true := rfl
example : article421InitialStayOrAdjournmentWithinCap jan31 apr30 = true := by native_decide
example : article421InitialStayOrAdjournmentWithinCap jan31 may1 = false := by native_decide
example : article421ProceedingContinues true true true true = false := rfl
example : article421ProceedingContinues true true false false = true := rfl
example : article421OriginalJudgeRemainsSeized true false = true := rfl
example : article422FirstMeetingOrChosenMediatorStartTimely 20 = true := rfl
example : article422FirstMeetingOrChosenMediatorStartTimely 21 = false := rfl
example : article422ServiceDesignationAndSchedulingMet true true false 5 = false := rfl
example : article423MediatorReportRequired false true = true := rfl
example : article423ReportDistributionRequirementsMet true true true false = false := rfl
example : article423ClerkDutiesMet true true true = true := rfl
example : article423StayOrAdjournmentEnds true = true := rfl
example : article424FeeApportionmentSource true true = .courtOrder := rfl
example : article424FeeApportionmentSource false true = .partiesAgreement := rfl
example : article424FeeShareByIncome 200 80 50 150 = some ⟨6000, 200⟩ := rfl
example : article425CourtMayOrderPsychosocialExpertAppointment true = true := rfl
example : article425AppointmentDecisionRequirementsMet true jan31 apr30 = true := by native_decide
example : article425AppointmentDecisionRequirementsMet true jan31 may1 = false := by native_decide
example : article426TransmissionAndAppointmentRequirementsMet true true false = false := rfl
example : article427ServiceDeadlineOversightMet true = true := rfl
example : article427ExpertMayApplyForExtension true false = false := rfl
example : article427ClerkMustInformService true = true := rfl
example : article428ReportTransmissionRequirementsMet true true true true .judgeDesignatedByChief =
    false := rfl
example : article428ReportTransmissionRequirementsMet true true true false .judgeDesignatedByChief =
    true := rfl
example : article429CourtMayOrderAccess true true false .santeQuebec = false := rfl
example : Article430JointDraftAgreementFacts.requirementsMet ⟨true, true, true, false, true⟩ =
    false := rfl
example : article430DraftAppliesSubjectToProvisionalMeasures true = true := rfl
example : article431JointApplicationLapses true true false false false false = true := rfl
example : article431JointApplicationLapses false false false true true true = false := rfl
example : Article431_0_1FiliationApplicationFacts.requirementsMet
    ⟨.onePartyToSurrogacyAgreement, true, true, true, true⟩ = true := rfl
example : article431_0_2MinisterNotificationAndInterventionRoute true true = true := rfl
example : article431_0_3RegulatoryProfileRequirementsMet true true false = false := rfl
example : article431_0_4ForeignFiliationRecognitionAttachmentsMet true false true true =
    false := rfl
example : Article431_1AdoptionApplicationFacts.requirementsMet
    ⟨true, true, true, true, true, false⟩ = false := rfl
example : article432NotificationRoute (.specialConsent false) false = none := rfl
example : article432NotificationRoute (.specialConsent true) true =
    some .youthProtectionDirectorForAdoptersDomicileAndMinister := rfl
example : article432DirectorOrMinisterMayInterveneAsOfRight true = true := rfl
example : article432NoticeToPartyOrInterestedPersonRequirementsMet true false true = false := rfl
example : article433AdmitCommissionMemberOrAuthorizedPerson true true = true := rfl
example : article433HearingInformationProtectedFromDisclosureAndCompulsion true true = true := rfl
example : article434ChildReturnServiceRoute true true = some .notifyYouthProtectionDirector :=
  rfl
example : article434ChildReturnServiceRoute true false = some .servePersonEntrustedWithChild :=
  rfl
example : article434DirectorNoticeRequirementsMet true true false = false := rfl
example : article434HearingProtection true false = ⟨true, true⟩ := rfl
example : article434HearingProtection false false = ⟨true, false⟩ := rfl
example : article434HearingProtection true true = ⟨false, false⟩ := rfl

end QuebecLaw.CivilProcedure
