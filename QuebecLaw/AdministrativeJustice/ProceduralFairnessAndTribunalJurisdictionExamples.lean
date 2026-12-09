import QuebecLaw.AdministrativeJustice.ProceduralFairnessAndTribunalJurisdiction

namespace QuebecLaw.AdministrativeJustice

example : section1Objectives.length = 5 := rfl
example : section1GeneralProcedureApplies .adjudicative true = true := rfl
example : section1SupplementaryProcedureApplies false true = false := rfl
example : section2FairnessDutyApplies true true = true := rfl
example : section3WithinAdministration true true 5 10 = false := rfl
example : section3WithinAdministration true true 6 10 = true := rfl
example : section4AdministrativeProcessComplies ⟨true, true, true, false, true, true, true, true⟩ =
    false := rfl
example : section5PriorNoticeExceptionApplies true false false = false := rfl
example : section5PriorNoticeExceptionApplies false true true = true := rfl
example : section5PriorProcessComplies .orderToDoOrRefrain false true true false = false := rfl
example : section6DecisionMustBePostponed true true false = true := rfl
example : section6PostponementComplies true false = false := rfl
example : section6ReviewRightNoticeComplies true true false = false := rfl
example : section7ReviewParticipationComplies true false = false := rfl
example : section8UnfavourableDecisionReasonsAndRecourseComply true true false false = true := rfl
example : section9ImpartialityDutyApplies true = true := rfl
example : section10HearingComplies true false true false = false := rfl
example : section10HearingComplies true false true true = true := rfl
example : section11EvidenceMustBeRejected true false false = false := rfl
example : section11EvidenceMustBeRejected false false true = true := rfl
example : section12ParticipationComplies ⟨true, true, true, true, false⟩ = false := rfl
example : section13DecisionCommunicationComplies true true true false = false := rfl
example : section14TribunalJurisdictionExclusive true true = false := rfl
example : section15ContestationDispositionPermitted true .makeDecisionThatShouldHaveBeenMade false =
    false := rfl
example : section16TribunalSeatComplies true true false = false := rfl
example : section17Divisions.length = 4 := rfl
example : section18SocialAffairsJurisdiction .immigration false = false := rfl
example : section19CriminalCodeReviewBoardJurisdiction false true = true := rfl
example : section19ReviewBoardChairAuthority false true = true := rfl
example : section20IncomeSupportSocialAidAndAllowanceJurisdiction true = true := rfl
example : section21PanelComplies .saaq16_4VehicleAdaptationForPersonWithDisability 2 1 false =
    false := rfl
example : section21PanelComplies .other 2 1 false = true := rfl
example : section22ConfinementMatterWithinSocialAffairsJurisdiction true false = false := rfl
example : section22_1ConfinementPanelComplies 3 true true false = false := rfl
example : section22_1ConfinementPanelComplies 3 true true true = true := rfl

end QuebecLaw.AdministrativeJustice
