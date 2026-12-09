/-! Partial Courts of Justice Act sections 140 through 147. -/
namespace QuebecLaw.CourtsOfJustice.CourtOfQuebecOfficersAndRules

inductive ReportRequester where
  | justiceMinister | chiefJudge | seniorAssociateChiefJudge | other
  deriving DecidableEq

inductive RecordingAct where
  | appearance | answerToSummons | defaultOfSummonedPerson
  deriving DecidableEq

def clerkIsRecordsCustodian (isClerk : Prop) : Prop := isClerk

/-- Section 142. The French list expressly includes recording appearances. -/
def clerkMayRecordFrench (noJudgePresentOrAble : Prop) (_ : RecordingAct) : Prop :=
  noJudgePresentOrAble

/-- Section 142. The English list expressly mentions answer and default. -/
def clerkMayRecordExpressEnglish (noJudgePresentOrAble : Prop) (act : RecordingAct) : Prop :=
  noJudgePresentOrAble ∧ act ≠ .appearance

def clerkDeemedJusticeOfPeace (performingSection142Functions criminalOrPenalMatter : Prop) :
    Prop := performingSection142Functions ∧ criminalOrPenalMatter

inductive LocalDistrict where
  | montreal | quebec | other
  deriving DecidableEq

/-- Section 146. Local amendments or replacements apply only in the appointing district. -/
def localRegulationChangeAllowed (appointingDistrict : LocalDistrict)
    (eligibleJudges votesFor : Nat)
    (eligibleLocalElectorate approvedConsultationMethod appliesOnlyInAppointingDistrict : Prop) :
    Prop :=
  appointingDistrict ≠ .other ∧ eligibleJudges < 2 * votesFor ∧ votesFor ≤ eligibleJudges ∧
    eligibleLocalElectorate ∧ approvedConsultationMethod ∧ appliesOnlyInAppointingDistrict

/-- Section 147. Publication must be readily accessible to the public. -/
def criminalOrPenalPublicationCompliant (publishedInGazette easilyAccessibleToPublic : Prop) :
    Prop := publishedInGazette ∧ easilyAccessibleToPublic

def otherRegulationAdoptionCompliant (adoptedInAccordanceWithCivilProcedureCode : Prop) :
    Prop := adoptedInAccordanceWithCivilProcedureCode


/-- Section 140. Clerk may delegate to staff only acts that require neither judicial nor discretionary power. -/
def delegatedClericalActAllowed
    (clerkDesignatedStaff actsInPlaceOfClerkOrDeputy judicialPower discretionaryPower : Prop) : Prop :=
  clerkDesignatedStaff ∧ actsInPlaceOfClerkOrDeputy ∧ ¬ judicialPower ∧ ¬ discretionaryPower

/-- Section 141. Clerk holds archives and reports administrative proceedings and information when requested by specified authorities. -/
def clerkReportRequired
    (requester : ReportRequester) : Prop :=
  requester ≠ .other

/-- Section 142. Clerk may adjourn without an available judge to another session day or later judicially fixed date. Recording and justice-of-peace deemed status modeled separately. -/
def clerkAdjournmentAllowed
    (noJudgePresentOrAble anotherSessionDay laterDateFixedByJudge : Prop) : Prop :=
  noJudgePresentOrAble ∧ (anotherSessionDay ∨ laterDateFixedByJudge)

/-- Section 143. Sheriffs are court officers. -/
def sheriffIsCourtOfficer
    (isSheriff : Prop) : Prop :=
  isSheriff

/-- Section 144. Constables in office in the sitting district are court officers. -/
def constableIsCourtOfficer
    (constableInOfficeWithinSittingDistrict : Prop) : Prop :=
  constableInOfficeWithinSittingDistrict

/-- Section 145. Court bailiff must act on judicial request, without special appointment. -/
def bailiffMustActAsConstable
    (isCourtBailiff judgeRequiresActingAsConstable : Prop) : Prop :=
  isCourtBailiff ∧ judgeRequiresActingAsConstable

/-- Section 146. Majority adoption in the division or Unified Family Tribunal for one or more districts. Separate predicate records local amendment or replacement. -/
def districtRegulationAdoptionAllowed
    (eligibleJudges votesFor districts : Nat) (qualifiedElectorate approvedConsultationMethod necessaryForJurisdiction : Prop) : Prop :=
  eligibleJudges < 2 * votesFor ∧ votesFor ≤ eligibleJudges ∧ 1 ≤ districts ∧ qualifiedElectorate ∧ approvedConsultationMethod ∧ necessaryForJurisdiction

/-- Section 147. Criminal or penal regulation enters into force fifteen days after Gazette publication, with public accessibility and separate civil procedure adoption rule. -/
def criminalOrPenalRegulationInForce
    (daysAfterGazettePublication : Nat) (publishedInGazette : Prop) : Prop :=
  publishedInGazette ∧ 15 ≤ daysAfterGazettePublication

end QuebecLaw.CourtsOfJustice.CourtOfQuebecOfficersAndRules
