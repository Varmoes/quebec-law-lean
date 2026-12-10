import QuebecLaw.CitiesAndTowns.Provisions036To070

open QuebecLaw.CitiesAndTowns.Provisions036To070

example : ¬ municipalPropertyListEntryRequired 5000000 False True ∧
    municipalPropertyListEntryRequired 5000001 False True := by
  unfold municipalPropertyListEntryRequired
  decide

example : municipalPropertyEntryDetailsComply True False False False := by
  unfold municipalPropertyEntryDetailsComply
  decide

example : ¬ foodInspectionMunicipalProsecutionGate True False True False := by
  unfold foodInspectionMunicipalProsecutionGate
  decide

example : ¬ municipalInfrastructureContractVoterApprovalRequired True True True False False := by
  unfold municipalInfrastructureContractVoterApprovalRequired
  decide

example : ¬ inMunicipalityReserveAgreementGate True True True True False := by
  unfold inMunicipalityReserveAgreementGate
  decide

example : stateLandFineDestination false true = .containingCountyFund := rfl

example : ¬ formerStateLandDispositionComplies True True False True False False := by
  unfold formerStateLandDispositionComplies
  decide
