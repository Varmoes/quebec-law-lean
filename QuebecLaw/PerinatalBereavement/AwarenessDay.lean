/-! Québec Perinatal Bereavement Awareness Day, chapter J-1.03. -/

namespace QuebecLaw.PerinatalBereavement.AwarenessDay

/-- Section 1. On independently verified applicability of the Act, October 15 is
    Québec Perinatal Bereavement Awareness Day. -/
def isAwarenessDay (actApplies : Prop) (month day : Nat) : Prop :=
  actApplies ∧ month = 10 ∧ day = 15

end QuebecLaw.PerinatalBereavement.AwarenessDay
