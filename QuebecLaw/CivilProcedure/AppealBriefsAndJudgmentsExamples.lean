import QuebecLaw.CivilProcedure.AppealBriefsAndJudgments

namespace QuebecLaw.CivilProcedure

example : defaultAppealBriefDeadline .respondent = (.expiryOfAppellantDefaultPeriod, 2) := rfl
example : appealBriefMeetsArticle373 true true true false true = false := rfl
example : appealMemorandumRequired .habeasCorpus false = true := rfl
example : appellateJudgeMayRequestAdditionalNotes false true = false := rfl
example : appealLapsesForAppellantFilingDefault true false = true := rfl
example : clerkMustIssueAppealLapseCertificate true true = false := rfl
example : pendingAppealApplicationMeetsArticle377 true true false true = false := rfl
example : appealIncidentalApplicationMayBeDecidedDirectly .ordinaryNonMerits .clerk =
    false := rfl
example : appealIncidentalApplicationMayBeDecidedDirectly .substituteLawyer .clerk = true := rfl
example : appealIncidentalApplicationMayBeReferred .judgeAlone .panel true = true := rfl
example : appellateJudgeMaySafeguardOrCorrectProceeding true false = false := rfl
example : courtOfAppealMayAuthorizeNewEvidence true false = false := rfl
example : appealTitleDeadlinesSuspendedByConference true = true := rfl
example : AppellateSettlementConference.meetsArticle382 ⟨true, true, true, true, false⟩ =
    false := rfl
example : appellateClerkMustSetDownAppeal false false true false true = true := rfl
example : panelMayRequestHearingDuringAdvisement true true = true := rfl
example : appellateHearingNoticeIncludesRequiredInformation true false = false := rfl
example : appellatePanelSizePermitted 5 true = true := by decide
example : appellateJudgeMayHearAppeal false true = false := rfl
example : appellateDecisionHasConcurringMajority 2 3 = true := by decide
example : appellateDecisionMayBeDeposited true 2 5 = false := by decide
example : chiefJusticeMayOrderNewAppealHearing true false = false := rfl
example : appellateDecisionContentsMeetArticle389 true true false true = false := rfl
example : appealDecisionImmediatelyEnforceable true = false := rfl
example : appellateCourtOrJudgeMayStayExecution true false = false := rfl

end QuebecLaw.CivilProcedure
