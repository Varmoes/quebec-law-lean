import QuebecLaw.EnvironmentQuality.JamesBayProcedureAndCollectionTransitions

open QuebecLaw.EnvironmentQuality.JamesBayProcedureAndCollectionTransitions

example : ¬ ImpactProcedure.ministerRoleSatisfied True True True False := by
  simp [ImpactProcedure.ministerRoleSatisfied]

example : ImpactProcedure.statementPresentationCompliant True True True 15 :=
  ⟨trivial, trivial, trivial, rfl⟩

example : ¬ ImpactProcedure.statementPresentationCompliant True True True 14 := by
  simp [ImpactProcedure.statementPresentationCompliant]

example : CollectionTransition.provisionPaymentCompliant 20231215 1000 300 700 True :=
  ⟨by decide, trivial, by decide, rfl⟩

example : ¬ CollectionTransition.residualRemittanceRequired True True True True True :=
  fun h => h.2.2.2.2 trivial

example : CollectionTransition.interestAccrues 31 True := ⟨trivial, by decide⟩

example : ¬ CollectionTransition.interestAccrues 30 True := by
  simp [CollectionTransition.interestAccrues]
