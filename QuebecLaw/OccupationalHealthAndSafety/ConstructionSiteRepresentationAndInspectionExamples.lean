import QuebecLaw.OccupationalHealthAndSafety.ConstructionSiteRepresentationAndInspection

namespace QuebecLaw.OccupationalHealthAndSafety

example : section207MeetingIntervalComplies none 14 = true := by decide
example : section207MeetingIntervalComplies (some 7) 8 = false := by decide
example : constructionTrainingTimeOffWithoutLossOfPay .jobSiteCommitteeMember true = true := rfl
example : section208AdaptedProvisionApplies .healthAndSafetyRepresentative false 76 = false :=
  by decide
example : section209RepresentativeRequiredAtStart 10 = true := by decide
example : section209WorkerDesignationRequirements true 1 5 10 = false := by decide
example : section209WorkerDesignationRequirements true 1 6 10 = true := by decide
example : section210RecommendationRecipientsComply false false true true false = false := rfl
example : constructionTrainingExpenseBorneByCommission .healthAndSafetyRepresentative .travel
    false = false := rfl
example : section212TimeOffBasis .interveneInWorkRefusal = .timeAsNecessary := rfl
example : section212TimeOffBasis .inspectWorkplaces = .categorySpecificRegulatedTime := rfl
example : constructionFullTimeStaffingRequired 99 12000000 12000000 = false := by decide
example : constructionFullTimeStaffingRequired 99 12000001 12000000 = true := by decide
example : constructionFullTimeStaffingRequired 100 100 12000000 = true := by decide
example : section212_1FullTimeRepresentativesDesignated true true 1 2 = false := by decide
example : section213AdaptedProvisionApplies true 97 = true := by decide
example : section214RepresentativeDeemedAtWork true = true := rfl
example : section215ConstructionIndustryActSection26Applies false = false := rfl
example : section215_1CoordinatorDesignationComplies true false true 2 2 = false := by decide
example : section215_2CoordinatorFunctionRecognized .accompanyInspector = true := rfl
example : constructionTrainingRequired .healthAndSafetyCoordinator true = true := rfl
example : section216FullTimeInspectorCoverageComplies 1 2 = false := by decide
example : section217InspectorMustOrderCorrectiveMeasures true false = false := rfl
example : section218InspectorMayOrderStoppage .allWork true = true := rfl
example : section219InspectorMayAuthorizeResumption false = false := rfl
example : section220OpeningNoticeRequirementMet true true 179 = false := by decide
example : section220OpeningNoticeRequirementMet true true 180 = true := by decide
example : section221ProvisionsMustDetermineRole .principalContractor true = true := rfl
example : section222CommunicationComplies true true false = false := rfl

end QuebecLaw.OccupationalHealthAndSafety
