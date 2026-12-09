import QuebecLaw.LabourCode.CertificationProcedure

namespace QuebecLaw.LabourCode

example : certificationNoticePostingCompliant true true 4 = false := by decide
example : laterCertificationPetitionBarred true true 1 1 = false := by decide
example : laterCertificationPetitionBarred true true 1 2 = true := by decide
example : certificationOfficerRoute false .unitAndPeople false false 7 20 =
    .conductSingleAssociationBallot := by decide
example : certificationOfficerRoute false .unitAndPeople false false 10 20 =
    .conductSingleAssociationBallot := by decide
example : section28SingleAssociationBallotOutcome 10 20 = .reportReasonsForNoCertification := by decide
example : section28SingleAssociationBallotOutcome 11 20 = .certifyImmediatelyInWriting := by decide
example : certificationOfficerRoute false .unitOnly true true 11 20 =
    .certifyAndReportIndividualDisagreement := by decide
example : certificationOfficerRoute true .unitAndPeople false false 10 20 =
    .conductSecretBallotUnder37 := by decide
example : partialUnitCertificationBarsNegotiationNotice
    .certifyAndReportPartialUnitDisagreement false = true := by decide
example : section29OfficerCertificationBar false true = true := by decide
example : section31TribunalCertificationBar false = false := by decide
example : certificationTribunalInterestedParty .representativeCharacter true false false =
    false := by decide
example : certificationRecordIncludes .exhibitOrDocumentIdentifiesEmployeeAffiliation =
    false := by decide
example : certificationMembershipDisclosureProhibited true .tribunalStaff = false := by decide
example : certificationMembershipRecipientBoundToSecrecy true = true := by decide
example : CertificationMembershipFacts.recognized ⟨true, true, true, 199, true, true⟩ =
    false := by decide
example : CertificationMembershipFacts.recognized ⟨true, true, true, 200, true, true⟩ =
    true := by decide

end QuebecLaw.LabourCode
