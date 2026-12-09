import QuebecLaw.Persons.TutorshipCouncil

namespace QuebecLaw.Persons

example : Article226MeetingInvitee.mustBeCalled .parentOfMinor = true := rfl
example : Article226MeetingInvitee.mustBeCalled (.sibling true false) = false := rfl
example : article226MayInviteOtherAdultRelativeConnectionOrFriend true true = true := rfl
example : article226CallRequirementsMet 4 true true = false := rfl
example : article226CallRequirementsMet 5 true true = true := rfl
example : article226AttendanceDoesNotBarMeeting 1 = true := rfl
example : article227MayParticipateAndGiveAdvice (.otherAscendant true) = true := rfl
example : Article228CouncilAppointmentFacts.requirementsMet ⟨3, 2, true, true, true, true⟩ =
    false := rfl
example : Article228CouncilAppointmentFacts.requirementsMet ⟨3, 2, true, true, true, false⟩ =
    true := rfl
example : article229VacancySelection true true true = some .designatedAlternateOfSameLine := rfl
example : article229VacancySelection false false true = some .relativeOrConnectionOfOtherLineOrFriend :=
  rfl
example : article230TutorInvitationRequirementMet false = false := rfl
example : article231CourtMayConstituteOnePersonCouncil (some .majorFamilyImpediment) true =
    true := rfl
example : article231MayDesignateOnePersonCouncilMember false
    (.directorOfYouthProtectionOrPublicCurator true) = false := rfl
example : article231MayDispenseWithPriorMeeting true true = true := rfl
example : article232CompulsionBarApplies false = true := rfl
example : article232MembershipTermsMet true false = false := rfl
example : article232ReleaseAvailable true true = false := rfl
example : article233CouncilGivesAdviceOrDecides true = true := rfl
example : article233CouncilActsForMinorBeneficiary true true .beConsulted = true := rfl
example : article233_1CouncilMustFacilitate 1 true = false := rfl
example : article233_1CourtDecidesOnApplication 2 true true true = true := rfl
example : article234AnnualMeetingDue true = true := rfl
example : article234ThreeMemberCouncilCanDeliberate 1 true = true := rfl
example : article234ThreeMemberCouncilCanDeliberate 1 false = false := rfl
example : article234DecisionOrAdviceVotingRequirementsMet 2 3 true = true := rfl
example : article234DecisionOrAdviceVotingRequirementsMet 2 3 false = false := rfl
example : article234CompositionNoticeRequired true (.minor 13) = false := rfl
example : article234CompositionNoticeRequired true (.minor 14) = true := rfl
example : article234CompositionNoticeRequired true .publicCurator = true := rfl
example : article235MustCauseTutorAdHocAppointment true = true := rfl
example : Article236CouncilOversightFacts.requirementsMet ⟨true, false, true⟩ = false := rfl
example : article236CouncilMayInspectAndCopy true = true := rfl
example : article237ApplicationAvailable .revisionOfCouncilDecision true true false false =
    false := rfl
example : article237ApplicationAvailable .authorizationToInitiateNewCouncil true true false false =
    true := rfl
example : article237ApplicationAvailable .authorizationToInitiateNewCouncil true true false true =
    false := rfl
example : article237SecretaryMustSendRecord true = true := rfl
example : article237CouncilNotificationRequirementMet true = true := rfl
example : article238TutorMayDemandMeeting true = true := rfl
example : article238TutorMayApplyToActAlone true false = false := rfl
example : article239CouncilMustPreserveTutorshipRecords true = true := rfl
example : article239CouncilMustTransferRecords true = true := rfl

end QuebecLaw.Persons
