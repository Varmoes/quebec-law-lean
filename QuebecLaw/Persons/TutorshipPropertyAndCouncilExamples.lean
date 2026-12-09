import QuebecLaw.Persons.TutorshipPropertyAndCouncil

namespace QuebecLaw.Persons

example : article214ActsTreatedAsOne false true false = true := rfl
example : article214PriorAppraisalRequired 4000000 false = false := rfl
example : article214PriorAppraisalRequired 4000001 true = false := rfl
example : article214PriorAppraisalRequired 4000001 false = true := rfl
example : article215Effect .tutorActedAlone = .mayEndWithinOneYearAfterMajority := rfl
example : article216ClerkMustGiveNotice false true = true := rfl
example : article217PublicCuratorNotice (.qualifyingGift 4000000) =
    .noNoticeRequiredUnderThisRule := rfl
example : article217PublicCuratorNotice (.indemnityPaidForMinor true) =
    .noticeWithoutFifteenDayMinimum := rfl
example : article218TutorDrawsFromAdministeredProperty false true = true := rfl
example : article219ExpenseDecisionMaker false false = .court := rfl
example : article220FundsManagedByMinor .earningsFromWork = true := rfl
example : article220CourtMayFixAmount true false true true false = false := rfl
example : article221PropertyTutorshipConferredOnPublicCurator 4000000 false = false := rfl
example : article221PropertyTutorshipConferredOnPublicCurator 4000001 false = true := rfl
example : article222RequiredCouncilSize false = 3 := rfl
example : article223CouncilEstablished .directorOfYouthProtectionOrRecommendedTutor = false := rfl
example : article224InterestedPersonMayInitiate true false = false := rfl
example : article225MustInitiate true false = true := rfl
example : article225ParentsMayUse .applyForCourtDesignatedSingleMember = true := rfl

end QuebecLaw.Persons
