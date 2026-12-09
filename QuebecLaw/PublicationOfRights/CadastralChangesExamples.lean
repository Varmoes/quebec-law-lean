import QuebecLaw.PublicationOfRights.CadastralChanges

namespace QuebecLaw.PublicationOfRights

example : article3036_descriptionRequirements False False True True True False False
    ⟨False, False⟩ (some .geographicCoordinates) :=
  Or.inr ⟨id, trivial, trivial, trivial, trivial⟩

example : ¬ article3036_descriptionRequirements False False True True True True False
    ⟨False, False⟩ (some .originalSurvey) := by
  intro description
  rcases description with ⟨_, falseBounds, _⟩ | ⟨_, _, _, _, missingPartDescription⟩
  · exact falseBounds
  · exact missingPartDescription trivial

example : article3037_descriptionMethodBarred False True := Or.inr trivial

def unsurveyedWaterNetwork : NetworkDescription :=
  ⟨.waterDistribution, True, False, False, False, False, True, True⟩

example : article3038_networkDescriptionRequirements unsurveyedWaterNetwork :=
  ⟨trivial, False.elim, fun _ _ => Or.inr ⟨trivial, trivial⟩⟩

example : ¬ article3038_fileOpeningDescriptionRequired unsurveyedWaterNetwork False :=
  fun requirements => requirements id

def sampleEntries : CorrespondenceRegister → Option Nat
  | .indexOfImmovables => none
  | .networkAndUnsurveyedImmovablesRegister => some 4

example : article3040_thirdPartyOpposabilityTimingSatisfied sampleEntries 4 :=
  ⟨.networkAndUnsurveyedImmovablesRegister, 4, rfl, Nat.le_refl _⟩

example : ¬ article3041_verticalCoOwnershipImmatriculationTimingSatisfied False := id

example : article3042_planSubmissionRequired True False True True True ⟨True, True, True⟩ :=
  fun _ _ => ⟨trivial, trivial, trivial, trivial, trivial⟩

example : article3042_transferOrCessionRegistrationBarred True False := ⟨trivial, id⟩

example : article3043_acceptanceSubstitutesForOtherApprovals True True := ⟨trivial, trivial⟩

example : ¬ article3044_ownerRenumberingConsentsRequired True Unit
    (fun _ => True) (fun _ => False) (fun _ => True) (fun _ => False) :=
  fun requirements => (requirements trivial () (Or.inl trivial)).2

example : article3045_registrarEstablishesRenumberingCorrespondence True False False :=
  fun _ applicable => applicable

example : article3054_partLotRegistrationBarred True False False True := by
  exact ⟨trivial, fun requirements => requirements.elim id And.left⟩

example : ¬ article3054_partLotRegistrationBarred True False True True :=
  fun barred => barred.2 (Or.inr ⟨trivial, trivial⟩)

end QuebecLaw.PublicationOfRights
