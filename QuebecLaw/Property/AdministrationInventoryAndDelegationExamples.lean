import QuebecLaw.Property.AdministrationInventoryAndDelegation

namespace QuebecLaw.Property

example : article1321_soloExerciseExceedsPowers True True := ⟨trivial, trivial⟩

example : article1322_liabilityBearer true = .trust := rfl

example : ¬ article1322_thirdPersonLiabilityLimit True True 8 9 :=
  fun claim => (by decide : ¬ 9 ≤ 8) claim.2.2

example : ¬ article1323_apparentAdministrationLiability True True False :=
  fun liability => liability.2.2

example : ¬ article1324_maySeekExemption False True := fun application => application.1

example : ¬ article1325_courtApplicationRequirements True True True True True :=
  fun requirements => requirements.2.2.2 trivial trivial

example : ¬ article1326_inventoryContentsSatisfied
    ⟨True, True, True, True, False, True, True, True, True⟩ :=
  fun contents => contents.2.2.2.1 trivial

example : ¬ article1327_inventoryFormSatisfied True False True .privateWriting :=
  fun form => form.2.1

example : ¬ article1328_personalEffectEnumerationRequired True 10000 .jewelry :=
  fun requirement => Nat.lt_irrefl _ requirement.2

example : article1328_personalEffectEnumerationRequired True 10001 .jewelry :=
  ⟨trivial, by decide⟩

example : ¬ article1329_goodConditionPresumedAtInventoryDate True True :=
  fun presumption => presumption.2 trivial

example : ¬ article1330_inventoryFilingRequired True False True False :=
  fun filing => (filing trivial).elim id And.right

example : ¬ article1331_performanceInsuranceAtBeneficiaryOrTrustExpense False := id

example : ¬ article1332_mayActByDefaultMajority True True True :=
  fun majority => majority.2.2 trivial

example : article1333_mayActWhileBlocked True False .conservatory := trivial

example : ¬ article1333_mayActWhileBlocked True False .requiresImmediateAction := fun mayAct => mayAct.2

example : ¬ article1334_jointAdministratorsSolidarilyLiable True True True :=
  fun liable => liable.2 ⟨trivial, trivial⟩

example : ¬ article1335_timelyDissentReleasesFromDecisionLiability True False :=
  fun release => release.2

example : ¬ article1336_absentAdministratorPresumedToApprove True True :=
  fun presumption => presumption.2 trivial

example : ¬ article1337_delegationScopePermitted False .discretionaryPower := id

example : article1338_beneficiaryMayRepudiate True True False True :=
  ⟨trivial, trivial, Or.inr trivial⟩

end QuebecLaw.Property
