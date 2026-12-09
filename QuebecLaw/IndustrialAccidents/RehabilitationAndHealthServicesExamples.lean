import QuebecLaw.IndustrialAccidents.RehabilitationAndHealthServices

namespace QuebecLaw.IndustrialAccidents.RehabilitationAndHealthServices

example : multidisciplinaryCommitteePurpose .conductResearch = true := by decide
example : multidisciplinaryCommitteePurpose .reintegrateSurvivingSpouse = false := by decide
example : preventiveRehabilitationMeasureAvailable true false = false := by decide
example : permanentEmploymentSubsidyLimit 3 false = 12000 := by decide
example : permanentEmploymentSubsidyLimit 3 true = 0 := by decide
example : subsidyRecoveryAmount 4000 3500 = 500 := by decide
example : healthServiceEntitlement true (.insured true) = false := by decide
example : healthServiceEntitlement true (.physicalRehabilitation true) = true := by decide
example : immediateFirstAidParty true true = some .principalContractor := by decide
example : employerMustPayTransport true true = true := by decide
example : firstAidServiceParty false false = none := by decide
example : alternativeInstitutionAvailable true true false = false := by decide
example : serviceCostRoute true true = .workerPaysThenTariffReimbursement := by decide
example : serviceCostRoute true false = .workerPaysProfessional := by decide
example : healthAgreementKind .healthMinister = .standard := by decide
example : healthAgreementKind .inuitPartIV3Institution = .specificImplementation := by decide
example : effectiveHealthAgreementRefusal true true false true = false := by decide
example : institutionDeemedToAccept false true false = true := by decide

end QuebecLaw.IndustrialAccidents.RehabilitationAndHealthServices
