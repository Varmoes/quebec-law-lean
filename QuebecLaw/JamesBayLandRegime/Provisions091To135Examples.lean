import QuebecLaw.JamesBayLandRegime.Provisions091To135

namespace QuebecLaw.JamesBayLandRegime.Provisions091To135

example : ¬ mayCancelSoapstonePermit True True False := fun h => h.2.2

example : categoryIIAccessRight True False True := ⟨trivial, .inr trivial⟩

example : ¬ requiresCategoryIIAuthorization True False := fun h => h.2

example : ¬ categoryIIIStateLand True True True := fun h => h.2.2 trivial

example : transferDisusedNaskapiEnclave True True := ⟨trivial, trivial⟩

example : riverLevelWithinStatutoryLimit True True := .inr trivial

example : soapstoneAdaptation false = ("191.62", "191.68") := rfl

example : ¬ northernTitleApplies True False True False := fun h => h.2.1 trivial

example : categoryIEntitlementTenthsKmSquared = 81517 := rfl

example : ¬ temporaryDeedStillInForce True True := fun h => h.2 trivial

example : ¬ categoryISaleOrCessionAllowed False := id

example : ¬ categoryISeizable := id

example : categoryIBelowFloorAllowed False True False False := .inr (.inl trivial)

example : ¬ categoryICommunityServiceAllocation True True True := fun h => h.2.2 trivial

example : ¬ expropriationActApplies True True := fun h => h.2 trivial

example : ¬ transmissionPlacementRule False True := fun h => h.1

example : fullTakingCompensationChoice True True := ⟨trivial, trivial⟩

end QuebecLaw.JamesBayLandRegime.Provisions091To135
