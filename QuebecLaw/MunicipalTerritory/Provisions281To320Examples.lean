import QuebecLaw.MunicipalTerritory.Provisions281To320

namespace QuebecLaw.MunicipalTerritory.Provisions281To320

example : ¬ territorialActRetainsEffect True True True := fun h => h.2.2 trivial
example : boundaryChangeRCMApprovalPresumed True True False := ⟨trivial, trivial, id⟩
example : ¬ ministerMayGrantWaterBoundaryOrder True False := fun h => h.2
example : waterBoundaryEffectiveDate 20260101 none = 20260101 := rfl
example : waterBoundaryEffectiveDate 20260101 (some 20260201) = 20260201 := rfl
example : legislativeAuthorityObjectionTimely True 30 := ⟨trivial, by decide⟩
example : ¬ legislativeAuthorityObjectionTimely True 31 := fun h => (by decide : ¬ 31 ≤ 30) h.2
example : ¬ legislativeAuthorityAndNameApplicationsCompatible True False False False :=
  fun h => h.1 trivial
example : ¬ legislativeAuthorityAndNameApplicationsCompatible False True False False :=
  fun h => h.2 trivial
example : ¬ rcmTitleTerritoryCovered True False True := fun h => h.2.2 trivial
example : ¬ rcmNameApprovalPresumed True True True := fun h => h.2.2 trivial
example : rcmNamePackageToMinisterComplete True False True := ⟨trivial, .inr trivial⟩
example : ¬ rcmNameHearingReportTransmissionComplete True True False := fun h => h.2.2

end QuebecLaw.MunicipalTerritory.Provisions281To320
