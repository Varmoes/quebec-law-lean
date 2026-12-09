import QuebecLaw.PublicationOfRights.PublicationAndEffect

namespace QuebecLaw.PublicationOfRights

example : article2934PublicationMethodPermitted (.otherMethod true) = true := rfl
example : article2934PublicationMethodPermitted (.landRegister false) = false := rfl
example : article2934_1LandRegistrationValidAsToRight true true true
    (.summaryApplication false) = false := rfl
example : article2934_1LandRegistrationValidAsToRight true true true
    (.summaryApplication true) = true := rfl
example : article2935PublicationRequestAllowed .minor .onBehalfOfAnother = true := rfl
example : article2936ClauseWithoutEffect true .relatedPenalClause = true := rfl
example : article2937MayRequestRenewal false = false := rfl
example : article2938PublicationStatus (.renunciation .partitionParentalUnionPatrimony) =
    .required := rfl
example : article2938PublicationStatus (.otherPersonalOrMovableRealRight false true) =
    .permitted := rfl
example : article2938PublicationStatus (.otherPersonalOrMovableRealRight false false) =
    .noGroundEstablished := rfl
example : article2939PublicationStatus (.dispositionRestriction true) .required =
    .noGroundEstablished := rfl
example : article2939PublicationStatus .transferOrTransmissionOfSuchRight .permitted =
    .permitted := rfl
example : article2940MayPublishImmovableAuthorityTransfer .quebecAndCanada = true := rfl
example : article2940FilingRequirementsMet true true true false true = false := rfl
example : article2941OpposabilityAndRankFromPublication true = true := rfl
example : article2941EffectConferredByPublication true false = false := rfl
example : article2941InterPartesPublicationConditionMet false false = true := rfl
example : article2941InterPartesPublicationConditionMet false true = false := rfl
example : article2942RenewalPreservesOpposabilityAndRank true = true := rfl
example : article2943KnowledgePresumed true false = false := rfl
example : article2943GoodFaithRebuttalBarred true (.landRegisterWithSummary true false) = true := rfl
example : article2943GoodFaithRebuttalBarred true (.landRegisterWithSummary true true) = false := rfl
example : article2943_1PredecessorTitleConditionMet .originalTitleOfState = true := rfl
example : article2943_1PredecessorTitleConditionMet (.otherTitle false) = false := rfl
example : article2944ExistenceRebuttablyPresumed true = true := rfl

end QuebecLaw.PublicationOfRights
