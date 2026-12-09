import QuebecLaw.Persons.MinorLegalTutorship

namespace QuebecLaw.Persons

example : MinorTutorshipScope.undivided.includesPerson = true := rfl
example : MinorTutorshipScope.undivided.includesProperty = true := rfl
example : nonParentTutorActsWithParentalAuthority .personOnly false true = false := rfl
example : numberOfPersonalTutorsWithinLimit false 2 = false := by decide
example : numberOfPersonalTutorsWithinLimit true 2 = true := by decide
example : multiplePropertyTutorsPermitted = true := rfl
example : propertyTutorResponsibleForAsset .propertyOnly true false = false := rfl
example : legalPersonMayServeAsPropertyTutor false = false := rfl
example : minorRequiresAdHocTutor true = true := rfl
example : MinorTutorshipAdministrator.publicCurator.seat = .administratorsPlaceOfOffice := rfl
example : MinorTutorshipAdministrator.other.seat = .minorsDomicile := rfl

private def review : ProposedTutorCourtReview := ⟨true, true, false, true⟩

example : review.mustConsiderJudicialRecord = true := rfl
example : review.mustConsiderAdverseCivilJudgments = false := rfl
example : review.mustConsiderBankruptcy = true := rfl
example : parentIsLegalTutorOfMinor true false true true = true := rfl
example : parentIsLegalTutorOfConceivedUnbornChild true true false true = true := rfl
example : parentMustActForConceivedUnbornChild true false = false := rfl
example : parentsExerciseTutorshipTogether false false true = false := rfl
example : parentalTutorshipMandateMayBeGranted true true = true := rfl
example : parentalTutorshipMandatePresumed true true false = false := rfl
example : parentalTutorshipContinuesAfterCustodyJudgment true false = true := rfl
example : parentMayReferTutorshipDisagreementToCourt true true = true := rfl
example : tutorshipDisagreementDecisionMeetsArticle196 true true true false = false := rfl
example : parentalTutorshipLost false true false = false := rfl
example : parentalTutorshipLost true false false = true := rfl
example : parentMayBeReinstatedAsTutor true true = true := rfl
example : youthProtectionDirectorBecomesTutorAfterDeprivation true true false true = false := rfl
example : youthProtectionDirectorBecomesTutorAfterDeprivation true true false false = true := rfl
example : youthProtectionDirectorIsTutorBeforeAdoptionPlacement false true false false = true := rfl
example : youthProtectionDirectorIsTutorBeforeAdoptionPlacement true false true false = false := rfl

end QuebecLaw.Persons
