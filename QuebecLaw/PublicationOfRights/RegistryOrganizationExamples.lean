import QuebecLaw.PublicationOfRights.RegistryOrganization

namespace QuebecLaw.PublicationOfRights

example : Article2969Registry.registerOfMentions.keepingAuthority = .landRegistrar := rfl
example : Article2969Registry.registerOfPersonalAndMovableRealRights.keepingAuthority =
    .personalAndMovableRealRightsRegistrar := rfl
example : Article2970RightClassification.publicationRoutes (.concerningImmovable "Québec") =
    [.landBook "Québec"] := rfl
example : Article2970RightClassification.publicationRoutes
    (.movableRealRightAlsoPertainingToImmovable "Québec") =
    [.personalAndMovableRealRightsRegister, .landBook "Québec"] := rfl

example : article2971ConsultationStatus true = .publicSubjectToRegulatoryConsultationProcedure :=
  rfl
example : article2971_1UseProhibited true true true false = true := rfl
example : article2971_1UseProhibited true true false true = true := rfl
example : article2971_1UseProhibited true false true true = false := rfl

example : (article2972LandBooks ["Québec", "Lévis"]).length = 2 := rfl
example : article2972RoutesToIndexOfNames false = true := rfl
example : article2972RoutesToIndexOfNames true = false := rfl
example : article2972_1RequiresImmovablesIndexFile true = true := rfl
example : Article2972_2SerialFileSubject.registerForSerialFile
    .stateResourceDevelopmentRightWithUnimmatriculatedSitus =
    some .stateResourceDevelopmentRightsRegister := rfl
example : Article2972_2SerialFileSubject.registerForSerialFile
    .nonImmatriculatedPublicServiceNetworkInRelevantTerritory =
    some .publicServiceNetworksAndUnsurveyedTerritoryImmovablesRegister := rfl
example : Article2972_2SerialFileSubject.other.registerForSerialFile = none := rfl
example : article2972_2RealRightHolderDirectoryRequired
    .publicServiceNetworksAndUnsurveyedTerritoryImmovablesRegister = true := rfl
example : article2972_3QualifyingLandFileOpening .withoutCadastralSurvey true = true := rfl
example : article2972_3QualifyingLandFileOpening (.withCadastralSurvey false) true = false := rfl
example : article2972_4LandFileEntries [1, 2, 3] (· == 2) = [2] := rfl

example : article2978MayRequireConsolidation (.ownerOfSeveralUnimmatriculatedImmovables true)
    true true = true := rfl
example : article2978MayRequireConsolidation (.ownerOfSeveralUnimmatriculatedImmovables false)
    true true = false := rfl
example : article2978MayRequireConsolidation
    (.holderOfResourceDevelopmentRightsWithUnimmatriculatedSitus true false) true true =
    false := rfl
example : Article2978ApplicationFacts.hasRequiredContents ⟨true, true, true⟩ = true := rfl
example : Article2978ApplicationFacts.hasRequiredContents ⟨true, false, true⟩ = false := rfl

example : article2979NewLandFilesRequired true = true := rfl
example : Article2979DeclarationFacts.hasRequiredContents ⟨true, true, true, false⟩ = false := rfl
example : article2978Or2979RegistrarActions =
    [.recordsCorrespondenceBetweenOldAndNewFiles, .carriesOverRequiredEntries] := rfl
example : article2979_1EntryGoesInRegisterOfMentions true true true = true := rfl
example : article2979_1EntryGoesInRegisterOfMentions true false true = false := rfl

example : Article2980FilingSituation.fileDesignation (.ordinary (.personalRight .alphabetical)) =
    .personsNamedInApplication .alphabetical := rfl
example : Article2980FilingSituation.fileDesignation (.ordinary (.movableRealRight .grantorName)) =
    .movable .grantorName := rfl
example : Article2980FilingSituation.fileDesignation
    (.rightsUnderMovableLease true (.movableRealRight .chargedMovableDesignation)) = .namedLesseeOnly := rfl
example : Article2980FilingSituation.fileDesignation
    (.rightsUnderMovableLease false (.personalRight .numerical)) =
    .personsNamedInApplication .numerical := rfl
example : article2980RegistrationsInFile [1, 2, 3] (· != 2) = [1, 3] := rfl

end QuebecLaw.PublicationOfRights
