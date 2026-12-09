import QuebecLaw.Obligations.EmploymentDuties

namespace QuebecLaw.Obligations

example : (Article2085EmploymentFacts.mk true true true true).meetsEmploymentDefinition =
    true := rfl
example : (Article2085EmploymentFacts.mk true true true false).meetsEmploymentDefinition =
    false := rfl

example : (Article2087EmployerFacts.mk true true true).meetsDuties = true := rfl
example : (Article2087EmployerFacts.mk true true false).meetsDuties = false := rfl

example : (Article2088EmployeeConduct.mk true true false).meetsDutiesDuringEmployment =
    false := rfl
example : article2088OrdinaryDutiesContinueAfterTermination true = true := rfl
example : article2088PostEmploymentUseProhibited true true false = true := rfl
example : article2088PostEmploymentUseProhibited true false false = false := rfl
example : article2088PostEmploymentUseProhibited true false true = true := rfl
example : article2088PostEmploymentUseProhibited false true true = false := rfl

private def clause : Article2089NoncompetitionFacts := ⟨true, true, true, true, true, true⟩

example : clause.validityEstablished true = true := rfl
example : clause.validityEstablished false = false := rfl
example : Article2089NoncompetitionFacts.meetsRequirements
    { clause with placeLimitConfinedToWhatIsNecessary := false } = false := rfl
example : Article2089NoncompetitionFacts.meetsRequirements
    { clause with inExpressTerms := false } = false := rfl

example : article2090TacitRenewal .fixed 4 false = none := by decide
example : article2090TacitRenewal .fixed 5 false = some Article2086EmploymentTerm.indeterminate :=
  by decide
example : article2090TacitRenewal .fixed 5 true = none := by decide
example : article2090TacitRenewal .indeterminate 5 false = none := by decide

example : article2091NoticeAssessment .indeterminate true true = .compliesWithNoticeRule := rfl
example : article2091NoticeAssessment .indeterminate true false = .noticeMissingOrInsufficient :=
  rfl
example : article2091NoticeAssessment .fixed true true = .outsideIndeterminateTermRule := rfl

example : article2092IndemnityRightNonRenounceable true true false = true := rfl
example : article2092IndemnityRightNonRenounceable true false true = true := rfl
example : article2092IndemnityRightNonRenounceable false true true = false := rfl

end QuebecLaw.Obligations
