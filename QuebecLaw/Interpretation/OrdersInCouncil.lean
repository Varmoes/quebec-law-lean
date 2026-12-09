namespace QuebecLaw.Interpretation

/-- I-16, s. 22. The clerk of the Conseil exécutif supplies the Québec Official Publisher
with a copy of every order in council made under this Act when circumstances require it. -/
def section22ClerkMustSupplyCopy
    (orderInCouncilMadeUnderAct circumstancesRequireSupply : Bool) : Bool :=
  orderInCouncilMadeUnderAct && circumstancesRequireSupply

end QuebecLaw.Interpretation
