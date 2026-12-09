namespace QuebecLaw.CourtsOfJustice.AdministrativePeaceJusticePowers

inductive Forum where
  | courtOfQuebec
  | superiorCourt
  | municipalCourt
  deriving DecidableEq

inductive JusticeClass where
  | classOne
  | classTwo
  deriving DecidableEq

/-- Legal categories appearing in Schedule IV. -/
inductive Authority where
  | receiveInformationOrSuretyDeclaration
  | issueSummons
  | issueWitnessSummons
  | authorizeServiceMethod
  | consentAdjournment
  | authorizeRemoteAppearance
  | endorseArrestWarrant
  | receiveSeizureReportOrOrderDetentionOrReturn
  | ruleOnOtherUncontestedSeizedPropertyApplication
  | determineYouthNoticeRecipient
  | declarePrescriptionInterrupted
  | validateIrregularService
  | reduceWitnessServicePeriod
  | ruleOnAppearanceNoticeOrUndertaking
  | dischargeUnderSection519
  | detentionAndCommittalUnderSection515
  | tryDefaultAndRenderJudgment
  | exerciseDefaultDivisionJudgePower
  | rectifyDefaultJudgment
  | orderDispositionUnderArticle222
  | decideRevocationApplication
  | orderCostReduction
  deriving DecidableEq

/-- True where the power is listed for both classes in all three forums. -/
private def commonAuthority : Authority → Bool
  | .receiveInformationOrSuretyDeclaration | .issueSummons | .issueWitnessSummons => true
  | _ => false

private def municipalClassOneAdditional : Authority → Bool
  | .authorizeServiceMethod | .consentAdjournment | .endorseArrestWarrant
  | .reduceWitnessServicePeriod | .ruleOnAppearanceNoticeOrUndertaking => true
  | _ => false

private def classTwoCommonAdditional : Authority → Bool
  | .authorizeRemoteAppearance | .receiveSeizureReportOrOrderDetentionOrReturn
  | .ruleOnOtherUncontestedSeizedPropertyApplication | .declarePrescriptionInterrupted
  | .validateIrregularService | .tryDefaultAndRenderJudgment
  | .exerciseDefaultDivisionJudgePower | .rectifyDefaultJudgment => true
  | _ => false

/-- Express Schedule IV classification before the stated conditions and exclusions. -/
def expresslyListed (forum : Forum) (rank : JusticeClass) (authority : Authority) : Bool :=
  commonAuthority authority ||
    match forum, rank with
    | .municipalCourt, .classOne => municipalClassOneAdditional authority
    | .municipalCourt, .classTwo =>
      municipalClassOneAdditional authority || classTwoCommonAdditional authority
    | .courtOfQuebec, .classOne | .superiorCourt, .classOne =>
      authority == .dischargeUnderSection519
    | .courtOfQuebec, .classTwo | .superiorCourt, .classTwo =>
      municipalClassOneAdditional authority || classTwoCommonAdditional authority ||
        authority == .determineYouthNoticeRecipient ||
        authority == .dischargeUnderSection519 ||
        authority == .detentionAndCommittalUnderSection515

/-- The four express exclusions when exercising the specified default-proceeding powers. -/
def excludedInDefaultProceeding : Authority → Bool
  | .validateIrregularService | .orderDispositionUnderArticle222
  | .decideRevocationApplication | .orderCostReduction => true
  | _ => false

/-- Facts needed for the restrictions stated in the Schedule itself.
    The governing statutes and appointment supply additional legal requirements. -/
structure Circumstances where
  exercisingDefaultProceedingPowers : Bool := false
  allPartiesConsent : Bool := false
  witnessIsMinisterDeputyMinisterOrJudge : Bool := false
  correctionWithinArticle243ParagraphOne : Bool := false
  correctionUnfavourableToDefendant : Bool := false

private def expressConditionsSatisfied (facts : Circumstances) : Authority → Bool
  | .consentAdjournment => facts.allPartiesConsent
  | .reduceWitnessServicePeriod => !facts.witnessIsMinisterDeputyMinisterOrJudge
  | .rectifyDefaultJudgment =>
    facts.exercisingDefaultProceedingPowers && facts.correctionWithinArticle243ParagraphOne &&
      !facts.correctionUnfavourableToDefendant
  | .exerciseDefaultDivisionJudgePower => facts.exercisingDefaultProceedingPowers
  | _ => true

/-- Classifies an expressly listed authority under Schedule IV. -/
def listedAuthorityApplies (forum : Forum) (rank : JusticeClass)
    (authority : Authority) (facts : Circumstances) : Bool :=
  expresslyListed forum rank authority && expressConditionsSatisfied facts authority &&
    !(facts.exercisingDefaultProceedingPowers && excludedInDefaultProceeding authority)

/-- An otherwise permitted incidental or complementary act is anchored to an applicable
    express authority. Supply any exclusion and the relationship as legal findings. -/
def incidentalAuthorityApplies (forum : Forum) (rank : JusticeClass)
    (anchor : Authority) (facts : Circumstances)
    (incidentalOrComplementary otherwiseExcluded : Bool) : Bool :=
  listedAuthorityApplies forum rank anchor facts && incidentalOrComplementary && !otherwiseExcluded

end QuebecLaw.CourtsOfJustice.AdministrativePeaceJusticePowers
