import QuebecLaw.ProfessionalCode.HistoricalOccupationalTherapistInspections

namespace QuebecLaw.ProfessionalCode.HistoricalOccupationalTherapistInspections

example : ¬ HistoricalScope True 20111201 := fun h => Nat.lt_irrefl _ h.2
example : committeeAppointmentComplies True True True 5 := ⟨trivial, trivial, trivial, Nat.le_refl 5⟩
example : generalNoticeComplies True True True True 10 24 :=
  ⟨trivial, trivial, trivial, trivial, by decide⟩
example : ¬ specialNoticeComplies True False True True True 10 15 :=
  fun h => h.2.elim id (fun h => (by decide : ¬ 10 + 6 ≤ 15) h.2.2.2)
example : reportTimely True .specialInquiry 10 40 := ⟨trivial, by decide, by decide⟩
example : scheduleIInspectionContextComplies True True := ⟨trivial, trivial⟩
example : scheduleIIInquiryContextComplies True True False True := ⟨trivial, trivial, Or.inr trivial⟩

end QuebecLaw.ProfessionalCode.HistoricalOccupationalTherapistInspections
