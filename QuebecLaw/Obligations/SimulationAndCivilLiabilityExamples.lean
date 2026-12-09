import QuebecLaw.Obligations.SimulationAndCivilLiability

namespace QuebecLaw.Obligations

example : article1451PrevailingContract true = some .counterLetter := rfl
example : article1451PrevailingContract false = none := rfl

example : article1452MayRelyOn .counterLetter true true = true := rfl
example : article1452MayRelyOn .apparent false true = false := rfl
example : article1452Preference .counterLetter .apparent true true true = some .apparent := rfl
example : article1452Preference .counterLetter .apparent true false true = none := rfl
example : article1452Preference .counterLetter .apparent true true false = none := rfl

example : article1453RightVested .certainAndDeterminate true false = true := rfl
example : article1453RightVested .universality true false = true := rfl
example : article1453RightVested .determinedOnlyAsToKind true false = false := rfl
example : article1453RightVested .determinedOnlyAsToKind true true = true := rfl

example : article1454AcquirerVested true true = true := rfl
example : article1454AcquirerVested false true = false := rfl
example : article1454AcquirerVested true false = false := rfl

example : article1455PublicationRequirementMet true = true := rfl
example : article1455PublicationRequirementMet false = false := rfl

example : article1456RiskRule false = .deliveryDebtorBearsRisk := rfl
example : article1456RiskRule true = .propertyBookRules := rfl

example : (Article1457PersonalFaultFacts.mk true true (some .bodily)).mustMakeReparation =
    true := rfl
example : (Article1457PersonalFaultFacts.mk false true (some .moral)).mustMakeReparation =
    false := rfl
example : (Article1457PersonalFaultFacts.mk true true none).mustMakeReparation = false := rfl
example : article1457OtherSourceReparation .actOfThingInCustody (some .material) false =
    false := rfl

example : article1458Effect true (some .moral) = .reparationUnderContractualRegime := rfl
example : article1458Effect true none = .elementsNotEstablished := rfl
example : article1458Effect false (some .material) = .elementsNotEstablished := rfl

example : article1459MustMakeReparation .currentOverMinor (some .bodily) false = true := rfl
example : article1459MustMakeReparation .currentOverMinor (some .bodily) true = false := rfl
example : article1459MustMakeReparation (.deprivedOfAuthority false) (some .material) false =
    false := rfl
example : article1459MustMakeReparation (.deprivedOfAuthority true) (some .material) false =
    true := rfl

example : article1460MustMakeReparation (.ordinary false) (some .bodily) = true := rfl
example : article1460MustMakeReparation (.ordinary true) (some .bodily) = false := rfl
example : article1460MustMakeReparation (.gratuitousOrForReward false) (some .material) =
    false := rfl
example : article1460MustMakeReparation (.gratuitousOrForReward true) (some .material) =
    true := rfl
example : article1460MustMakeReparation (.gratuitousOrForReward true) none = false := rfl

end QuebecLaw.Obligations
