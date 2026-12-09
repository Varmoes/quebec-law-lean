import QuebecLaw.FrenchLanguage.OfficeGovernanceAndReporting

namespace QuebecLaw.FrenchLanguage

example : section157EstablishedOfficeName = "Office québécois de la langue française" := rfl
example : section158HeadOfficeRequirements .quebec true true true false = false := rfl
example : section159MandateRecognized (.ensureCharterCompliance false) = false := rfl
example : section160StatutoryIndicatorsCovered ⟨true, true, true, true, true, false, true, true⟩
    = false := rfl
example : officeReportTablingTimely (.receiptWhileAssemblySitting 30) = true := by decide
example : officeReportTablingTimely (.assemblyNotSitting 16) = false := by decide
example : section161CollaborationRequired true false = false := rfl
example : section161_1BiennialReportRequirement true true true = true := rfl
example : section162OfficeMayAssistOrReceiveSuggestions .naturalPerson true = true := rfl
example : section163ResearchProgramComplies .languagePolicies false = false := rfl
example : section163_1ReportToCommissionerRequired true false = false := rfl
example : section164ExternalAgreementAuthorized .internationalOrganization false = false := rfl
example : section165NonPermanentMemberContinues true false = true := rfl
example : section165_1QuorumMet 4 8 = false := by decide
example : section165_1QuorumMet 5 8 = true := by decide
example : section165_2MeetingRequirements true true false = false := rfl
example : section165_3DirectPowerAndPeriodicReporting .section38FirstParagraph true = true := rfl
example : section165_4SubstituteMayAct true false true = false := rfl
example : section165_5OtherMembersMayBeRemunerated false = false := rfl
example : section165_6StaffAppointmentComplies true = true := rfl
example : section165_7OfficialActProtection .committeeMember true false true = false := rfl
example : section165_8CommitteeCompositionAllowed true false = false := rfl
example : section165_9DocumentAuthentic (.meetingMinutes false) true = false := rfl
example : section165_10AnnualActivitiesReportComplies true true false = false := rfl
example : section165_11CommitteeAdviceInScope .linguisticOfficialization true true = true := rfl
example : section165_12CommitteeCompositionComplies .linguisticSituationMonitoring true true true 1
    = false := by decide
example : officeCommitteeMemberRemunerationAllowed false = false := rfl
example : officeExpenseReimbursementAvailable true true false = false := rfl
example : section165_14CommitteeOperatingRuleComplies true = true := rfl

end QuebecLaw.FrenchLanguage
