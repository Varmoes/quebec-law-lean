import QuebecLaw.Persons.BirthAndUnionRecords

namespace QuebecLaw.Persons

example : article111BirthAttestationCompliant true ⟨true, true, false⟩ true true true = false := rfl
example : article112CopyDeliveryCompliant true false = false := rfl
example : article113BirthDeclarationCompliant true true 30 = true := rfl
example : article113BirthDeclarationCompliant true true 31 = false := rfl
example : article113SurrogacyDocumentsCompliant true (.deathBeforeExpressionOfWill true) = true := rfl
example : article113SurrogacyDocumentsCompliant false (.statementOfConsent541_9 true) = false := rfl
example : article113_1BirthParentMustDeclareOwnFiliation true true = false := rfl
example : article114FiliationDeclarationPermitted (.deFactoSpouse true true false true) = false := rfl
example : article114FiliationDeclarationPermitted (.anotherPerson true) = true := rfl
example : article114DeFactoAffidavitTiming false (some 300) = true := rfl
example : article114DeFactoAffidavitTiming false (some 301) = false := rfl
example : article114SummaryInvestigationRequired true = true := rfl
example : article115Designation .mother true = .parent := rfl
example : article115BirthDeclarationFields ⟨true, true, true⟩ true true false true true true =
    false := rfl
example : article116CustodianMustDeclare true true = true := rfl
example : article116DeclarationCompliant true 31 true true true true = false := rfl
example : article116CustodianSurrogacyDocuments (.noAccess true)
    (.incapacityBeforeExpressionOfWill true) = true := rfl
example : article116RegistrarMayObtainAuthenticCopy (.noAccess true) = true := rfl
example : article116_1SexEntryConditionPermitted true = false := rfl
example : article117RegistrarDeterminationRequired true = true := rfl
example : article117DeterminationBasis true false = false := rfl
example : article118MarriageDeclarationCompliant true true 30 = true := rfl
example : article118MarriageDeclarationCompliant true true 31 = false := rfl
example : article119MarriageDeclarationFields ⟨true, true, true, true, true, false, true⟩ =
    false := rfl
example : article120MarriageDeclarationAdditionalFields false false true true true false = false := rfl
example : article121DeclarationSigned true true false = false := rfl
example : article121_1CivilUnionDeclarationCompliant true true false = false := rfl
example : article121_2CivilUnionDeclarationFields ⟨true, true, true, true, true, true, true⟩
    true false = false := rfl
example : article121_3DeclarationSigned true true true = true := rfl

end QuebecLaw.Persons
