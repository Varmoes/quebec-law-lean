import QuebecLaw.PrivateInternationalLaw.TrustSecuritiesAndForm

namespace QuebecLaw.PrivateInternationalLaw

private def residenceConnection : TrustConnections Nat :=
  ⟨fun _ => False, fun _ => False, (· = 2), fun _ => False, fun _ => False⟩

example : article3107_closestConnectionFallback (· = 1) (fun _ => False) (· = 2)
    residenceConnection (fun factors => factors.trusteeResidenceOrEstablishment) 2 := by
  constructor
  · rintro ⟨law, designation, supportsTrusts⟩
    rcases designation with designated | impossible
    · exact (by decide : (1 : Nat) ≠ 2) (designated.symm.trans supportsTrusts)
    · exact impossible
  · rfl

example : article3108_characterizationByTrustLaw 1
    (fun law kind => law = 1 ∧ kind = .administration) .administration := ⟨rfl, rfl⟩

example : article3108_1_securityValidityLaw (.constituted 1 (some 2)) = 1 := rfl

example : article3108_2_constitutedIssuerMatterLaw 1 (some 2) none
    .transferRegistrationValidity = 2 := rfl

example : article3108_3_stateIssuerMatterLaw 1 (some 3) .issuerDutyToAdverseClaimant = 3 := rfl

example : article3108_4_quebecIssuerMaySpecifyLaw False True := Or.inr trivial

example : article3108_5_otherDefectOrDefenceLaw (.state 1 true) (some 3) = 3 := rfl

example : article3108_5_otherDefectOrDefenceLaw (.state 1 false) (some 3) = 1 := rfl

example : article3108_6_certificatedDeliveryAdverseClaimLaw (· + 1) 3 = 4 := rfl

private def accountConnections : SecuritiesAccountConnections Nat :=
  ⟨fun
    | .entitlementAcquisition => some 1
    | _ => none, none, some 2, some 3, 4⟩

example : article3108_7_securitiesAccountLaw accountConnections .entitlementAcquisition = 1 := rfl

example : article3108_7_securitiesAccountLaw accountConnections .intermediaryDutyToClaimant = 2 := rfl

example : article3108_7_securitiesAccountLaw ⟨fun _ => none, none, none, none, 4⟩
    .entitlementAcquisition = 4 := rfl

example : article3108_8_validityLaw .certificatedSecurity (fun time => ⟨time, 2, 3⟩) 5 = 5 := rfl

example : article3108_8_publicationLaw .uncertificatedSecurity ⟨1, 2, 3⟩ 4
    .publicationByRegistration = 4 := rfl

example : article3108_8_publicationLaw .securityEntitlement ⟨1, 2, 3⟩ 4
    .publicationEffects = 3 := rfl

example : article3109_juridicalActFormValid False False True False :=
  Or.inr (Or.inr (Or.inl trivial))

example : article3109_additionalTestamentaryFormValid False False False True :=
  Or.inr (Or.inr (Or.inr trivial))

example : article3110_actOutsideQuebecMayBeReceived True False False False True :=
  ⟨trivial, Or.inr (Or.inr (Or.inr trivial))⟩

end QuebecLaw.PrivateInternationalLaw
