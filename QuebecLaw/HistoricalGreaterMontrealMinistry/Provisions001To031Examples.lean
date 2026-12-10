import QuebecLaw.HistoricalGreaterMontrealMinistry.Provisions001To031

namespace QuebecLaw.HistoricalGreaterMontrealMinistry.Provisions001To031Examples

open QuebecLaw.HistoricalGreaterMontrealMinistry.Provisions001To031

example : historicalScope True 19991026 :=
  ⟨True.intro, by decide⟩

example : ¬ historicalScope True 19991027 :=
  fun scope => (by decide : ¬ 19991027 < 19991027) scope.2

example : ¬ historicalScope False 19991026 :=
  fun scope => scope.1

example : ¬ greaterMontrealMinisterOpinionRequired True 19991026 True True False :=
  fun opinion => opinion.2 ⟨True.intro, True.intro⟩

example : greaterMontrealAnnualReportDuty True 19991026 False False True :=
  ⟨⟨True.intro, by decide⟩, id, fun _ => True.intro⟩

example : ¬ greaterMontrealFacsimileSignatureGate True 19991026 True True False :=
  fun signature => signature.2.2.2

end QuebecLaw.HistoricalGreaterMontrealMinistry.Provisions001To031Examples
