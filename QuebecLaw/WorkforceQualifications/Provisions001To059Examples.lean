import QuebecLaw.WorkforceQualifications.Provisions001To059

namespace QuebecLaw.WorkforceQualifications.Provisions001To059

example : adult True True 16 := ⟨trivial, trivial, by decide⟩

example : ¬ adult True True 15 :=
  fun h => (by decide : ¬ 15 ≥ 16) h.2.2

example : apprentice True True False True True :=
  ⟨trivial, trivial, Or.inr trivial, trivial⟩

example : ¬ tribunalContestAvailable True True True False :=
  fun h => h.2.2.2

example : employmentOrTradeProhibited True True True True :=
  ⟨trivial, trivial, trivial, trivial⟩

example : fineMultiplier true true = 4 := rfl

example : dailyFineInRange True True true true 2800 :=
  ⟨trivial, trivial, by decide, by decide⟩

example : ¬ dailyFineInRange True True true true 2801 :=
  fun h => (by decide : ¬ 2801 ≤ 700 * fineMultiplier true true) h.2.2.2

example : ¬ withinFalseDocumentLimitation True True True False :=
  fun h => h.2.2.2

end QuebecLaw.WorkforceQualifications.Provisions001To059
