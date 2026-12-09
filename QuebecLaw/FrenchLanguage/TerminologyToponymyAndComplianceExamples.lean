import QuebecLaw.FrenchLanguage.TerminologyToponymyAndCompliance

namespace QuebecLaw.FrenchLanguage

example : section116OfficeMayRequestCommittee true false true = true := rfl
example : section116CommitteeDutiesComply true false = false := rfl
example : section116_1OfficeMayRecommendOrStandardize false = false := rfl
example : section116_1StandardizedTermDisseminationComplies true true false = false := rfl
example : section118TermUseObligatory true true .administrationContract = true := rfl
example : section118TermUseObligatory true true
    (.teachingManualOrEducationalOrResearchWork false true) = false := rfl
example : section122AdministrativeHome = .officeQuebecoisDeLaLangueFrancaise := rfl
example : section123CompositionComplies 7 6 true true = false := rfl
example : section123_1ExpiredMemberRemainsInOffice false = true := rfl
example : section123_2HasQuorum 7 3 = false := rfl
example : section123_2HasQuorum 7 4 = true := rfl
example : section123_2ChairCastingVoteAvailable true = true := rfl
example : section123_3TechnicalParticipationPermitted false = false := rfl
example : section124CommissionHasPower .decideUnnamedPlace = true := rfl
example : section124GovernmentHasRegulatoryPower .regulateSelectionSpellingAndApproval = true := rfl
example : section125DutyApplies (.adviseOnGovernmentReferral false) = false := rfl
example : section126NamingOrRenamingPermitted (.localMunicipal false) = false := rfl
example : section126NamingOrRenamingPermitted .unorganized = true := rfl
example : section126_1NoticeWithoutDelayRequired true = true := rfl
example : section127AnnualPublicationComplies false 2 = false := rfl
example : section128PlaceNameUseObligatory true false .trafficSign = false := rfl
example : section128_1ComplaintProcedureRequired true = true := rfl
example : section128_2AnnualComplaintReportRecipient true true =
    some .frenchLanguageCommissioner := rfl
example : section128_3MinisterMayOrderRemedialMeasures true true ⟨true, true, 14⟩ = false := rfl
example : section128_3MinisterMayOrderRemedialMeasures true true ⟨true, true, 15⟩ = true := rfl
example : section128_4AssistanceAndPeriodicReportsRequired true = true := rfl
example : section128_5AssistanceMustEnd true false = false := rfl
example : section128_6AnalysisComplies .startOfHealthSocialServicesOrSchoolBodyActivities 180
    true true true = true := rfl
example : section128_6AnalysisComplies
    .withdrawalOfCivilAdministrationAgencysSection29_1Recognition 181 true true true = false := rfl
example : section128_7OfficeMayAnalyze true true ⟨true, false, 15⟩ = false := rfl
example : section128_8OfficeOutcome true true ⟨false, false, 0⟩ = .reportOpinionToMinister := rfl
example : section128_8OfficeOutcome false true ⟨false, false, 0⟩ = .issueCertificate := rfl
example : section128_8OfficeOutcome false false ⟨false, false, 0⟩ = .waitForCompliantNotice := rfl
example : section128_8MinisterOutcome false ⟨true, true, 15⟩ =
    .orderProgramAndSendDecisionWithoutDelayToOfficeAndBody := rfl

end QuebecLaw.FrenchLanguage
