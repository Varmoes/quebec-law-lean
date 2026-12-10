import QuebecLaw.CitiesAndTowns.Provisions771To805

namespace QuebecLaw.CitiesAndTowns.Provisions771To805

example : sharedOfficerAppointmentDutyDeemedMet True True True := ⟨trivial, trivial, trivial⟩

example : ¬ section468_10AgreementApprovalGate True True False := fun h => h.2.2

example : intermunicipalAgreementContentsCompliant True True True True False False True :=
  ⟨trivial, trivial, trivial, trivial, id, trivial⟩

example : ¬ intermunicipalAgreementContentsCompliant True True True True True False True :=
  fun h => h.2.2.2.2.1 trivial

example : ¬ municipalContributionIncludesRequiredCosts True False := fun h => h.2

example : ¬ waterCapitalApportionmentCompliant True True True False := fun h => h.2.2.2

end QuebecLaw.CitiesAndTowns.Provisions771To805
