import QuebecLaw.EmergencyCommunicationCentres.Provisions001To073

namespace QuebecLaw.EmergencyCommunicationCentres.Provisions001To073Examples

open QuebecLaw.EmergencyCommunicationCentres.Provisions001To073

example : ¬ emergencyCentreActAdministration False True :=
  fun administration => administration.1

example : emergencyCentreEligibilityByArchiveLanguage True .french True True True True True :=
  ⟨True.intro, True.intro, fun _ => ⟨True.intro, True.intro, True.intro⟩⟩

example : ¬ emergencyCentreEligibilityByArchiveLanguage True .french True True False True True :=
  fun eligibility => (eligibility.2.2 True.intro).1

example : emergencyCentreEligibilityByArchiveLanguage True .english True True False True True :=
  ⟨True.intro, Or.inl True.intro⟩

example : emergencyCentreClosureNoticeDuty True True True 90 :=
  ⟨True.intro, fun _ => ⟨True.intro, by decide⟩⟩

example : ¬ emergencyCentreClosureNoticeDuty True True True 89 :=
  fun duty => (by decide : ¬ 90 ≤ 89) (duty.2 True.intro).2

example : improper911UseFineRange True True false 7500 :=
  ⟨True.intro, True.intro, by decide, by decide⟩

end QuebecLaw.EmergencyCommunicationCentres.Provisions001To073Examples
