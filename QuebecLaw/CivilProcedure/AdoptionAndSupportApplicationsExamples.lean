import QuebecLaw.CivilProcedure.AdoptionAndSupportApplications

namespace QuebecLaw.CivilProcedure

example : article435AdoptionEligibilityServiceRecipients true false true 9 = [.knownParents] := rfl
example : article435AdoptionEligibilityServiceRecipients false false false 14 = [.child] := rfl
example : article436PlacementApplicantPermitted false .adopterAlone = false := rfl
example : article436_1ParentOfOriginDocumentRequired true true false = true := rfl
example : article437PlacementNoticeSender true = .applicantForSpecialConsent := rfl
example : article438SpecialConsentRevocationServiceRecipients true 10 = [.adopter, .child] := rfl
example : article439ReportNoticeToChild true true 14 = .required := rfl
example : article439ReportNoticeToChild true true 13 = .noRouteEstablishedUnderThisRule := rfl
example : article440AdoptionApplicationProperlyMade true 2 false = false := rfl
example : article441Recipients false true false = [.adultAdopteeServed, .childrenAgedFourteenOrOverNotified] :=
  rfl
example : article442ForeignAdoptionRecognitionDocumentsMet false = false := rfl
example : article442_1PartiesMayUseAccreditedMediator true false true true = true := rfl
example : ChildSupportRegulatoryInstrumentsFacts.article443RequirementsMet
    ⟨true, true, true, false⟩ = false := rfl
example : article444PartysDocumentsComplete true true false = false := rfl
example : article444RulingRoute true false false =
    .defenceNotHeardCourtMayRuleAfterHearingPlaintiffAndExaminingDocuments := rfl
example : article445DefaultNotificationRequirementsMet true true 4 = false := rfl
example : article445DefaultNotificationRequirementsMet true true 5 = true := rfl
example : article446CourtMaySupplementInformation false true = true := rfl
example : ChildSupportJudgmentFacts.article447RequirementsMet ⟨true, true, false, true⟩ =
    false := rfl
example : article448JudgmentRequirementsMet false true false = false := rfl
example : article449BenefitsMustBeDeclaredInAgreement true false true = true := rfl

end QuebecLaw.CivilProcedure
