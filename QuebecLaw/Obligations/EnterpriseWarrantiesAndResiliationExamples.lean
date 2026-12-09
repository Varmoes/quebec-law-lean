import QuebecLaw.Obligations.EnterpriseWarrantiesAndResiliation

namespace QuebecLaw.Obligations

example : article2120WithinJointWarranty .subcontractorPerformed .existingAtAcceptance = true := rfl
example : article2120WithinJointWarranty .qualifyingProfessionalDirectedOrSupervised
    .neitherExistingAtAcceptanceNorDiscoveredWithinYear = false := rfl
example : article2121NonsupervisingProfessionalLiability true false = false := rfl
example : article2122PartialPaymentPermitted true true false = false := rfl
example : article2123MaximumRetention ⟨10, 30, 35, true, false, false⟩ = 35 := rfl
example : article2123MaximumRetention ⟨10, 30, 35, true, false, true⟩ = 0 := rfl
example : article2124DeveloperTreatedAsContractor true = true := rfl
example : article2125ClientMayResiliate .workOrServicesUnderway = true := rfl
example : article2126ProviderOwesReparation true true true = true := rfl
example : article2126ImmediatePreventionRequired true = true := rfl
example : article2127ClientDeathTerminates false = false := rfl
example : article2128ClientMayResiliate true false true = false := rfl
example : article2128ClientMayResiliate true true true = true := rfl
example : (EnterpriseResiliationValuation.mk 20 30 40 false 80).article2129Balance =
    (0, 30) := rfl
example : (EnterpriseResiliationValuation.mk 20 30 40 true 80).article2129Balance =
    (10, 0) := rfl

end QuebecLaw.Obligations
