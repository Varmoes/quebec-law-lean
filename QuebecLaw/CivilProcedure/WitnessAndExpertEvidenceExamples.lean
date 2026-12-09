import QuebecLaw.CivilProcedure.WitnessAndExpertEvidence

namespace QuebecLaw.CivilProcedure

example : article275CertificateImmediatelyEnforceable true = true := rfl
example : article276CompetencePresumed true = false := rfl
example : article277PreTestimonyRequirements true false true true true = true := rfl
example : article277OathRefusalConstitutesContempt true false = false := rfl
example : article278DirectExaminationMayBeRestricted .courtFindsViolenceContext false true = false :=
  rfl
example : article279MayRequestWitnessIsolation true false = false := rfl
example : article279ProtectedTestimonyAvailable (.party true) = true := rfl
example : article279RemoteTechnologyRequirements false false true = false := rfl
example : article280DirectQuestionAllowed true false true true true = false := rfl
example : article281CallingPartyMayAttackCredibility false true true false = false := rfl
example : article282SpousalCommunicationProtected true false = false := rfl
example : article283PublicInterestNondisclosure true true true false = false := rfl
example : article284ProfessionalSecrecyBarsCompulsion true true = false := rfl
example : article285AnswerUsableAgainstWitness .perjuryProsecution = true := rfl
example : article285AnswerUsableAgainstWitness .other = false := rfl
example : article286CopyHasOriginalProbativeForce true = true := rfl
example : article287EvidenceDeemedIdentified true true = false := rfl
example : article288RefusalConstitutesContempt false true true = true := rfl
example : article289ReattendanceDay 5 (some 7) = 7 := rfl
example : article290SupportPersonPermitted true true = true := rfl
example : article291LocationPermitted (.adultResidenceConfinementOrOtherSuitablePlace true true false)
    = false := rfl
example : article291AttendanceRequirements true false false false false true = false := rfl
example : article292OtherPartyResponseAvailable .examineOutsideCourtPresence true false = false := rfl
example : article293ExpertReportAdmissible false false true = true := rfl
example : article294ExaminingOwnJointOrCourtExpertAllowed (.otherPurpose false) = false := rfl
example : article294TrialObjectionAllowed .bias false = false := rfl

end QuebecLaw.CivilProcedure
