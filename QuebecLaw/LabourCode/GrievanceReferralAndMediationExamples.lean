import QuebecLaw.LabourCode.GrievanceReferralAndMediation

open QuebecLaw.LabourCode

example : section100ArbitrationRoute true false false = .ministerAppointsFromSection77List := rfl
example : section100ArbitrationRoute true true false = .collectiveAgreementProcedure := rfl
example : section100StatutoryPriority true true = false := rfl
example : section100_0_0_1TrainingRequirementMet true false = false := rfl
example : section100_0_1ContractualDelayGroundBarred true true 15 = true := rfl
example : section100_0_1ContractualDelayGroundBarred true true 16 = false := rfl
example : section100_0_1ContractualDelayGroundBarred true false 15 = false := rfl
example : section100_0_1_1MediationConsiderationRequirementMet false = false := rfl
example : section100_0_1_2MediationMaterialExcluded true true true = false := rfl
example : section100_0_1_2MediatorCompulsionBarApplies true true = true := rfl
example : section100_0_1_3MediatorMayArbitrateSameGrievance false = false := rfl
example : section100_0_2MayReferAfterSettlement true true = true := rfl
