import QuebecLaw.Police.ProvisionalAdministrationAndIndependentInvestigations

namespace QuebecLaw.Police.ProvisionalAdministrationAndIndependentInvestigations

example : section276InitialReportComplies true false = false := rfl
example : section276FinalReportComplies true false = false := rfl
example : section277EmployerBearsProvisionalAdministrationCosts true = false := rfl
example : section278OutcomePermitted .orderEmployingMunicipalityToApplySection87 true true true =
    false := rfl
example : section278OutcomePermitted .recommendMontrealPoliceChiefDismissalUnderCharterSection110
    true true true = true := rfl
example : section279PoliceForceInquiryPermitted true = true := rfl
example : section280MunicipalForceInquiryMayBeCommissioned true false = false := rfl
example : section281ServiceAdequacyInquiryMayBeCommissioned false true = true := rfl
example : section282InquiryRefusalNoticeComplies true true false = false := rfl
example : section283InquiryPowersAndImmunity true = true := rfl
example : section283ImprisonmentPower = false := rfl
example : section284InvestigationReportComplies true true true true = false := rfl
example : section285MinisterMustDirectCorrection true = true := rfl
example : section286MinisterNoticeRequired .competentSpecialConstableAuthority true false true =
    true := rfl
example : section286MinisterNoticeRequired .policeDirector true true true = false := rfl
example : section286IndependentBureauNoticeRequired true true = true := rfl
example : section287InitialProgressNoticeComplies .independentInvestigationsBureau true true 45 =
    true := rfl
example : section287InitialProgressNoticeComplies .policeDirector true true 46 = false := rfl
example : section287SubsequentProgressNoticeComplies true true 4 = false := rfl
example : section288FileSubmissionRequired true false = false := rfl
example : section289InvestigationOrderPermitted true true true false = false := rfl
example : section289DefaultInvestigationCostAllocationApplies false = true := rfl
example : section289_1IncidentInvestigationRequired true true .death = false := rfl
example : section289_1IncidentInvestigationRequired false true .injuryFromFirearmUsedByPoliceOfficer =
    true := rfl
example : section289_1SexualOffenceInvestigationRequired true true true false = true := rfl
example : section289_1SexualOffenceInvestigationRequired true true false false = false := rfl
example : section289_1_1TerminationPermitted true true true false false = false := rfl
example : section289_1_1TerminationPermitted true false true true true = true := rfl
example : section289_1_1BureauMustCompleteOnNewFact true = true := rfl
example : section289_2ReportingComplies true true false = false := rfl
example : section289_3MinisterMayDirectExceptionalInvestigation true true true true = false := rfl
example : section289_3_1FileTransmissionComplies true ⟨true, true, false, true, true⟩ = false :=
  rfl

end QuebecLaw.Police.ProvisionalAdministrationAndIndependentInvestigations
