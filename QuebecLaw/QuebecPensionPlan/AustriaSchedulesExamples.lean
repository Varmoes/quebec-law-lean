import QuebecLaw.QuebecPensionPlan.AustriaSchedules

namespace QuebecLaw.QuebecPensionPlan.AustriaSchedules

example : detachmentLaw True True True 60 .quebec .quebec :=
  ⟨trivial, trivial, trivial, by decide, by decide, rfl⟩

example : ¬ detachmentLaw True True True 61 .quebec .quebec :=
  fun h => (by decide : ¬ 61 ≤ 60) h.2.2.2.2.1

example : ¬ austrianCreditsResidenceMonth True True True 15 :=
  fun h => h.2.2.1 trivial

example : quebecRecognizesAustrianYear True True True True 3 :=
  ⟨trivial, trivial, trivial, trivial, by decide⟩

example : commencementMonth 10 11 = 14 := rfl

example : ¬ reimbursementMustBePaid True True True :=
  fun h => h.2.2 trivial

end QuebecLaw.QuebecPensionPlan.AustriaSchedules
