import QuebecLaw.CivilProcedure.NotificationMethodsAndProof

namespace QuebecLaw.CivilProcedure

example : article120_designatedServerProof True True False True True :=
  ⟨trivial, trivial, Or.inr ⟨trivial, trivial⟩⟩

example : article121_personalServiceRequired True 14 True False False :=
  ⟨trivial, Or.inl ⟨Nat.le_refl _, trivial⟩⟩

example : article121_personalServiceRequired True 12 False True False :=
  ⟨trivial, Or.inr (Or.inl trivial)⟩

example : ¬ article122_coResidentPartiesNotifyPersonally True True := fun duty => duty.2 trivial

example : article123_confinementApplicationExemptionGround True False True :=
  ⟨trivial, Or.inr trivial⟩

example : ¬ article124_naturalPersonAlternativeDeliveryAllowed True True False True False False
    .businessOrWorkplace :=
  fun delivery => delivery.2.1

example : article125_legalPersonNotification False True True True False :=
  Or.inl ⟨Or.inr ⟨trivial, trivial⟩, trivial⟩

example : ¬ article126_notifyQuebecAttorneyGeneral True False := fun notice => notice.2

example : article127_notifySuccessionLiquidator False True True :=
  Or.inr ⟨trivial, trivial⟩

example : ¬ article128_designatedPersonOrPlaceNotification False False False True := by
  rintro (designated | elected | ⟨noQuebecAddress, _⟩)
  · exact designated
  · exact elected
  · exact noQuebecAddress

example : ¬ article129_noticePlacementAllowed True False .conspicuousFallback :=
  fun placement => placement.2

example : article130_mailAddressRequirement False True True := Or.inr ⟨trivial, trivial⟩

example : article131_deemedNotificationDate (.applicableDeliveryNotice 4) = 4 := rfl

example : ¬ article132_deliveryNotificationRequirements True True True False .representative :=
  fun delivery => delivery.2.2.2

example : ¬ article133_technologicalNotificationRequirements True False True True False False :=
  fun requirements => (requirements.2.2 trivial).elim id id

example : article134_transmissionSlipComplete True ⟨True, True, True, True, False⟩ :=
  ⟨trivial, trivial, trivial, trivial, fun notBailiff => notBailiff trivial⟩

example : ¬ article135_publicNoticeAuthorized False True False :=
  fun authority => authority.elim id And.right

example : ¬ article136_publicationRequirements True True True (.website 59) :=
  fun publication => (by decide : ¬ 60 ≤ 59) publication.2.2.2

example : article137_daysToTakeDelivery none = 30 := rfl

example : article138_deemedPublicNoticeDate 60 = 60 := rfl

example : ¬ article139_serviceByBailiffRequired .crossApplication False False True :=
  fun requirement => requirement.2.2 trivial

end QuebecLaw.CivilProcedure
