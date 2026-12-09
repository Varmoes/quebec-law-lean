import QuebecLaw.ConstructionLabour.RecoursesAndPenalties

namespace QuebecLaw.ConstructionLabour.RecoursesAndPenalties

example : omitProfessionalEmployerQualifier 48 := Or.inr (Or.inr (Or.inr rfl))
example : ¬ penalProceedingWithinPrescription True False := fun timing => timing.2
example : employeeAssociationMayExerciseRecourse .section105Complaint True True :=
  ⟨trivial, trivial⟩
example : (suspensionOffenceFine .legalPerson).maximumDollars = some 75000 := rfl
example : (unlawfulIndustrialActionFine .other).minimumDollars = 500 := rfl
example : jobSiteIntimidationFine.unit = .eachDayOrPartOfDay := rfl
example : workforceManagementInterferenceOffence True False False True :=
  ⟨trivial, Or.inr trivial⟩
example : ¬ inferiorHiringTermsOffence .offers False True := fun liability => liability.1
example : (stewardOffenceFine .association).maximumDollars = some 7500 := rfl
example : section117Fine.maximumDollars = none := rfl
example : derivativeOffenceFine negotiationFine = negotiationFine := rfl

end QuebecLaw.ConstructionLabour.RecoursesAndPenalties
