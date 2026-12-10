import QuebecLaw.QuebecPensionPlan.InternationalOther

namespace QuebecLaw.QuebecPensionPlan.InternationalOther

private def applicable : Context := ⟨fun _ => True, fun _ => True⟩

example : coveredEnactmentApplies applicable .croatia .pensionPlan :=
  ⟨trivial, trivial, by decide⟩

example : ¬ coveredEnactmentApplies applicable .ireland .hospitalInsurance :=
  fun h => (by decide : Chapter.hospitalInsurance ∉ enumeratedChapters .ireland) h.2.2

example : coveredEnactmentApplies applicable .franceFirstAmendments .prescriptionDrugInsurance :=
  ⟨trivial, trivial, by decide⟩

example : ¬ coveredEnactmentApplies applicable .finlandAmendments .prescriptionDrugInsurance :=
  fun h => (by decide : Chapter.prescriptionDrugInsurance ∉
    enumeratedChapters .finlandAmendments) h.2.2

example : ¬ applicationMannerComplies applicable .finlandAmendments .pensionPlan True False :=
  fun h => h.2.2

end QuebecLaw.QuebecPensionPlan.InternationalOther
