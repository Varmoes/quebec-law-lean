import QuebecLaw.GovernmentEmployeesRetirement.UnionizableEmployeeRegulation

namespace QuebecLaw.GovernmentEmployeesRetirement.UnionizableEmployeeRegulation

example : ¬ specialProvisionsAvailable True True True True 19930630 :=
  fun h => (by decide : ¬ 19930630 > 19930630) h.2.2.2.1

example : ordinaryServiceTransferPrincipal 1200 1000 = 1000 := by decide

example : equalSourceFunding True True 1000 500 500 :=
  ⟨trivial, trivial, by decide, by decide⟩

end QuebecLaw.GovernmentEmployeesRetirement.UnionizableEmployeeRegulation
