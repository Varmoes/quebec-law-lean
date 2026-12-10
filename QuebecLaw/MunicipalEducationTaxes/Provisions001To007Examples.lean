import QuebecLaw.MunicipalEducationTaxes.Provisions001To007

namespace QuebecLaw.MunicipalEducationTaxes.Provisions001To007

example : ordinaryStudentLevyCents True 19781101 3 10500 := by
  simp [ordinaryStudentLevyCents, historicalScope]

example : ¬ ordinaryStudentLevyCents True 19791221 3 10500 := by
  simp [ordinaryStudentLevyCents, historicalScope]

example : ¬ designatedEstablishmentStudentCounted True 19781101 True False := by
  simp [designatedEstablishmentStudentCounted, historicalScope]

example : taxExigibilityDateReached True 19781101 1101 := by
  simp [taxExigibilityDateReached, historicalScope]

example : ¬ taxExigibilityDateReached True 19781031 1031 := by
  simp [taxExigibilityDateReached, historicalScope]

end QuebecLaw.MunicipalEducationTaxes.Provisions001To007
