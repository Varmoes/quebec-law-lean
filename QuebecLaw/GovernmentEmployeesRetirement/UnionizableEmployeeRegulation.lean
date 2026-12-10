import QuebecLaw.GovernmentEmployeesRetirement.Schedules

namespace QuebecLaw.GovernmentEmployeesRetirement.UnionizableEmployeeRegulation

/-- R-10, r. 3, section 1. The applicable statutory conditions are separate inputs. -/
def specialProvisionsAvailable
    (verifiedRegulationApplies meetsSection215_0_1Conditions becameUnionizableUnderPriorTerms
      continuedParticipation : Prop) (transitionDate : Nat) : Prop :=
  verifiedRegulationApplies ∧ meetsSection215_0_1Conditions ∧ becameUnionizableUnderPriorTerms ∧
    transitionDate > 19930630 ∧ continuedParticipation

/-- Section 1.1(1). The post-June 1982 amount excludes the years in paragraph 2. -/
def ordinaryServiceTransferPrincipal
    (preJuly1982Value eligiblePostJune1982Value : Std.Internal.Rat) : Std.Internal.Rat :=
  (5 / 12) * preJuly1982Value + (1 / 2) * eligiblePostJune1982Value

/-- Sections 1.1(2) and (3). The two source funds contribute equal shares. -/
def equalSourceFunding (verifiedRegulationApplies qualifyingTransferClass : Prop)
    (actuarialValue nonUnionizableFundShare employerFundShare : Std.Internal.Rat) : Prop :=
  verifiedRegulationApplies ∧ qualifyingTransferClass ∧
    nonUnionizableFundShare = employerFundShare ∧
    nonUnionizableFundShare + employerFundShare = actuarialValue

/-- Section 1.2. Retraite Québec obtains the actuarial valuation each year. -/
def annualValuationRequired
    (verifiedRegulationApplies designatedActuaries valuationOfBenefitsAndFunding : Prop) : Prop :=
  verifiedRegulationApplies ∧ designatedActuaries ∧ valuationOfBenefitsAndFunding

end QuebecLaw.GovernmentEmployeesRetirement.UnionizableEmployeeRegulation
