import QuebecLaw.LabourCode.NegotiationAndWorkStoppageOffences

namespace QuebecLaw.LabourCode

example : section141EmployerOffence true false true false false false false = false := rfl
example : section141EmployerOffence true true false true false false false = true := rfl
example : section141EmployerOffence true false false false true false true = true := rfl
example : section141DailyFine true = some ⟨1500, 7500⟩ := rfl
example : section142ConductCovered true .participates = true := rfl
example : section142ConductCovered false .declares = false := rfl
example : section142DailyFine true .employee = some ⟨500, 2500⟩ := rfl
example : section142DailyFine true
    .associationOfficerOrEmployeeOrAssociationOrEmployerAdministratorAgentOrAdviser =
    some ⟨5000, 50000⟩ := rfl
example : section142DailyFine true .employerOrEmployeeAssociationOrAffiliatedUnionFederationOrConfederation =
    some ⟨10000, 100000⟩ := rfl
example : section142DailyFine true .outsideListedCapacities = none := rfl
example : section142_1DailyFine true = some ⟨2500, 25000⟩ := rfl
example : section142_2Offence false .misleadsByConcealmentOrMisrepresentation = false := rfl
example : section142_2DailyFine true
    .associationOfficerOrEmployeeOrAssociationOrEmployerAdministratorAgentOrAdviser =
    some ⟨1000, 5000⟩ := rfl
example : section143DailyFine false true false = some ⟨5000, 50000⟩ := rfl
example : section143_0_1DailyFine true = some ⟨2500, 25000⟩ := rfl
example : section143_0_1DailyFine false = none := rfl
example : section143_1Offence true false .impedesOrHinders = false := rfl
example : section143_1Offence true true .impedesOrHinders = true := rfl
example : section143_1DailyFine true
    .employerOrEmployeeAssociationOrAffiliatedUnionFederationOrConfederation =
    some ⟨5000, 25000⟩ := rfl

end QuebecLaw.LabourCode
