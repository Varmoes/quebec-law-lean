import QuebecLaw.ConstructionLabour.ConstructionFinalProvisions

namespace QuebecLaw.ConstructionLabour

example : section124GeneralExclusionApplies .labourCode true true = false := rfl
example : section124GeneralExclusionApplies .collectiveAgreementDecrees true false = true := rfl
example : section124TribunalProvisionApplies .regulationUnderEitherAct true true = true := rfl
example : section125LabourCodeApplies .gentilly true false = false := rfl
example : section126_0_1MeasuresProcessComplies false true true = false := rfl
example : section126_0_2FeeWindowApplies 19950225 none = false := by decide
example : section126_0_2FeeWindowApplies 19950226 none = true := by decide
example : section126_0_2FeeWindowApplies 19950301 (some 19950301) = false := by decide
example : section126_0_2FeesInMills 8 true true true = (600, 600) := rfl
example : section126_0_2FeesInMills 8 true true false = (0, 0) := rfl
example : section126_0_4MinisterMayDelegate .special .designatedPerson true = true := rfl

end QuebecLaw.ConstructionLabour
