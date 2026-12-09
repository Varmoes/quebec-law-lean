import QuebecLaw.Successions.SeisinAndOption

namespace QuebecLaw.Successions

example : article625PatrimonySeisinTriggered (some .eventGivingEffectToLegacy) = true := rfl
example : article625HeirLiabilityLimit 200 false = some 200 := rfl
example : article625HeirLiabilityLimit 200 true = none := rfl
example : article625HeirMayDemandPaymentFromSuccession true = true := rfl
example : article625HeirSeizedOfPersonalityRightsAction true = true := rfl
example : article626MaySeekRecognition true .dayClaimantsRightArose true = true := rfl
example : article626MaySeekRecognition true .openingOfSuccession false = false := rfl
example : article627ApparentHeirMustRestoreReceipt true true = true := rfl
example : article628DeemedApparentHeirInBadFaith true false = false := rfl
example : article629TrueHeirsMustReimburse true false = false := rfl
example : article630NumberOfIndivisibleOptions 2 = 2 := rfl
example : article630WholeCallingChoicePermitted true false .accept = false := rfl
example : article631PrematureActBarred true .makeStipulationConcerningSuccession = true := rfl
example : article632DeliberationDeadline 180 none = 180 := rfl
example : article632DeliberationDeadline 180 (some 150) = 180 := rfl
example : article632DeliberationDeadline 180 (some 220) = 220 := rfl
example : article632JudgmentAgainstSuccessorAsHeirBarred true true = false := rfl
example : article633CourtMayCompelElection true = true := rfl
example : article633PresumedOption true true false none = .acceptance := rfl
example : article633PresumedOption false true false none = .noneUnderThisArticle := rfl
example : article633PresumedOption true false false none = .noneUnderThisArticle := rfl
example : article633PresumedOption true true true none = .renunciation := rfl
example : article633PresumedOption true true true (some .accept) =
    .noneUnderThisArticle := rfl
example : article634SuccessionBearsLawfulExpenses true false = false := rfl

end QuebecLaw.Successions
