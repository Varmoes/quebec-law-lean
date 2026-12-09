import QuebecLaw.Successions.LegaciesAndTheirEffects

namespace QuebecLaw.Successions

example : article736PropertyDevolvesIntestate false = true := rfl
example : article737LegacyClassification .universal (some .particularTitle) = .particularTitle :=
  rfl
example : article738HeirAtOpening .generalTitle true = true := rfl
example : article738HeirAtOpening .particularTitle true = false := rfl
example : article739ParticularLegateeSeisin true .eventGivingEffectToLegacy =
    some .eventGivingEffectToLegacy := rfl
example : article739DebtLiabilityCeiling 40 130 60 = 40 := rfl
example : article739DebtLiabilityCeiling 40 100 110 = 0 := rfl
example : article740ParticularLegateeCanReceive true true = false := rfl
example : article740ParticularLegateeMayApply .colegateeByParticularTitle = true := rfl
example : article741RulesApplicableToParticularLegatee =
    [.deliberation, .exerciseOfOption, .effectsOfOption] := rfl
example : article742RuleApplies (.petitionOfInheritance true) = true := rfl
example : article742_1DeemedFirstDegreeDescendant true false
    .relativeOfPersonWhoCommittedAssault = true := rfl
example : article742_1DeemedFirstDegreeDescendant true true .personWhoCommittedAssault =
    false := rfl
example : article742_1RecognizingJudgmentMayProveAssault true = true := rfl
example : article742_2CourtMayOrderAnalysis true false = false := rfl
example : article742_2ConditionsCompliant ⟨true, true, true, true, false⟩ = false := rfl
example : article742_2CourtMayDrawNegativePresumption true true = true := rfl
example : article743FruitAndRevenueAccrualStart false = .provisionTakesEffect := rfl
example : article744DeliveryCompliant true false = false := rfl
example : article744AttachedSecurityRightDelivered true false = true := rfl
example : article745PresumedIncluded true true false = false := rfl
example : article746OperationPresumedIncluded true true = true := rfl
example : article747TermRightAcquiredAtDeath true = true := rfl
example : article747RightTransmissible (.term false) = false := rfl
example : article747RightTransmissible (.condition true) = false := rfl
example : article747RightTransmissible (.condition false) = true := rfl

end QuebecLaw.Successions
