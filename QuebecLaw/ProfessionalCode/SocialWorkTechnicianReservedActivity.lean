namespace QuebecLaw.ProfessionalCode.SocialWorkTechnicianReservedActivity

/-- Sections 1–2. The regulated category includes equivalent credentials. -/
def regulationScopeApplies (specifiedSocialWorkActivity technician : Prop) : Prop :=
  specifiedSocialWorkActivity ∧ technician

def technicianQualification (specifiedMinisterialCollegeDiploma equivalentDiploma : Prop) : Prop :=
  specifiedMinisterialCollegeDiploma ∨ equivalentDiploma

/-- Section 3. Preserve the French scope (within the specified director's
decision process) and the English formulation (further to the decision). -/
def assessmentAllowedFrenchReading (qualifiedTechnician withinProfessionalCodeSection37
    withinSpecifiedYouthProtectionDecisionProcess : Prop) : Prop :=
  qualifiedTechnician ∧ withinProfessionalCodeSection37 ∧ withinSpecifiedYouthProtectionDecisionProcess

def assessmentAllowedEnglishReading (qualifiedTechnician withinProfessionalCodeSection37
    furtherToSpecifiedYouthProtectionDecision : Prop) : Prop :=
  qualifiedTechnician ∧ withinProfessionalCodeSection37 ∧ furtherToSpecifiedYouthProtectionDecision

end QuebecLaw.ProfessionalCode.SocialWorkTechnicianReservedActivity
