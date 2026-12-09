import QuebecLaw.Property.FoundationAndTrustCreation

open QuebecLaw.Property

example : article1256FoundationRequirementsMet true true true false = false := rfl
example : FoundationPatrimony.autonomousUnderSocialTrustRules ≠
    .legalPersonUnderRulesOfItsKind := by decide
example : article1258FoundationEstablished (some .will) false = false := rfl
example : article1259DefaultPreservationRequirementsMet false true true false true = true := rfl
example : article1259DefaultPreservationRequirementsMet false false true true false = false := rfl
example : article1260TrustRequirementsMet true true false = false := rfl
example : article1261TrustPatrimonyStatus.trusteeHasRealRight = false := rfl
example : article1262CreationRouteAllowed (.judgment true) = true := rfl
example : article1263SecurityTrustOpposable .immovable true false = false := rfl
example : article1263HypothecaryExerciseRulesApply true true = true := rfl
example : article1264TrustEffectStart true true = some .dayOfDeath := rfl
example : article1264TrustEffectStart false true = some .trusteeAcceptance := rfl
example : article1264TrustEffectStart true false = none := rfl
example : (article1265AcceptanceEffects true).beneficiaryRightIsCertain = true := rfl
