import QuebecLaw.NorthernVillages.Provisions181To216

namespace QuebecLaw.NorthernVillages.Provisions181To216

example : outboundDelegationAllowed True True False True False :=
  ⟨trivial, trivial, id, .inl trivial⟩

example : ¬ outboundDelegationAllowed True True True True True :=
  fun h => h.2.2.1 trivial

example : ¬ onwardRegionalDelegationAllowed True True False := fun h => h.2.2

example : noticeOfExpropriationPetitionCompliant True True True := ⟨trivial, trivial, trivial⟩

example : ¬ unclaimedMovableAuctionAllowed True False True True True := fun h => h.2.1

example : waterTariffPayableAfterNotice True True True := ⟨trivial, trivial, trivial⟩

example : ¬ waterSupplyDiscontinuanceAllowed True True True False := fun h => h.2

example : ¬ supplyShortfallExcusesWaterCompensation := id

example : ¬ regieMayExtendElectricityContract True False True True := fun h => h.2.1

example : ¬ lightingOrMeterCompensationBylaw False True := fun h => h.1

example : mayRefuseMunicipallySuppliedLight True True True := ⟨trivial, trivial, trivial⟩

example : ¬ additionalHydroJurisdictionUnderLightingSubdivision := id

example : ¬ streetClosureBylawGate True True False := fun h => h.2 trivial

example : municipalBadConditionLiability True True True := ⟨trivial, trivial, trivial⟩

end QuebecLaw.NorthernVillages.Provisions181To216
