import QuebecLaw.Family.FamilyPatrimony

namespace QuebecLaw.Family

example : article414_marriageEstablishesFamilyPatrimony True True := fun _ => trivial

example : ¬ article415_included .registeredPensionEarnings True True False True False :=
  fun inclusion => inclusion.2.2 trivial

example : article415_included .retirementBenefits True True False True False :=
  ⟨id, trivial, trivial, And.right⟩

example : ¬ article415_included .residenceOrUseRight True False True False False :=
  fun inclusion => inclusion.1 trivial

example : article416_partitionParties .dissolutionByDeath = .survivorAndHeirs := rfl

example : article416_equalPartition 80 40 40 := ⟨rfl, rfl⟩

example : ¬ article416_subsequentPartitionAllowed True False := fun allowed => allowed trivial

example : article417_netValue 100 20 = 80 := rfl

example : article418_appreciationDeduction 100 40 50 20 :=
  ⟨by decide, by decide, rfl⟩

example : ¬ article419_otherPropertyTransferAllowed True False := fun allowed => allowed.2

example : ¬ article420_installmentOrderGround True False := fun ground => ground.2

example : article421_compensatoryPaymentGround True True False True False False True True :=
  ⟨trivial, trivial, Or.inr ⟨trivial, trivial, trivial⟩⟩

example : article422_courtMayGrantInjusticeRelief True True .noPartitionOfRegisteredPensionEarnings :=
  ⟨trivial, trivial⟩

example : article423_renunciationRouteQualified False True .part .recordedJudicialDeclaration :=
  trivial

example : article423_renouncingSpouseDeemedToAccept False := id

example : article424_renunciationAnnulmentGround True True False := ⟨trivial, Or.inl trivial⟩

example : ¬ article425_administratorPartitionsUnderPlanAct True False :=
  fun prerequisites => prerequisites.2

example : article426_partitionRules false = .courtDetermined := rfl

example : article426_benefitPartitionWithinLimits 100 50 True := ⟨by decide, trivial⟩

example : ¬ article426_benefitPartitionWithinLimits 100 51 True :=
  fun limits => (by decide : ¬ 2 * 51 ≤ 100) limits.1

end QuebecLaw.Family
