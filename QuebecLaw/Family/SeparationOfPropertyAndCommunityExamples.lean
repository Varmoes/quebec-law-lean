import QuebecLaw.Family.SeparationOfPropertyAndCommunity

namespace QuebecLaw.Family

example : article485ConventionalSeparationEstablished true = true := rfl
example : article486SeparationRegimeAllocatesPower true false .disposal = false := rfl
example : article486SeparationRegimeAllocatesPower true true .administration = true := rfl
example : article487OwnershipPresumption false false = .undividedCoOwnershipOneHalfEach := rfl
example : article487OwnershipPresumption false true =
    .noPresumptionEstablishedUnderThisArticle := rfl
example : article488SpouseMaySeekJudicialSeparation true false true = true := rfl
example : article488SpouseMaySeekJudicialSeparation false true true = false := rfl
example : article489JudicialSeparationEffect true (10 : Nat) none =
    some (.regimeDissolvedConventionalSeparationApplies 10) := rfl
example : article489JudicialSeparationEffect true (10 : Nat) (some 5) =
    some (.regimeDissolvedConventionalSeparationApplies 5) := rfl
example : article489JudicialSeparationEffect false (10 : Nat) none = none := rfl
example : article490CreditorActionPermitted true true .seekSeparation = false := rfl
example : article490CreditorActionPermitted true false .interveneInAction = true := rfl
example : article490CreditorActionPermitted false true .challengeForFraudOnRights = true := rfl
example : article491SurvivorshipBarApplies true false = true := rfl
example : article491SurvivorshipBarApplies true true = false := rfl
example : article492AdaptedAcquestsRulesSupplementAgreement true false = false := rfl
example : article492AdaptedAcquestsRulesSupplementAgreement true true = true := rfl
example : article492MayInvokeAcquestsDissolutionOrLiquidationRule true false .liquidation =
    false := rfl
example : article492MayInvokeAcquestsDissolutionOrLiquidationRule true true .dissolution =
    true := rfl

end QuebecLaw.Family
