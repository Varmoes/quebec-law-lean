import QuebecLaw.FinancialSector.HistoricalTribunalProcedureCommencement

namespace QuebecLaw.FinancialSector.HistoricalTribunalProcedureCommencement

example : foundingTextApplicable 20041124 true = false := by decide
example : foundingTextApplicable 20041125 true = true := by decide
example : foundingTextApplicable 20230331 true = false := by decide
example : foundingTextApplicable 20041125 false = false := by decide
example : reliefAvailable6 true false = false := by decide
example : nonJuridical9 .januaryFirstOrSecond = true := by decide
example : expiryDay10 .saturdayOrSunday 10 12 = 12 := by decide
example : countedDays11 true 4 = 3 := by decide
example : hearingMayBeOmitted12 false false false true false = false := by decide
example : ordinaryServiceMethodAllowed16 true .faxBetweenAdvocates = false := by decide
example : applicationContentsSufficient18 ⟨true,true,true,true,true,true,true,false⟩ = false := by decide
example : ordinaryApplicationServiceSufficient23 .english false true false false = true := by decide
example : ordinaryApplicationServiceSufficient23 .english false false true false = false := by decide
example : ordinaryApplicationServiceSufficient23 .french false false true false = true := by decide

end QuebecLaw.FinancialSector.HistoricalTribunalProcedureCommencement
