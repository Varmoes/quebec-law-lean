import QuebecLaw.LabourStandards.PenalRecordsAndObstruction

open QuebecLaw.LabourStandards

example : section139RecordFine true true true .failsNeglectsOrRefusesToKeep =
    some ⟨1000, 10000⟩ := rfl
example : section139RecordFine true false true .destroysAltersOrFalsifies = none := rfl
example : section140Fine (.otherContravention true) true = none := rfl
example : section140Fine .partyToBelowStandardAgreement false = some ⟨2000, 20000⟩ := rfl
example : section140_1Fine .harassmentSections81_19To81_20_1 true true =
    some ⟨1000, 25000⟩ := rfl
example : section140_1Fine .other true false = none := rfl
