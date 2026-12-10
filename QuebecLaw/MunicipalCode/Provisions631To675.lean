namespace QuebecLaw.MunicipalCode.Provisions631To675

/-- Article 541(1)(a), the scale of a locally funded map or plan written as 1 : denominator. -/
def scaleCompliant (denominator : Nat) : Prop :=
  0 < denominator ∧ denominator ≤ 15000

def fundedMapOrPlanCompliant (madeByQuebecLandSurveyor : Prop) (denominator : Nat) : Prop :=
  madeByQuebecLandSurveyor ∧ scaleCompliant denominator

end QuebecLaw.MunicipalCode.Provisions631To675
