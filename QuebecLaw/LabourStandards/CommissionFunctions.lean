namespace QuebecLaw.LabourStandards

inductive CommissionLabourStandardsFunction where
  | informPopulation
  | informEmployeesAndEmployersOfRightsAndObligations
  | monitorImplementationAndApplication
  | transmitRecommendationsWhenNecessary
  | receiveEmployeeComplaints
  | indemnifyEmployeesToStatutoryAndRegulatoryExtent
  | endeavourToResolveDisagreementsAboutActAndRegulations
  | other

/-- Section 5 lists functions of the Commission. The list is non-exhaustive,
    and the indemnity function does not by itself establish an employee's entitlement. -/
def CommissionLabourStandardsFunction.enumeratedInSection5 :
    CommissionLabourStandardsFunction → Bool
  | .other => false
  | _ => true

inductive RetirementSavingsObligation where
  | section45SecondParagraph
  | section47 (section45SecondParagraphApplies : Bool)
  | section48
  | other

/-- Section 5, second paragraph, refers to the Voluntary Retirement Savings Plans Act. -/
def RetirementSavingsObligation.supervisedByCommission : RetirementSavingsObligation → Bool
  | .section45SecondParagraph | .section48 => true
  | .section47 applies => applies
  | .other => false

end QuebecLaw.LabourStandards
