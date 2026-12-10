import QuebecLaw.ElectricAndGasPayment.Provisions001To027

namespace QuebecLaw.ElectricAndGasPayment.Schedules

open Provisions001To027 (Context)

/-- Under R-3, section 17, the 1975 enactment as in force on December 31, 1977
is repealed on commencement of chapter M-37, except section 26. -/
def provisionRepealedBySchedule (c : Context) (sectionNumber : Nat)
    (within1975Chapter32AsAt31December1977 chapterM37Commenced : Prop) : Prop :=
  c.applicableEditionVerified ∧ within1975Chapter32AsAt31December1977 ∧
    chapterM37Commenced ∧ sectionNumber ≠ 26

end QuebecLaw.ElectricAndGasPayment.Schedules
