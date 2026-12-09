import QuebecLaw.CharterRights.FundamentalRights

namespace QuebecLaw.CharterRights

example : section1_humanRightsAndPersonality True True True True True True :=
  fun _ => ⟨trivial, trivial, trivial, trivial, trivial⟩

example : section2_rightToAssistance True True := ⟨trivial, trivial⟩

example : ¬ section2_assistanceDutyTriggered True False True False :=
  fun duty => duty.2.2.1 trivial

example : section2_assistanceDutySatisfied True True .obtainAid := fun _ => trivial

example : section3_namedFreedomsProtected (fun _ => True) := fun _ => trivial

example : ¬ section3_1_rightToLiveInFrenchWithinLanguageCharter False := id

example : ¬ section4_protectsDignityHonourAndReputation True True False :=
  fun protections => protections.2.2

example : section5_privateLifeRespected True := trivial

example : section6_propertyEnjoymentAndDisposition True False False True :=
  ⟨fun noRestriction => noRestriction trivial, fun _ => trivial⟩

example : section7_homeInviolable True := trivial

example : ¬ section8_entryOrTakingProhibited True False False True :=
  fun prohibition => prohibition.2.2 trivial

example : section9_confidentialDisclosureProhibited True True False False True :=
  ⟨trivial, trivial, id, id⟩

example : ¬ section9_confidentialDisclosureProhibited True True True False True :=
  fun prohibition => prohibition.2.2.1 trivial

example : ¬ section9_1_exerciseMaintainsDueRegard (fun consideration =>
    match consideration with
    | .quebecNationIntegrationModel => False
    | _ => True) :=
  fun respects => respects .quebecNationIntegrationModel

example : ¬ section9_1_scopeAndExerciseMayBeRegulated False True :=
  fun regulation => regulation.1

end QuebecLaw.CharterRights
