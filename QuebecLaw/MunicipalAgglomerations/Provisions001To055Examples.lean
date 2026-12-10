import QuebecLaw.MunicipalAgglomerations.Provisions001To055

namespace QuebecLaw.MunicipalAgglomerations.Provisions001To055

example : montrealMunicipality "Senneville" := by unfold montrealMunicipality; decide
example : ¬ quebecMunicipality "Lévis" := by unfold quebecMunicipality; decide
example : isCentralMunicipality longueuilMunicipalities "Longueuil" := rfl
example : ¬ listedCoreMatter 4 := by unfold listedCoreMatter; decide
example : centralAssessmentJurisdiction True False := by simp [centralAssessmentJurisdiction]
example : ¬ centralAssessmentJurisdiction True True := by simp [centralAssessmentJurisdiction]
example : coteSaintLucFirstResponderLocal True True := by simp [coteSaintLucFirstResponderLocal]
example : ¬ boardEvaluationGate True True True 20071024 := by simp [boardEvaluationGate]
example : boardEvaluationGate True True True 20071025 := by simp [boardEvaluationGate]
example : ¬ regularCouncilSubstitutionGate True True True True := by
  simp [regularCouncilSubstitutionGate]

end QuebecLaw.MunicipalAgglomerations.Provisions001To055
