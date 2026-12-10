import QuebecLaw.WildlifeConservation.ZoneAndSanctuaryAdministration

namespace QuebecLaw.WildlifeConservation.ZoneAndSanctuaryAdministration

example : ¬ observationsAfterReport106_0_0_6 True 9 := by simp [observationsAfterReport106_0_0_6]
example : extensionDuration106_0_0_7 90 := by simp [extensionDuration106_0_0_7]
example : ¬ agencyMembershipThreshold106_5 5 10 := by simp [agencyMembershipThreshold106_5]
example : agencyMembershipThreshold106_5 6 10 := by simp [agencyMembershipThreshold106_5]
example : generalMeetingBylawApproval110_1 True True True 30 6 9 := by
  simp [generalMeetingBylawApproval110_1]
example : sanctuaryBylawEffectiveDay121_1 10 none = 40 := rfl
example : ¬ preserveEstablishment122 True True False := by simp [preserveEstablishment122]

end QuebecLaw.WildlifeConservation.ZoneAndSanctuaryAdministration
