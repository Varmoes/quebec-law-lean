import QuebecLaw.Obligations.PartnershipGovernance

namespace QuebecLaw.Obligations

example : Article2209ThirdPersonParticipation.associationConcerningPartnersShare.permitted false =
    true := rfl
example : Article2209ThirdPersonParticipation.admissionAsPartnershipMember.permitted false =
    false := rfl
example : Article2209ThirdPersonParticipation.admissionAsPartnershipMember.permitted true =
    true := rfl

example : (Article2209ExclusionFacts.mk true 60 true true).partnerMayExcludeAcquirer =
    true := rfl
example : (Article2209ExclusionFacts.mk true 61 true true).partnerMayExcludeAcquirer =
    false := rfl
example : (Article2209ExclusionFacts.mk true 60 false true).partnerMayExcludeAcquirer =
    false := rfl
example : (Article2209ExclusionFacts.mk true 60 true false).partnerMayExcludeAcquirer =
    false := rfl
example : article2209RequiredReimbursement 1000 80 = 1080 := rfl

example : article2210ShareValuationRoute true false = .agreedValue := rfl
example : article2210ShareValuationRoute false true = .expertDesignatedByParties := rfl
example : article2210ShareValuationRoute false false = .expertDesignatedByCourt := rfl

example : Article2211ShareType.assets.mayBeHypothecated false false = false := rfl
example : Article2211ShareType.assets.mayBeHypothecated true false = true := rfl
example : Article2211ShareType.assets.mayBeHypothecated false true = true := rfl
example : Article2211ShareType.profits.mayBeHypothecated false false = true := rfl

example : article2212MayAgreeOnRespectiveManagementPowers = true := rfl
example : Article2213ManagerCandidate.thirdPerson.mayBeAppointed = true := rfl
example : article2213ManagerMayAct true false = true := rfl
example : article2213ManagerMayAct true true = false := rfl
example : article2213ManagerMayAct false false = false := rfl
example : article2213RevocationRule true false = .seriousReasonRequired := rfl
example : article2213RevocationRule true true = .ordinaryMandateRules := rfl
example : article2213RevocationRule false false = .outsideOngoingPartnershipRule := rfl

example : article2214MultipleManagerRule false false = .eachMayActSeparately := rfl
example : article2214MultipleManagerRule false true = .jointActionRequired := rfl
example : article2214MultipleManagerRule true false = .outsideUndividedManagementRule := rfl

example : article2215PartnersPresumedToHaveManagementPowers false = true := rfl
example : article2215CommonActEffect false true false = .bindsOtherPartnersUnderDefaultRule := rfl
example : article2215CommonActEffect false true true = .priorObjectionRequiresAssessment := rfl
example : article2215CommonActEffect true true false = .outsideDefaultCommonActRule := rfl
example : article2215MayRequirePreservationExpense true = true := rfl
example : article2215MayChangeConditionOfCommonProperty false = false := rfl

example : article2216DefaultVotingRule .ordinary = .majorityOfPartnersVotesWithoutWeightingByValue :=
  rfl
example : article2216DefaultVotingRule .amendsPartnershipContract = .unanimity := rfl
example : article2216PartnerMayParticipateDespiteContraryClause = true := rfl

example : article2217BarsPartnerFromDisposingCommonProperty false = true := rfl
example : article2217BarsPartnerFromDisposingCommonProperty true = false := rfl

example : article2218PartnerKeepsInformationAndInspectionRight = true := rfl
example : article2218ExerciseComplies false false = true := rfl
example : article2218ExerciseComplies true false = false := rfl
example : article2218ExerciseComplies false true = false := rfl

end QuebecLaw.Obligations
