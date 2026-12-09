import QuebecLaw.Successions.AscendantsAndCollaterals

namespace QuebecLaw.Successions

example : article671_survivingSpouseShares true false false false = some ⟨6, 0, 0⟩ := rfl

example : article672_spouseAndPrivilegedAscendantsShares true false true = some ⟨4, 2, 0⟩ := rfl

example : article673_spouseAndPrivilegedCollateralsShares true false true true = none := rfl

example : article674_privilegedClassSharesWithoutSpouse false false true true = some ⟨0, 3, 3⟩ := rfl

example : article674_privilegedClassSharesWithoutSpouse false false false true = some ⟨0, 0, 6⟩ := rfl

example : article675_eligibleAscendantShare True 1 60 60 := ⟨trivial, by decide, rfl⟩

example : article676_partakesInLine .fullyRelated .secondParent := trivial

example : ¬ article676_partakesInLine (.halfRelated .firstParent) .secondParent := by
  intro sameLine
  cases sameLine

example : article676_distributionMode false true = .singleLine := rfl

example : ¬ article677_ordinaryClassesMayBeCalled False False False True :=
  fun called => called.2.2.2 trivial

example : article678_ordinaryClassShares true false = some ⟨2, 0⟩ := rfl

example : article679_shareByHeads True 3 60 20 := ⟨trivial, by decide, rfl⟩

example : article680_secondDegreeAscendantTakesLineShare True 60 60 := ⟨trivial, rfl⟩

example : ¬ article680_ordinaryCollateralMayTake False (fun _ => True) id (3 : Nat) :=
  fun mayTake => (by decide : ¬ 3 ≤ 2) (mayTake.2.2 2 trivial)

end QuebecLaw.Successions
