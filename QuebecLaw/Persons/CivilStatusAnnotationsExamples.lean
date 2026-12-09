import QuebecLaw.Persons.CivilStatusAnnotations

namespace QuebecLaw.Persons

example : article134AnnotationTargets (.death (some .civilUnion)) =
    [.birthAct, .civilUnionAct] := rfl
example : article135RequiredUpdate .divorceJudgment =
    .annotateEachPartysActs [.birthAct, .marriageAct] := rfl
example : article135RequiredUpdate .judgmentAnnullingDeclaratoryJudgmentOfDeath =
    .cancelAndEnsureRegistryCoherence .deathAct := rfl
example : article136NotationRequirementsMet (.judgment false) = false := rfl
example : article137InsertionDuty (.receivedCivilStatusAct false) = none := rfl
example : article137InsertionDuty
    .receivedJuridicalActAlteringOrReplacingCivilStatusActHeldByRegistrar =
    some .insertAndMakeNecessaryRegistryEntries := rfl
example : article137SemiAuthenticityNotationRequired true false = true := rfl
example : article138RegistrarMayRefuse true true true = false := rfl
example : article139RegistrarBarredWithoutCourtAuthorization true false = true := rfl
example : article140QuebecAuthenticatedTranslationRequired
    (.foreignCivilStatusOrJuridicalAct false) = true := rfl
example : article140QuebecAuthenticatedTranslationRequired
    (.indigenousCustomaryAdoptionCertificateOrRecognitionAct true) = false := rfl
example : article141RectificationOrInsertionOrderReservedToCourt false = true := rfl
example : article141CourtMayReview true false = false := rfl
example : article142CorrectionRule true true = .mandatoryClericalCorrection := rfl
example : article142CorrectionRule false true = .permissiveCorrectionToBirthActName := rfl
example : article143RegistrarMustReconstitute true = true := rfl

end QuebecLaw.Persons
