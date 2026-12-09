import QuebecLaw.ProfessionalCode.HistoricalAdministratorEthicsClientDuties

namespace QuebecLaw.ProfessionalCode.HistoricalAdministratorEthicsClientDuties

example : HistoricalScope True 20140226 := ⟨trivial, by decide⟩
example : ¬ HistoricalScope True 20140227 := fun h => Nat.lt_irrefl _ h.2
example : ¬ undertakingAllowed False True True True True := fun h => h.1
example : ¬ undertakingAllowed True True False True False :=
  fun h => h.2.2.elim id (fun h => h.2)
example : changedMandateComplies True True True True := ⟨trivial, fun _ => ⟨trivial, trivial⟩⟩
example : ¬ entrustedPropertyComplies True True True False := fun h => h.2.2.1 trivial
example : ¬ feeSourceComplies True False True False False := fun h => h.2.2.elim id id

end QuebecLaw.ProfessionalCode.HistoricalAdministratorEthicsClientDuties
