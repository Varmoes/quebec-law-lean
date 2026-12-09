import QuebecLaw.FrenchLanguage.AdministrativeLanguageExceptions

namespace QuebecLaw.FrenchLanguage

example : ¬ section22_otherLanguageMayBeUsedInTrafficSign True False := fun exception => exception.2

example : section22_1_nonFrenchThoroughfareSpecificTermAllowed True True False True :=
  ⟨trivial, trivial, Or.inr trivial⟩

example : ¬ section22_2_englishOnlyWrittenCommunicationAllowed False True True True := by
  rintro (⟨requested, _⟩ | ⟨_, notEmergency⟩)
  · exact requested
  · exact notEmergency trivial

private def section29_16Directive : LanguageDirectiveFacts :=
  ⟨True, False, True, False, False, True⟩

private def touristPurposeFacts : AgencyBilingualPurposeFacts :=
  ⟨False, False, False, False, False, True, False⟩

example : section22_3_directiveGate section29_16Directive :=
  ⟨fun _ => trivial, fun other => other trivial, Or.inr (Or.inr trivial)⟩

example : section22_3_consumerContractBilingualAllowed section29_16Directive touristPurposeFacts
    .newcomerWelcomeServices .touristLodgingOrPropertyLease :=
  ⟨⟨fun _ => trivial, fun other => other trivial, Or.inr (Or.inr trivial)⟩, trivial⟩

example : ¬ section22_3_directiveGate ⟨True, True, False, True, False, False⟩ :=
  fun directive => directive.1 trivial

example : ¬ section22_4_newcomerLanguageServiceDuties True True True False :=
  fun duties => (duties trivial).2 trivial

example : ¬ section22_5_electedOfficerException True True := fun exception => exception.2 trivial

example : ¬ section22_5_researchDocumentException True True False :=
  fun exception => exception.2.1 trivial

example : ¬ section22_5_externalRelationsDocumentException True True :=
  fun exception => exception.2 trivial

example : ¬ section23_recognizedBodyPublicLanguageDuties True True True True False :=
  fun duties => (duties trivial).2.2.2

example : ¬ section24_recognizedBodyMayUseBilingualSigns True False := fun permission => permission.2

end QuebecLaw.FrenchLanguage
