import QuebecLaw.MunicipalDebts.Regulations

namespace QuebecLaw.MunicipalDebts.Regulations

example : reimbursementPeriodWithinHistoricalLimit True True := ⟨trivial, trivial⟩

example : ¬ reimbursementPeriodWithinHistoricalLimit True False := fun h => h.2

example : ¬ reimbursementPeriodWithinHistoricalLimit False True := fun h => h.1

end QuebecLaw.MunicipalDebts.Regulations
