import QuebecLaw.MunicipalAffairsMinistry.Provisions029To056

open QuebecLaw.MunicipalAffairsMinistry.Provisions029To056

example : ¬ managementIndicatorSettingGate True True False := by
  unfold managementIndicatorSettingGate
  decide

example : annualReportTablingTimely true 8 30 ∧ ¬ annualReportTablingTimely true 8 31 := by
  unfold annualReportTablingTimely
  decide

example : ¬ annualReportContentsComply True True False := by
  unfold annualReportContentsComply
  decide

example : ¬ governmentAuthorizedSignatureMethodComplies True True True False := by
  unfold governmentAuthorizedSignatureMethodComplies
  decide

example : conferenceChairOffice .laval = .greaterMontrealDeputyOrDelegate := rfl

example : conferenceChairOffice .other = .responsibleRegionalDirector := rfl

example : ¬ eeyouIstcheeDevelopmentScope False True False := by
  unfold eeyouIstcheeDevelopmentScope
  decide
