import QuebecLaw.IndustrialAccidents.LegacyMiningClaims

namespace QuebecLaw.IndustrialAccidents.LegacyMiningClaims

example :
    preservedProcessingLaws (.underFormerIndemnitiesAct 19850818) =
      [.formerMiningIndemnitiesAct, .workersCompensationActAsAmendedBy479To483,
        .workersCompensationRegulations] := rfl

example : preservedProcessingLaws (.underFormerIndemnitiesAct 19850819) = [] := rfl

example :
    redirectMiningIndemnitiesReference .underSection576FirstParagraph .wholeAct (fun _ => none) =
      .section506Preservation := rfl

example :
    redirectMiningIndemnitiesReference .other .wholeAct (fun _ => none) = .currentAct := rfl

example :
    redirectMiningIndemnitiesReference .other (.provision "former") (fun _ => some "current") =
      .correspondingProvision "current" := rfl

example :
    redirectMiningIndemnitiesReference .other (.provision "unmapped") (fun _ => none) =
      .correspondencePending "unmapped" := rfl

end QuebecLaw.IndustrialAccidents.LegacyMiningClaims
