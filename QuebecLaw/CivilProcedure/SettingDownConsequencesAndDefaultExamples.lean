import QuebecLaw.CivilProcedure.SettingDownConsequencesAndDefault

open QuebecLaw.CivilProcedure

example : article176SettingDownDisposition true true = .inadmissible := rfl
example : article177PresumedDiscontinuance false (some 30) = false := rfl
example : article177PresumedDiscontinuance false (some 31) = true := rfl
example : article177PresumedDiscontinuance false none = true := rfl
example : article178ClerkMustNotifyTrialDate true true false = false := rfl
example : article178NoticeTimingCompliant false true true = true := rfl
example : article178NonReceiptGroundNotBarred false true = false := rfl
example : article179LawyerMustProvideEvidence true true true = false := rfl
example : article180NoticeRoute (.noAnswer true) = .attorneyGeneralOneMonthBeforeSettingDown := rfl
example : article180NoticeRoute .failedToDefendInTime = .defendantFiveDaysBeforeTrial := rfl
example : article181SpecialClerkDefaultRoute false true false =
    .onApplicationExhibitsAndAffidavit := rfl
example : article181SpecialClerkDefaultRoute false false true =
    .outsideSpecialClerkJurisdiction := rfl
example : article182EvidenceActionPermitted .defendantCallsWitness = false := rfl
example : article182EvidenceActionPermitted .defendantCrossExaminesPlaintiffWitness = true := rfl
example : article183PartialDefaultRoute true true true = .proceedAgainstAllUnderProtocol := rfl
example : article183PartialDefaultRoute true false true = .mayProceedFirstAgainstDefaulters := rfl
