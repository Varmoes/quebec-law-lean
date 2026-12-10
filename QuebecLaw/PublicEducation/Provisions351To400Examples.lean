import QuebecLaw.PublicEducation.Provisions351To400

namespace QuebecLaw.PublicEducation.Provisions351To400

example : ¬ directorGeneralAppointmentWithinLimit True True True True 6 :=
  fun h => (by decide : ¬ 6 ≤ 5) h.2.2.2.2

example : ¬ conflictSanctionsAvailable True True True True True :=
  fun h => h.2.2.2 ⟨trivial, trivial⟩

example : englishCentreJurisdiction True True True :=
  ⟨trivial, trivial, trivial⟩

example : ¬ englishCentreJurisdiction True False True :=
  fun h => h.2.1

example : ordinarySuccessPlanPublicationWindowMet True True 90 :=
  ⟨trivial, trivial, by decide, by decide⟩

example : ¬ ordinarySuccessPlanPublicationWindowMet True True 91 :=
  fun h => (by decide : ¬ 91 ≤ 90) h.2.2.2

example : ¬ institutionConductRulesOversightMet True False True True :=
  fun h => h.2.1

example : ordinaryServiceLanguageCompliant True True False True False :=
  ⟨trivial, Or.inl ⟨trivial, trivial⟩⟩

example : ¬ centreComplaintProcedureApplies True True True True :=
  fun h => h.2.2 ⟨trivial, trivial⟩

end QuebecLaw.PublicEducation.Provisions351To400
