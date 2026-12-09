import QuebecLaw.LabourCode.BargainingAndCollectiveAgreements

namespace QuebecLaw.LabourCode

example : ¬ section52_bargainingNoticeRequirements True True True 7 :=
  fun notice => (by decide : ¬ 8 ≤ 7) notice.2.2.2

example : section52_noticeWithinWindow False (.approachingAwardExpiry 90) :=
  ⟨by decide, by decide⟩

example : section52_1_noticeMethodPermitted .registeredMail := trivial

example : section52_2_deemedReceiptDate (.deemedExpiryUnder45_2 20) = 50 := rfl

example : section52_2_deemedReceiptDate (.certificationOfNewAssociation 20) = 110 := rfl

example : ¬ section53_negotiationConductRequired True False := fun conduct => conduct.2

example : section53_1_refusalOrDelayProhibited True True True := ⟨trivial, trivial, trivial⟩

example : ¬ section54_conciliationRequestRequirements True False := fun request => request.2

example : section55_ministerMayDesignateOnOwnInitiative True := trivial

example : ¬ section56_partiesMustAttend True False := fun duty => duty trivial

example : ¬ section57_conciliatorMustReport True False := fun duty => duty trivial

example : ¬ section58_strikeOrLockoutRightAcquired True False True 90 :=
  fun right => right.2.2.2 trivial

example : ¬ section58_1_strikeOrLockoutNotificationRequirements True True 49 :=
  fun notice => (by decide : ¬ 49 ≤ 48) notice.2.2

example : ¬ section58_2_tribunalMayOrderLastOfferBallot True True False :=
  fun order => order.2.2

example : ¬ section59_employmentFreezePeriod True False True :=
  fun period => period.2.2 trivial

example : ¬ section60_adviceOrDirectionToStopServicesProhibited False True :=
  fun prohibition => prohibition.1

example : section61_certifiedAssociationSubrogated True True True := ⟨trivial, trivial, trivial⟩

example : section61_1_loggingAgreementTerminationOrNullityBarred True True := ⟨trivial, trivial⟩

example : ¬ section62_employmentTermAllowed True True False := fun allowed => allowed.2.1 trivial

example : ¬ section63_membershipBasedDismissalObligationBarred True True True False :=
  fun barred => barred.2.2.1 trivial

example : ¬ section64_clauseNullityAloneInvalidatesAgreement := id

example : ¬ section65_termRequirements True True True False := fun term => term.2.2 trivial

end QuebecLaw.LabourCode
