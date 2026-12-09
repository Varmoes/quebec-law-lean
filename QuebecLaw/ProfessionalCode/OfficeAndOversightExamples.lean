import QuebecLaw.ProfessionalCode.OfficeAndOversight

namespace QuebecLaw.ProfessionalCode.OfficeAndOversight

example : officeCompositionSatisfied 7 5 7 3 True True True True := by
  unfold officeCompositionSatisfied
  decide

example : ¬ officeQuorum 6 False := by
  unfold officeQuorum
  decide

example : ¬ futureFeeProcedureRequirements False True True True True := by
  unfold futureFeeProcedureRequirements
  decide

example : ¬ officeRegulationBindingGate True True True False := by
  unfold officeRegulationBindingGate
  decide

example : governmentStandardIncorporated True True True True := by
  unfold governmentStandardIncorporated
  decide

example : ¬ governmentStandardIncorporated True True True False := by
  unfold governmentStandardIncorporated
  decide

example : orderInquiryAvailable False True False False True := by
  unfold orderInquiryAvailable
  decide

example : ¬ headOfficeEntrySatisfied True True False := by
  unfold headOfficeEntrySatisfied
  decide

end QuebecLaw.ProfessionalCode.OfficeAndOversight
