import QuebecLaw.Obligations.ConsentDefects

namespace QuebecLaw.Obligations

example : (Article1401FraudFacts.mk (some .silence) true true true).vitiatesConsent =
    true := rfl
example : (Article1401FraudFacts.mk (some .concealment) false true true).vitiatesConsent =
    false := rfl
example : (Article1401FraudFacts.mk (some .affirmativeConduct) true true false).vitiatesConsent =
    false := rfl

example : (Article1402FearFacts.mk true true true).vitiatesConsent = true := rfl
example : (Article1402FearFacts.mk false true true).vitiatesConsent = false := rfl
example : (Article1402FearFacts.mk true true false).vitiatesConsent = false := rfl
example : article1403FearVitiatesConsent .abusiveExercise = true := rfl
example : article1403FearVitiatesConsent .threatOfAbusiveExercise = true := rfl
example : article1403FearVitiatesConsent .other = false := rfl
example : article1404GoodFaithProtection true true true = true := rfl
example : article1404GoodFaithProtection true true false = false := rfl

example : article1405LesionMayVitiateConsent .minor false = true := rfl
example : article1405LesionMayVitiateConsent .adultUnderTutorship false = true := rfl
example : article1405LesionMayVitiateConsent .adultUnderProtectionMandate false = true := rfl
example : article1405LesionMayVitiateConsent .other false = false := rfl
example : article1405LesionMayVitiateConsent .other true = true := rfl

example : (Article1406LesionFacts.mk .other true .provedToHaveCausedDisproportion false).assess =
    .established := rfl
example : (Article1406LesionFacts.mk .other true .evidenceUnresolved false).assess =
    .exploitationPresumed := rfl
example : (Article1406LesionFacts.mk .other true .presumptionRebutted false).assess =
    .notEstablished := rfl
example : (Article1406LesionFacts.mk .minor false .evidenceUnresolved true).assess =
    .established := rfl
example : (Article1406LesionFacts.mk .other false .evidenceUnresolved true).assess =
    .notEstablished := rfl

example : article1407PermitsRemedy .other .annulment = true := rfl
example : article1407PermitsRemedy .other .annulmentAndDamages = false := rfl
example : article1407PermitsRemedy .fraudInducedError .annulmentAndDamages = true := rfl
example : article1407PermitsRemedy .fear .maintainContractAndReduceObligationByRecoverableDamages =
    true := rfl
example : article1407PermitsRemedy .lesion .annulmentAndDamages = true := rfl

end QuebecLaw.Obligations
