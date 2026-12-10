import QuebecLaw.CreeInuitNaskapiEducation.Provisions301To350

namespace QuebecLaw.CreeInuitNaskapiEducation.Provisions301To350

open QuebecLaw.CreeInuitNaskapiEducation.Provisions001To050 (Context)

private def historical : Context :=
  ⟨.historical, True, fun _ => True, fun _ => False⟩

private def presentUnverified : Context :=
  ⟨.present, True, fun _ => True, fun _ => False⟩

example : distanceAttendanceExemption historical 9 3001 True True := by
  simp [distanceAttendanceExemption, Context.sectionApplies, historical]

example : ¬ distanceAttendanceExemption historical 10 5000 True True := by
  simp [distanceAttendanceExemption, Context.sectionApplies, historical]

example : ¬ historicDissentientTaxAuthority presentUnverified True True := by
  simp [historicDissentientTaxAuthority, Context.sectionApplies, presentUnverified]

example : publicNoticeTimeFromLatestFirstInsertion historical [2, 6, 4] 6 :=
  ⟨⟨trivial, trivial⟩, by decide, by decide⟩

example : ¬ ordinaryClearNoticeDays historical 6 := by
  simp [ordinaryClearNoticeDays, Context.sectionApplies, historical]

example : secretaryTreasurerSecurity historical true True 2000 30 := by
  simp [secretaryTreasurerSecurity, Context.sectionApplies, historical]

example : ¬ secretaryTreasurerSecurity historical false True 4999 30 := by
  simp [secretaryTreasurerSecurity, Context.sectionApplies, historical]

end QuebecLaw.CreeInuitNaskapiEducation.Provisions301To350
