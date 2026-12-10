import QuebecLaw.InuitNaskapiHealthServices.Provisions001To210

namespace QuebecLaw.InuitNaskapiHealthServices.Provisions001To210

example (law : Applicability) (h : law.verifiedArchivedApplicability) :
    territorialApplication law False True :=
  ⟨h, Or.inr trivial⟩

example (law : Applicability) : ¬ postDischargeLodgingCessation law False True False := by
  intro gate
  rcases gate.2 with atHome | alternate
  · exact atHome
  · exact alternate.2

example (law : Applicability) (h : law.verifiedArchivedApplicability) :
    complaintRecordTransmission law 5 True :=
  ⟨h, by decide, trivial⟩

example (law : Applicability) : ¬ complaintRecordTransmission law 6 True := by
  intro gate
  exact (by decide : ¬ 6 ≤ 5) gate.2.1

example (law : Applicability) : ¬ localNetworkCoordinationAgreements law False True True := by
  intro gate
  exact gate.2.1

example (law : Applicability) (h : law.verifiedArchivedApplicability) :
    continuedPublicStatus law True True False :=
  ⟨h, trivial, Or.inl trivial⟩

example (law : Applicability) (h : law.verifiedArchivedApplicability) :
    boardGenderParityDeemed law 8 6 :=
  ⟨h, by decide, by decide⟩

example (law : Applicability) : ¬ boardGenderParityDeemed law 5 8 := by
  intro gate
  exact (by decide : ¬ 8 ≤ 5 + 2) gate.2.2

end QuebecLaw.InuitNaskapiHealthServices.Provisions001To210
