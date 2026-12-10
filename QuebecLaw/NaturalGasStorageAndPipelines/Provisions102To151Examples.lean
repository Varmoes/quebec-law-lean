import QuebecLaw.NaturalGasStorageAndPipelines.Provisions102To151

namespace QuebecLaw.NaturalGasStorageAndPipelines.Provisions102To151

example : storageWellClosureDeclarationRegisteredTimely 30 True True :=
  ⟨True.intro, by decide, True.intro⟩

example : ¬ storageClosureWorkExtensionDurationComplies 7 True True True :=
  fun facts => (by decide : ¬ (7 ≤ 6)) (facts.2.2.1 True.intro)

example : storageClosureWorkExtensionDurationComplies 12 False True True :=
  ⟨True.intro, True.intro, False.elim, fun _ => by decide⟩

example : ¬ pipelineAuthorizationGrantPrerequisitesMet True True False True :=
  fun facts => facts.2.2.2

example : ¬ storagePipelineStrictReparationClaimCore 100 100 True True True False True :=
  fun facts => facts.2.2.2.2 True.intro

example : ¬ storageLicenceSurveyInformationBecomesPublic 4 True True :=
  fun facts => (by decide : ¬ (5 ≤ 4)) facts.2.2

example : storagePipelineMinisterDelegationEffectiveDate 100 110 (some 110) True :=
  ⟨True.intro, rfl⟩

end QuebecLaw.NaturalGasStorageAndPipelines.Provisions102To151
