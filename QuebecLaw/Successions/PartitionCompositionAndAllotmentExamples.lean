import QuebecLaw.Successions.PartitionCompositionAndAllotment

namespace QuebecLaw.Successions

example : ¬ article848_heirMayExcludeTransferee True True True True False :=
  fun exclusion => exclusion.2.2.2.2

example : article849_partitionScopeAllowed .partOnly := trivial

example : article850_lotCountRequirement true 4 4 5 := rfl

example : article850_lotCountRequirement false 5 4 5 := rfl

example : article851_requiredFactorsConsidered (fun _ => True) (fun _ => True) :=
  fun _ _ => trivial

example : ¬ article852_lotCompositionRequirements True True True True True True True False :=
  fun requirements => requirements.2.2.2 trivial

example : ¬ article853_amicablePartitionRequirements .drawingLots True True True False :=
  fun requirements => requirements.2.2 trivial

example : article854_mayContestBeforeDrawing True True := ⟨trivial, trivial⟩

example : article855_heirMayApplyByPreference True .share := trivial

example : article856_survivorResidencePreference True True True .parentalUnion :=
  ⟨trivial, trivial, trivial, trivial⟩

example : ¬ article857_residentHeirPreference True True True :=
  fun preference => preference.2.2 trivial

example : article858_enterprisePreference True True True := ⟨trivial, trivial, trivial⟩

example : article859_contestedAllotmentResolution .residence = .court := rfl

example : article859_contestedAllotmentResolution .other = .drawingLots := rfl

example : article860_courtMaySetPaymentAndGuaranteeTerms True True := ⟨trivial, trivial⟩

example : article861_appraisalBasis (fun time => time = 3) (· * 10) 3 = (True, 30) := by
  change (3 = 3, 30) = (True, 30)
  rw [propext (iff_true_intro rfl)]

example : ¬ article862_interestedPersonsMaySell False True := fun ground => ground.1

example : article863_courtMeasureGround True False False .stayPartitionForSpecifiedTime := trivial

example : ¬ article864_creditorMayAttendAndIntervene True False True False :=
  fun permission => permission.2.2

end QuebecLaw.Successions
