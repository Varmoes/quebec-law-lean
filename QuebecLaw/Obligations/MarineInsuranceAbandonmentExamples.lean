import QuebecLaw.Obligations.MarineInsuranceAbandonment

namespace QuebecLaw.Obligations

example : article2587OrdinaryNoticeRequired true false = true := rfl
example : article2587OrdinaryNoticeRequired true true = false := rfl
example : article2587LimitedToPartialLossAction true false = true := rfl
example : article2587LimitedToPartialLossAction false false = false := rfl
example : article2587LimitedToPartialLossAction true true = false := rfl

example : article2588NoticeMeetsIntentRequirement true = true := rfl
example : article2588NoticeMeetsIntentRequirement false = false := rfl
example : Article2589LossInformation.reliable.timingRule =
    .diligentNoticeAfterReliableInformation := rfl
example : Article2589LossInformation.doubtful.timingRule = .reasonableTimeToInvestigate := rfl
example : article2590NoticeExcused true = true := rfl
example : article2591InsurerMustNotifyReinsurer = false := rfl

example : Article2592InsurerResponse.acceptsExpressly.isAcceptance = true := rfl
example : Article2592InsurerResponse.conductImpliesAcceptance.isAcceptance = true := rfl
example : Article2592InsurerResponse.mereSilence.isAcceptance = false := rfl
example : Article2592InsurerResponse.refuses.isAcceptance = false := rfl
example : article2592NoticeExcusedByWaiver true = true := rfl

example : article2593AcceptanceEffects true = ⟨true, true, true⟩ := rfl
example : article2593AcceptanceEffects false = ⟨false, false, false⟩ := rfl

example : article2594AcceptedAbandonmentEffect true = .insurerAcquiresRemainingInterestAndIncidentsFromLoss :=
  rfl
example : article2594AcceptedAbandonmentEffect false = .noTransferUnderThisArticle := rfl
example : article2594NetPostLossFreight 900 250 = 650 := by decide
example : article2594NetPostLossFreight 250 900 = 0 := by decide
example : article2594ReasonableCarriageRemunerationApplies true true = true := rfl
example : article2594ReasonableCarriageRemunerationApplies true false = false := rfl

example : article2595RightsPreservedDespiteRefusal true true = true := rfl
example : article2595RightsPreservedDespiteRefusal false true = false := rfl
example : article2595ResidualInterestAndIncidentsRemainWithInsured true true = true := rfl

end QuebecLaw.Obligations
