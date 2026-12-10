import QuebecLaw.EducationMinistry.Provisions001To027

namespace QuebecLaw.EducationMinistry.Provisions001To027

example : paidDistanceEducationPermitted True True True False True True :=
  ⟨trivial, trivial, trivial, Or.inr ⟨trivial, trivial⟩⟩

example : ¬ educationExpropriationAuthority True True True True True :=
  fun h => h.2.2.2.2 trivial

example : ¬ ministerMayUseHostedPersonalInformation True True True False False :=
  fun h => h.2.2.2.elim (fun h => h) (fun h => h)

example : formWithoutDirectIdentificationRequired True True True :=
  ⟨trivial, trivial, trivial⟩

example : externalAuditRequired True True False True :=
  ⟨trivial, trivial, Or.inr trivial⟩

example : ¬ managerGrantRequirementsMet True True True True False True :=
  fun h => h.2.2.2.1 trivial

example : managerMayRevoke True True False False True :=
  ⟨trivial, trivial, Or.inr (Or.inr trivial)⟩

example : ministryReportDue True False True True :=
  ⟨trivial, Or.inr ⟨trivial, trivial⟩⟩

end QuebecLaw.EducationMinistry.Provisions001To027
