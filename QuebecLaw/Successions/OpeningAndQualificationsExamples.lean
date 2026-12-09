import QuebecLaw.Successions.OpeningAndQualifications

namespace QuebecLaw.Successions

example : article613OpeningPlace true "last domicile" = some "last domicile" := rfl
example : article613DevolutionBasis .giftMortisCausa = .accordingToTestamentaryProvision := rfl
example : article614SinglePatrimony [1, 2] = [[1, 2]] := rfl
example : article615LettersOfVerificationAvailable true false true = true := rfl
example : article616SuccessionTreatment true true false = .noSimultaneityRuleEstablished := rfl
example : article617MayInherit (.conceivedButUnbornAtOpening true false) = false := rfl
example : article617MayInherit (.substitutionOrTrust true) = true := rfl
example : article618MayReceiveByWill (.trustee false true) = true := rfl
example : article619HeirFromOpening .universalLegatee true = true := rfl
example : article619HeirFromOpening .legateeByParticularTitle true = false := rfl
example : article620AutomaticGroundMet (.deprivedOfParentalAuthority true false) = false := rfl
example : article621JudicialGroundMet .concealedAlteredOrDestroyedWillInBadFaith = true := rfl
example : article622UnworthinessPrecluded true false true = true := rfl
example : article623SuccessorMayApply true true true = false := rfl
example : article624GoodFaithSpouseInherits true true true = true := rfl

end QuebecLaw.Successions
