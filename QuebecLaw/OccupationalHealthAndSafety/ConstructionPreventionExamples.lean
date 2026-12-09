import QuebecLaw.OccupationalHealthAndSafety.ConstructionPrevention

namespace QuebecLaw.OccupationalHealthAndSafety.ConstructionPrevention

example : commissionDecisionImmediatelyEffective true = true := by decide
example : tribunalChallengeReceivesPriority true = true := by decide
example : tribunalChallengeAvailable true true 10 = true := by decide
example : tribunalChallengeAvailable true true 11 = false := by decide
example : constructionWorker false true false = false := by decide
example : constructionWorker false true true = true := by decide
example : siteRequirements 9 = ⟨false, false, false⟩ := by decide
example : siteRequirements 10 = ⟨true, false, false⟩ := by decide
example : siteRequirements 19 = ⟨true, false, false⟩ := by decide
example : siteRequirements 20 = ⟨true, true, true⟩ := by decide
example : ProgramCopyRecipient.jointSectorConstructionAssociation ∈ requiredSiteProgramCopies :=
  by decide
example : 6 ∉ requiredSection59Paragraphs := by decide
example : 7 ∈ requiredSection59Paragraphs := by decide
example : committeeSeats true false true 2 3 = ⟨0, 0, 2, 1, 3⟩ := by decide
example : committeeSeats false false true 2 3 = ⟨0, 1, 2, 1, 3⟩ := by decide

end QuebecLaw.OccupationalHealthAndSafety.ConstructionPrevention
