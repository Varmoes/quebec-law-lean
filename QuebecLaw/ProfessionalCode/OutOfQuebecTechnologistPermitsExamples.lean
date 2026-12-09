import QuebecLaw.ProfessionalCode.OutOfQuebecTechnologistPermits

namespace QuebecLaw.ProfessionalCode.OutOfQuebecTechnologistPermits

example : Province.britishColumbia ∉ medicalTechnologistProvinces := by decide
example : Province.britishColumbia ∈ professionalTechnologistProvinces := by decide
example : Province.newfoundlandAndLabrador ∉ professionalTechnologistProvinces := by decide
example : Province.newfoundlandAndLabrador ∈ medicalTechnologistProvinces := by decide
example : ¬combinedCytopathologyPermitRoute .alberta True False := by
  simp [combinedCytopathologyPermitRoute]
example : ¬medicalTechnologistApplicationComplete True True True False := by
  simp [medicalTechnologistApplicationComplete]

end QuebecLaw.ProfessionalCode.OutOfQuebecTechnologistPermits
