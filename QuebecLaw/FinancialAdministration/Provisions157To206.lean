namespace QuebecLaw.FinancialAdministration.Provisions157To206

/-- A-6.001, s. 163. -/
def referenceToFormerActReadAsCurrentAct
    (refersToFormerA6 : Prop) (contextIndicatesOtherwise : Bool) : Prop :=
  refersToFormerA6 ∧ contextIndicatesOtherwise = false

/-- A-6.001, s. 164. -/
def formerFinancialOrderRemainsInForce
    (orderUnderFormerA6Section361 orderUnderFormerA6Section64 : Prop) (replacedPursuantToCurrentAct : Bool) : Prop :=
  (orderUnderFormerA6Section361 ∨ orderUnderFormerA6Section64) ∧
    replacedPursuantToCurrentAct = false

/-- A-6.001, s. 165. -/
def financingFundContinues (oldFundUnderFormerA6Section691 newFundUnderM2401Section24 : Prop) : Prop :=
  oldFundUnderFormerA6Section691 ∧ newFundUnderM2401Section24

/-- A-6.001, s. 167. -/
def administrationAssignedToFinanceMinister (ministerOfFinance : Prop) : Prop :=
  ministerOfFinance

end QuebecLaw.FinancialAdministration.Provisions157To206
