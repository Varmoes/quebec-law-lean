import QuebecLaw.DisclosureReprisals.MediationAndEmploymentRecourse

namespace QuebecLaw.DisclosureReprisals

example : disclosureReprisalMediationMayContinue false 30 = true := by decide
example : disclosureReprisalMediationMayContinue false 31 = false := by decide
example : disclosureReprisalMediationMayContinue true 31 = true := by decide
example : disclosureMediationEvidenceBarApplies true true true = false := by decide
example : disclosureMediatorProtectedFromCompulsion true true true true = false := by decide
example : disclosureMediationDocumentPublicAccessBarApplies true = true := by decide
example : publicProtectorMustReferEmploymentOrTrainingComplaintWithoutDelay true false true false =
    false := by decide
example : disclosureEmploymentComplaintTimely 110 10 (some 20) = true := by decide
example : disclosureEmploymentComplaintTimely 111 10 (some 20) = false := by decide
example : disclosureEmploymentComplaintTimely 30 10 (some 40) = true := by decide
example : disclosureEmploymentComplaintActorCovered false .professionalOrderOrAgent =
    false := by decide
example : disclosureReprisalPresumptionApplies false true false true = true := by decide
example : disclosureReprisalPresumptionApplies true false false false = false := by decide
example : tribunalPresidentMustDirectUrgentDisclosureRecourse true true true = true := by decide
example : disclosureTribunalAdditionalRemedyAuthorized true (.reinstatement true) =
    false := by decide
example : disclosureTribunalAdditionalRemedyAuthorized true (.psychologicalSupport true true) =
    true := by decide

end QuebecLaw.DisclosureReprisals
