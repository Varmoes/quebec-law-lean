import QuebecLaw.AccessAndPrivacy.InterBodyCommunications

namespace QuebecLaw.AccessAndPrivacy.InterBodyCommunications

example : ¬ victimSafetyReleaseConditionsDisclosure True True True True False :=
  fun allowed => allowed.2.2.2.2

example : ¬ internalAccessWithoutConsent True True False := fun allowed => allowed.2.2

example : privacyDefaultDutyMet True True True False :=
  fun applicable => applicable.2.2 trivial

example : incidentResponseCompliant True True True True False True := by
  refine ⟨fun _ => trivial, fun _ => ⟨trivial, ?_⟩⟩
  exact fun investigationNotHampered => investigationNotHampered trivial

example : ¬ seriousIncidentDisclosureAvailable True True False := fun allowed => allowed.2.2

example : ¬ cooperativeCollectionAllowed True True True True True 29 :=
  fun allowed => (by decide : ¬ 30 ≤ 29) allowed.2.2.2.2.2

example : ¬ minorDirectCollectionBar True False True 13 := fun barred => barred.2.2.2 trivial

example : internalUseAllowed False False True False False False False True True :=
  Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨trivial, trivial⟩))))

example : ¬ automatedDecisionDutyMet True True False False False :=
  fun compliant => (compliant trivial).2.2

end QuebecLaw.AccessAndPrivacy.InterBodyCommunications
