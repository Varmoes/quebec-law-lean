import QuebecLaw.CreeInuitNaskapiEducation.Provisions051To100

namespace QuebecLaw.CreeInuitNaskapiEducation.Provisions051To100

example : transitionLeadershipElectionTimely True True True 30 :=
  ⟨trivial, trivial, trivial, by decide, by decide⟩

example : ¬ transitionLeadershipElectionTimely True True True 0 :=
  fun h => (by decide : ¬ 0 < 0) h.2.2.2.1

example : parentsRepresentativeEligibility True True 6 :=
  ⟨trivial, trivial, by decide⟩

example : orientationAppointmentTimely True True False True :=
  ⟨trivial, Or.inl ⟨trivial, trivial⟩⟩

example : ¬ historicalDissentNoticePermitted False True True :=
  fun h => h.1

example : dissentStatusByThreshold True True True True 20 30 :=
  ⟨trivial, trivial, trivial, trivial, by decide, by decide, by decide⟩

example : ¬ exceptionalDissentientTaxLiability True True False 7 :=
  fun h => (by decide : ¬ 7 ≤ 6) h.2.2

example : attendanceOnlyUnionRemittanceTimely True True 60 :=
  ⟨trivial, trivial, by decide⟩

end QuebecLaw.CreeInuitNaskapiEducation.Provisions051To100
