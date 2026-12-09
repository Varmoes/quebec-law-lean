import QuebecLaw.PreliminaryProvisions

open QuebecLaw.PreliminaryProvisions

example : civilCodeLaysDownJusCommune ⟨false, true, false⟩ = true := rfl
example : civilCodeLaysDownJusCommune ⟨false, false, false⟩ = false := rfl
example : procedureCodeGoverns (.privateDisputePreventionOrResolution true) = false := rfl
example : procedureCodeGoverns (.privateDisputePreventionOrResolution false) = true := rfl
example : procedureCodeGoverns .judicialSale = true := rfl
example : procedureCodeMaySupplementSilence true true false = false := rfl
example : procedureCodeMaySupplementSilence true true true = true := rfl
