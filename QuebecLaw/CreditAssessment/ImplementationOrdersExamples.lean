import QuebecLaw.CreditAssessment.ImplementationOrders

namespace QuebecLaw.CreditAssessment.ImplementationOrders

example : commencementDate 8 true = some 20230201 := rfl
example : commencementDate 8 false = some 20210201 := rfl
example : commencementDate 18 false = some 20230201 := rfl
example : commencementDate 108 false =
    some creditAssessmentAgentsActSection108CommencementDate := rfl
example : commencementDate 111 false = none := rfl
example : administrationCostsCAD .year2022To2023 = 562500 := rfl
example : administrationCostsCAD .year2024To2025 = 750000 := rfl

end QuebecLaw.CreditAssessment.ImplementationOrders
