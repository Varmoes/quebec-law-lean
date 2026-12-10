namespace QuebecLaw.InuitNaskapiHealthServices

/-- Schedule I, the undertaking respecting the exercise of office. -/
def oathOfOfficeStandard (honesty impartiality justice : Prop) : Prop :=
  honesty ∧ impartiality ∧ justice

/-- Schedules I and II, the undertaking respecting confidential information. -/
def oathBarsDisclosure (confidential learnedInOffice legallyAuthorized : Prop) : Prop :=
  confidential ∧ learnedInOffice ∧ ¬ legallyAuthorized

/-- Schedule II expressly refers to sections 520.3.6 and 520.3.7. -/
def identityVerificationOathReferences : List String := ["520.3.6", "520.3.7"]

/-- Schedule II adds conformity with the law and the instrument of appointment. -/
def identityVerificationOathStandard
    (honesty impartiality justice conformsToLaw conformsToAppointment : Prop) : Prop :=
  oathOfOfficeStandard honesty impartiality justice ∧ conformsToLaw ∧ conformsToAppointment

/-- Schedule II bars sums and consideration linked to performing duties,
except the allowance or salary to which the agent is entitled. -/
def identityVerificationOathBarsPayment
    (linkedToDuties entitledAllowanceOrSalary : Prop) : Prop :=
  linkedToDuties ∧ ¬ entitledAllowanceOrSalary

/-- First repeal notice. The March 1992 text of the 1991 Act is repealed
on commencement of the revised chapter, with s. 622 excepted. -/
def firstConsolidationRepealsSection
    (revisedChapterInForce provisionInMarch1992Text : Prop) (sectionNumber : Nat) : Prop :=
  revisedChapterInForce ∧ provisionInMarch1992Text ∧ sectionNumber ≠ 622

end QuebecLaw.InuitNaskapiHealthServices
