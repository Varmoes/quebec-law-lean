import QuebecLaw.OccupationalHealthAndSafety.BuildingStandardsAndCommissionAdministration

namespace QuebecLaw.OccupationalHealthAndSafety

example : section176_0_0_1CommissionMayRegulate true false true = true := rfl
example : section176_0_0_1CommissionMayRegulate false true true = false := rfl
example : section176_0_0_2CommissionMayAuthorize true true true
    (.designMethodMaterialOrEquipment true false) = false := rfl
example : section176_0_0_2CommissionMayAuthorize true true true (.differentMeasures true) = true := rfl
example : section176_0_0_2CommissionMayAuthorize true true false (.differentMeasures true) = false := rfl
example : section176_0_0_3ChallengeAvailable
    .commissionReviewUnderA_3_001Sections358_1Through358_5 true 30 = true := rfl
example : section176_0_0_3ChallengeAvailable .directAdministrativeLabourTribunalContest true 31 =
    false := rfl
example : section176_0_0_4TribunalContestAvailable true 30 = true := rfl
example : section176_0_0_4TribunalContestAvailable false 15 = false := rfl
example : section176_0_1DoesNotApplyToCommission .financialAdministrationAct = true := rfl
example : section176_0_1DoesNotApplyToCommission (.firstParagraphOfC_7_01Section9 false) = false :=
  rfl
example : section176_0_2PublicAdministrationActProvisionApplies 30 none false = true := rfl
example : section176_0_2PublicAdministrationActProvisionApplies 32 (some 1) false = true := rfl
example : section176_0_2PublicAdministrationActProvisionApplies 40 none false = true := rfl
example : section176_0_2PublicAdministrationActProvisionApplies 40 (some 1) false = false := rfl
example : section176_0_2PublicAdministrationActProvisionApplies 78 none false = false := rfl
example : section176_0_2PublicAdministrationActProvisionApplies 78 none true = true := rfl

end QuebecLaw.OccupationalHealthAndSafety
