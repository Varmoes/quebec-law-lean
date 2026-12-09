import QuebecLaw.Obligations.BareboatAndTimeCharters

namespace QuebecLaw.Obligations

example : article2011ChartererWarrantsAgainstClaim true = true := rfl
example : article2012RepairResponsibility false = .charterer := rfl
example : article2012RepairResponsibility true = .lessor := rfl
example : article2012FreightSuspended true 86400000000000 = false := by decide
example : article2012FreightSuspended true 86400000000001 = true := by decide
example : article2012FreightSuspended false 86400000000001 = false := by decide

example : (Article2013RedeliveryFacts.mk true true false).checkRequirements = false := rfl
example : (Article2013RedeliveryFacts.mk true true true).checkRequirements = true := rfl
example : (Article2014TimeCharterFacts.mk true true true true).meetsDefinition = true := rfl
example : (Article2014TimeCharterFacts.mk true true false true).meetsDefinition = false := rfl
example : (Article2015DeliveryFacts.mk true false true).checkRequirements = false := rfl
example : (Article2016ExpensesFacts.mk true true true).checkRequirements = true := rfl

example : article2017InstructionRule true true false = .masterMustFollow := rfl
example : article2017InstructionRule true true true =
    .masterMayRefuseLessorRecoursePreservedIfFollowed := rfl
example : article2017InstructionRule false false true = .noDutyEstablishedUnderThisRule := rfl
example : article2018ChartererMustIndemnify true true = false := rfl
example : article2018ChartererMustIndemnify true false = true := rfl
example : article2019FreightPayable true .superiorForce = false := rfl
example : article2019FreightPayable true .none = true := rfl
example : article2019FreightPayable false .none = false := rfl
example : article2020RedeliveryPlace false = .originalDeliveryPlace := rfl
example : article2020ChecksRedelivery true true false = false := rfl

end QuebecLaw.Obligations
