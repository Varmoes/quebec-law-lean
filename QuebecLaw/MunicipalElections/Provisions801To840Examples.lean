import QuebecLaw.MunicipalElections.Provisions801To840

namespace QuebecLaw.MunicipalElections.Provisions801To840

example : municipalElectionSection640FineRange true = (3000, 25000) := rfl

example : municipalElectionSection640Point1FineRange true true = (3000, 12000) := rfl

example : municipalElectionDelayFineCeiling 4 = 200 := rfl

example : ¬ MunicipalChiefElectoralOfficerProceedingsAuthorityGate True True False := by
  simp [MunicipalChiefElectoralOfficerProceedingsAuthorityGate]

end QuebecLaw.MunicipalElections.Provisions801To840
