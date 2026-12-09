import QuebecLaw.FrenchLanguage.CharterRemediesAndPenalties

namespace QuebecLaw.FrenchLanguage

example : section204_16_civilCodeActionPreserved True := trivial

example : ¬ section204_17_cessationAvailable True True True 4 :=
  fun cessation => cessation.2 ⟨trivial, trivial, by decide⟩

example : section204_17_cessationAvailable True True True 5 :=
  ⟨trivial, fun exception => (Nat.lt_irrefl _) exception.2.2⟩

example : ¬ section204_18_absoluteNullityGround True True True := fun ground => ground.2.2 trivial

example : ¬ section204_19_courtMustGrant True False := fun ground => ground.2

example : section204_20_reductionAmount 10 = 10 := rfl

example : section204_21_courtGrantsApplication True True True True :=
  ⟨trivial, trivial, Or.inl trivial⟩

example : ¬ section204_21_courtGrantsApplication True True False True :=
  fun grant => grant.2.2.elim id (fun noProof => noProof trivial)

example : section204_22_additionalOrderAvailable True True := ⟨trivial, trivial⟩

example : ¬ section204_23_authorInvocationBarred True True True :=
  fun barred => barred.2.1 trivial

example : section204_24_workerAcquiredRightsPreserved .additionalOrder204_22 True := trivial

example : ¬ section204_25_externalClausePresumedUnknown True True :=
  fun presumption => presumption.2 trivial

example : section204_26_clauseDeemedIncomprehensible True False := ⟨trivial, id⟩

example : section204_27_testimonyPermittedToEstablishNonCompliance True True := trivial

example : ¬ section204_28_ministerMaySuspendOrRevoke True True False :=
  fun authority => authority.2.2

example : ¬ section204_29_priorNoticeRequirements True 14 :=
  fun requirements => (by decide : ¬ 15 ≤ 14) requirements.2

example : ¬ section204_30_administrativeTribunalMayOrder .other := id

example : ¬ section204_31_otherGrantorWithholdingRequestGround True True False :=
  fun authority => authority.2.2

example : ¬ section204_32_coveredFailure True True True := fun failure => failure.2.2 trivial

example : section205_fineInDollars .naturalPerson = ⟨700, 7000⟩ := rfl

example : section206_fineInDollars .other = ⟨10000, 250000⟩ := rfl

example : section207_priorFindingInLookbackPeriod True False True :=
  Or.inr ⟨trivial, trivial⟩

example : ¬ section207_crossProvisionEnhancementGround True True True 700 2000 :=
  fun ground => (by decide : ¬ 2000 ≤ 700) ground.2.2.2

example : section207_adjustedFineRange (section206_fineInDollars .other)
    (section207_tierAfterQualifyingPriorOffence true) = ⟨30000, 750000⟩ := rfl

end QuebecLaw.FrenchLanguage
