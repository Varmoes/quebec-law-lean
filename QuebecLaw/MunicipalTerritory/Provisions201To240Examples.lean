import QuebecLaw.MunicipalTerritory.Provisions201To240

namespace QuebecLaw.MunicipalTerritory.Provisions201To240

example : annexationBylawCommencementDay 10 (some 15) = 15 := rfl
example : assessmentRollAdjustmentEquation 100 50 60 120 := ⟨by decide, rfl⟩
example : ¬ assessmentRollAdjustmentEquation 100 0 60 120 := fun h =>
  (by decide : ¬ 0 < 0) h.1
example : totalAnnexationAssistanceFloorComplies True True 120 [50, 70] :=
  fun _ => by decide
example : certificationRepresentativenessVoteRequired 4 10 := ⟨by decide, by decide⟩
example : ¬ bargainingAgreementFirefighterUnitComplies True False := fun h => h trivial
example : predecessorCollectiveAgreementExpiryDay 50 40 = 40 := rfl

end QuebecLaw.MunicipalTerritory.Provisions201To240
