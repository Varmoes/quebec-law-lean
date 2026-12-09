import QuebecLaw.Obligations.CivilLiabilityAndDefenses

namespace QuebecLaw.Obligations

example : article1461CustodyProtectionException none = false := rfl
example : article1461CustodyProtectionException (some .ordinary) = false := rfl
example : article1461CustodyProtectionException (some .gross) = true := rfl
example : article1461CustodyProtectionException (some .intentional) = true := rfl
example : article1462NecessaryFaultConditionMet false = false := rfl

example : article1463PrincipalEffect true true (some .bodily) =
    .reparationWithRecourseAgainstSubordinate := rfl
example : article1463PrincipalEffect true false (some .bodily) =
    .requirementsNotEstablished := rfl
example : article1464CircumstanceAloneDoesNotDisplaceDuties true .unauthorizedAct = true := rfl
example : article1464CircumstanceAloneDoesNotDisplaceDuties true .actedAsPeaceOfficer = true := rfl
example : article1464CircumstanceAloneDoesNotDisplaceDuties false .illegalAct = false := rfl

example : article1465CustodianMustMakeReparation true (some .material) false = true := rfl
example : article1465CustodianMustMakeReparation true (some .material) true = false := rfl
example : article1465CustodianMustMakeReparation true none false = false := rfl

example : article1466AnimalLiability (some .bodily) true = ⟨true, true⟩ := rfl
example : article1466AnimalLiability (some .bodily) false = ⟨true, false⟩ := rfl
example : article1466AnimalLiability none true = ⟨false, false⟩ := rfl

example : article1467OwnerMustMakeReparation true .partialRuin .lackOfRepair (some .material) =
    true := rfl
example : article1467OwnerMustMakeReparation true .total .constructionDefect (some .bodily) =
    true := rfl
example : article1467OwnerMustMakeReparation true .total .other (some .material) =
    false := rfl

example : article1468MustMakeReparation .manufacturer (some .bodily) = true := rfl
example : article1468MustMakeReparation .distributesUnderOwnNameOrAsOwn (some .material) =
    true := rfl
example : article1468MustMakeReparation .supplier (some .bodily) = true := rfl
example : article1468MustMakeReparation .other (some .bodily) = false := rfl
example : article1469HasSafetyDefect false = true := rfl
example : article1469HasSafetyDefect true = false := rfl

example : article1470SuperiorForceDefense ⟨true, true⟩ true false = true := rfl
example : article1470SuperiorForceDefense ⟨true, false⟩ true false = false := rfl
example : article1470SuperiorForceDefense ⟨true, true⟩ true true = false := rfl
example : article1470SuperiorForceDefense ⟨true, true⟩ false false = false := rfl

example : article1471Exempt .comesToAssistanceOfAnother (some .ordinary) = true := rfl
example : article1471Exempt .comesToAssistanceOfAnother (some .gross) = false := rfl
example : article1471Exempt (.gratuitousDispositionForAnother true) (some .intentional) =
    false := rfl
example : article1471Exempt (.gratuitousDispositionForAnother false) none = false := rfl
example : article1471Exempt (.gratuitousDispositionForAnother true) none = true := rfl

example : article1472TradeSecretDefense true true = true := rfl
example : article1472TradeSecretDefense true false = false := rfl

end QuebecLaw.Obligations
