import QuebecLaw.ProfessionalCode.PenalProsecutionsAndInjunctions

namespace QuebecLaw.ProfessionalCode.PenalProsecutionsAndInjunctions

example : ¬orderProsecutionAuthorized True True True True True .activitySharedUnderSection37 := by
  simp [orderProsecutionAuthorized]
example : generalProsecutionTimely 20 25 20 := by simp [generalProsecutionTimely]
example : ¬specialProsecutionTimely 20 25 20 .french := by simp [specialProsecutionTimely]
example : specialProsecutionTimely 20 25 20 .english := by
  simp [specialProsecutionTimely, generalProsecutionTimely]
example : ¬secretaryAwarenessCertificateSufficient True True := by
  simp [secretaryAwarenessCertificateSufficient]
example : ¬interlocutoryInjunctionApplicationPermitted True True False True False := by
  simp [interlocutoryInjunctionApplicationPermitted]

end QuebecLaw.ProfessionalCode.PenalProsecutionsAndInjunctions
