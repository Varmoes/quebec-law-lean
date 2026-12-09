import QuebecLaw.AdministrativeJustice.TribunalProceedingsAndConciliation

namespace QuebecLaw.AdministrativeJustice

example : section106TribunalMayRelieveFromDefault true true false = false := rfl
example : section107MemberMayOrderStay true false true = true := rfl
example : section107ExecutionSuspendedAndProceedingHasPriority false false = false := rfl
example : section109RuleAdoptionComplies 10 5 true true = false := by decide
example : section110MotionFiledInTime .courtOfQuebecOffice .ordinary 31 = false := by decide
example : section110MotionFiledInTime .tribunalSecretariat .socialAffairs 60 = true := by decide
example : section110MotionFiledInTime .tribunalSecretariat
    .administrativeReviewUndisposedByStatutoryDeadline 365 = true := rfl
example : section114AuthorityTransmissionComplies true true true 30 = true := by decide
example : section114_1TribunalMayFixFairAndReasonableIndemnity true false = false := rfl
example : section116MaySuspendForAuthorityToRule true true = false := rfl
example : section117MustReferQuestionToCourtOfQuebecAndNotifyRevenueMinister true
    (.parentalInsuranceChapterFour true) = false := rfl
example : section118MayJoinCases true true false false = true := rfl
example : section119HasHearingAndDecisionPriority
    (some .expropriationSection71ParagraphOneSupplementalProvisionalIndemnity) = true := rfl
example : section119_4TimetableRequired true (.municipalTaxation 100000 100000) = true := by decide
example : section119_4AssessorReportRequired true 99999 100000 = true := by decide
example : section119_4TimetableRequired false .expropriation = false := by decide
example : section119_6MustOfferConciliation true false = false := rfl
example : section120ConsensualConciliationPermitted .president true true false true = false := rfl
example : section121ConciliationSuspendsProceeding = false := rfl
example : section121_2MemberBarredFromHearingApplication true true true = true := rfl

end QuebecLaw.AdministrativeJustice
