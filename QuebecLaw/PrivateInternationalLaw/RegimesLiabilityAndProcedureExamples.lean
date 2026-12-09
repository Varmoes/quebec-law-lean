import QuebecLaw.PrivateInternationalLaw.RegimesLiabilityAndProcedure

namespace QuebecLaw.PrivateInternationalLaw

example : article3122ConventionalRegimeLaw "act law" = "act law" := rfl

example : article3123RegimeLaw (.common "domicile") (some "residence") (some "nationality")
    "solemnization" = "domicile" := rfl

example : article3123RegimeLaw .different (some "first residence") (some "nationality")
    "solemnization" = "first residence" := rfl

example : article3123RegimeLaw .different none (some "nationality") "solemnization" =
    "nationality" := rfl

example : article3123RegimeLaw .different none none "solemnization" = "solemnization" := rfl

example : article3124AgreedChangeValidityLaw (.common "domicile") (some "residence") "regime" =
    "domicile" := rfl

example : article3124AgreedChangeValidityLaw .different (some "current residence") "regime" =
    "current residence" := rfl

example : article3124AgreedChangeValidityLaw .different none "regime" = "regime" := rfl

example : article3125ObligationLaw .unjustEnrichment "event" = "event" := rfl

example : article3126ReparationLaw "act" (some "injury") (some "common") = "common" := rfl
example : article3126ReparationLaw "act" (some "injury") none = "injury" := rfl
example : article3126ReparationLaw "act" none none = "act" := rfl

example : article3127ContractualNonperformanceLaw "contract" = "contract" := rfl

example : article3128ManufacturerLiabilityLaw .manufacturerConnection (some "establishment")
    "residence" "acquisition" = "establishment" := rfl

example : article3128ManufacturerLiabilityLaw .manufacturerConnection none
    "residence" "acquisition" = "residence" := rfl

example : article3128ManufacturerLiabilityLaw .placeOfAcquisition (some "establishment")
    "residence" "acquisition" = "acquisition" := rfl

example : article3129CivilCodeRulesMandatory .exposureToRawMaterial true = true := rfl
example : article3129CivilCodeRulesMandatory .useOfRawMaterial true = true := rfl
example : article3129CivilCodeRulesMandatory .useOfRawMaterial false = false := rfl
example : article3129CivilCodeRulesMandatory .other true = false := rfl

example : article3130EvidenceRuleSource "merits" "forum" true = "forum" := rfl
example : article3130EvidenceRuleSource "merits" "forum" false = "merits" := rfl

example : article3131PrescriptionLaw "merits" = "merits" := rfl
example : article3132ProcedureLaw "forum" = "forum" := rfl

example : article3133ArbitrationProcedure (Rules := String) "seat" none =
    .stateLaw "seat" := rfl

example : article3133ArbitrationProcedure (Rules := String) "seat" (some (.stateLaw "other")) =
    .stateLaw "other" := rfl

example : article3133ArbitrationProcedure "seat" (some (.institutionalRules "rules")) =
    .institutionalRules "rules" := rfl

example : article3133ArbitrationProcedure "seat" (some (.specialRules "rules")) =
    .specialRules "rules" := rfl

end QuebecLaw.PrivateInternationalLaw
