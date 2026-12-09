import QuebecLaw.OccupationalHealthAndSafety.WorkerRightsAndRefusal

namespace QuebecLaw.OccupationalHealthAndSafety

example : ¬ section9_workingConditionsRight True True False := fun protection => protection.2.2

example : ¬ section10_requiredMedicalExamBenefits True True False :=
  fun benefits => (benefits trivial).2

example : section11_rightExtended .sections32To48 True := trivial

example : section12_refusalGround True False True := ⟨trivial, Or.inr trivial⟩

example : section13_refusalBarred True False := Or.inl trivial

example : ¬ section14_replacementWorkBarred True False True :=
  fun prohibition => prohibition.2.2 trivial

example : section15_notificationDuty False False True :=
  ⟨id, fun _ => trivial⟩

example : section16_reviewRepresentative false false = .workerChosenByRefusingWorker := rfl

example : section16_reviewRepresentative false true = .certifiedAssociationRepresentative := rfl

example : ¬ section17_otherWorkerMayAccept True False := fun acceptance => acceptance.2

example : ¬ section18_mayRequestInspector False True True True True True .worker :=
  fun request => request.1

example : section18_mayRequestInspector True False False False False True .employerOrAgent :=
  ⟨trivial, Or.inr (Or.inr trivial)⟩

example : ¬ section19_decisionRequirements True True False :=
  fun decision => decision.2.2

end QuebecLaw.OccupationalHealthAndSafety
