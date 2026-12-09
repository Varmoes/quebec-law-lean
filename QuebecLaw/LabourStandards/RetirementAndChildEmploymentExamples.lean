import QuebecLaw.LabourStandards.RetirementAndChildEmployment

namespace QuebecLaw.LabourStandards

example : section84_1RightToRemainAtWork .commonEmployerPractice true = true := rfl
example : section84_1RightDoesNotPreventEmploymentAction true true true = false := rfl
example : section84_2ChildWorkProhibited true false true = true := rfl
example : section84_3UnderFourteenWorkComplies 13 true ⟨true, true, true, false, true⟩ =
    false := rfl
example : section84_3UnderFourteenWorkComplies 14 false ⟨false, false, false, false, false⟩ =
    true := rfl
example : section84_4WorkLimitsComply true false 7 1020 601 = false := rfl
example : section84_4WorkLimitsComply true false 7 1020 600 = true := rfl
example : section84_4WorkLimitsComply true true 8 1100 700 = true := rfl
example : section84_5WorkScheduleComplies true false = false := rfl
example : section84_6NightWorkProhibited true false true false = false := rfl
example : section84_7NightScheduleComplies false false false = false := rfl

end QuebecLaw.LabourStandards
