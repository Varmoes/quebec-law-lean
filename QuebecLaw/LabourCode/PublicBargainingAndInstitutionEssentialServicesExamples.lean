import QuebecLaw.LabourCode.PublicBargainingAndInstitutionEssentialServices

namespace QuebecLaw.LabourCode

example : section111_3_publicCertificationApplicationPermitted True 240 :=
  ⟨trivial, Nat.le_refl _, by decide⟩

example : ¬ section111_4_affiliationMeasuresPermitted True 179 :=
  fun measures => (by decide : ¬ 180 ≤ 179) measures.2.1

example : ¬ section111_6_nationalCoordinationActCompliance True False :=
  fun duty => duty trivial

example : section111_7_negotiationsBeginOneHundredEightyDaysBeforeExpiry 20 200 := rfl

example : ¬ section111_10_dutyToMaintainEssentialServices True False := fun duty => duty trivial

example : ¬ section111_10_1_agreementRequirements ⟨True, False, True⟩ True :=
  fun agreement => agreement.1.2.1

example : ¬ section111_10_2_informationCommunicationDuty True True 11 :=
  fun duty => (by decide : ¬ 11 ≤ 10) (duty trivial).2

example : section111_10_3_excessStaffingMakesListAbsolutelyNull 6 5 := by
  change 5 < 6
  decide

example : ¬ section111_10_4_attendanceDuty True False := fun duty => duty trivial

example : section111_10_5_tribunalResponseGround True .approveWithAmendments := trivial

example : ¬ section111_10_6_laterAgreementPrevails True False :=
  fun prevails => prevails.2

example : ¬ section111_10_7_deemedApprovedAsFiled True True :=
  fun approved => approved.2 trivial

example : section111_10_8_derogationProhibited True True := ⟨trivial, trivial⟩

example : ¬ section111_11_noticeRenewalTiming 7 7 :=
  fun renewed => Nat.lt_irrefl _ renewed

example : ¬ section111_12_institutionalStrikeThresholdsMet False True 89 :=
  fun thresholds => (by decide : ¬ 90 ≤ 89) thresholds.2

example : ¬ section111_13_usualServiceDuty True False True := fun duty => duty.2

example : section111_14_strikeAndLockoutProhibited True := trivial

end QuebecLaw.LabourCode
