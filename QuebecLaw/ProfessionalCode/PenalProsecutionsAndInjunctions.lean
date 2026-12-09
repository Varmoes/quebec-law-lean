namespace QuebecLaw.ProfessionalCode.PenalProsecutionsAndInjunctions

inductive CorporateOffence where
  | section1881 | section18812 | section1882 | section18821 | section18822

inductive CorporateActor where
  | director | officer | representative | attorney | employee

/-- §188.3. The enumerations restrict the offence and the corporate role. -/
def corporateParticipantOffence (_offence : CorporateOffence) (_actor : CorporateActor)
    (legalPersonCommittedOffence authorizedEncouragedOrderedOrAdvised : Prop) : Prop :=
  legalPersonCommittedOffence ∧ authorizedEncouragedOrderedOrAdvised

inductive ProsecutionRoute where
  | ordersOwnRegulatedField
  | professionalActAuthorizedByConstitutingLawOrRegulation
  | activitySharedUnderSection37

def orderProsecutionAuthorized (boardOrExecutiveResolution penalProcedureRequirements
    qualifyingOffence orderMembersAllowed defendantIsOrderMember : Prop) :
    ProsecutionRoute → Prop
  | .ordersOwnRegulatedField =>
    boardOrExecutiveResolution ∧ penalProcedureRequirements ∧ qualifyingOffence ∧
      orderMembersAllowed
  | .professionalActAuthorizedByConstitutingLawOrRegulation | .activitySharedUnderSection37 =>
    boardOrExecutiveResolution ∧ penalProcedureRequirements ∧ qualifyingOffence ∧
      orderMembersAllowed ∧ ¬defendantIsOrderMember

def mustNotifyOtherAuthorizedOrders : ProsecutionRoute → Bool
  | .ordersOwnRegulatedField => false
  | _ => true

inductive SourceEdition where
  | french
  | english

/-- §189.0.1 excludes cases beyond the seventh anniversary in both archives.
    Calendar anniversaries are supplied by the caller. -/
def generalProsecutionTimely (filed discoveryThirdAnniversary offenceSeventhAnniversary : Int) :
    Prop :=
  filed ≤ discoveryThirdAnniversary ∧ filed ≤ offenceSeventhAnniversary

/-- §189.1 uses distinct outer limitation wording across the two archived editions. -/
def specialProsecutionTimely (filed discoveryThirdAnniversary offenceSeventhAnniversary : Int) :
    SourceEdition → Prop
  | .french => filed ≤ discoveryThirdAnniversary ∧ filed < offenceSeventhAnniversary
  | .english => generalProsecutionTimely filed discoveryThirdAnniversary offenceSeventhAnniversary

def specialProsecutionAuthorized (boardOrExecutiveResolution penalProcedureRequirements
    offenceUnderSection18718Or18821 : Prop) : Prop :=
  boardOrExecutiveResolution ∧ penalProcedureRequirements ∧ offenceUnderSection18718Or18821

/-- §§189.0.1 and 189.1. The certificate establishes the order's awareness, subject to rebuttal. -/
def secretaryAwarenessCertificateSufficient (attestsOrdersAwarenessDate contraryEvidence : Prop) :
    Prop :=
  attestsOrdersAwarenessDate ∧ ¬contraryEvidence

def fineBelongsToOrder (underSection188 orderHandledPenalProceedings : Prop) : Prop :=
  underSection188 ∧ orderHandledPenalProceedings

inductive WarrantApplicant where
  | orderSecretary | syndic | professionalInspectionInspector | qualifiedInvestigator

def warrantApplicationAuthorized (_role : WarrantApplicant)
    (specificallyNamedForCaseByBoardOrExecutive : Prop) : Prop :=
  specificallyNamedForCaseByBoardOrExecutive

def searchConductAuthorized (warrantIssued : Prop) : Prop := warrantIssued

def interlocutoryInjunctionApplicationPermitted (listedRepeatOffences penalProceedingsInstituted
    attorneyGeneralApplies orderAuthorizedByAttorneyGeneral boardOrExecutiveResolution :
    Prop) : Prop :=
  listedRepeatOffences ∧ penalProceedingsInstituted ∧
    (attorneyGeneralApplies ∨ (orderAuthorizedByAttorneyGeneral ∧ boardOrExecutiveResolution))

def finalInjunctionJudgmentRequired (finalPenalJudgmentPronounced pendingInjunctionApplication :
    Prop) : Prop :=
  finalPenalJudgmentPronounced ∧ pendingInjunctionApplication

end QuebecLaw.ProfessionalCode.PenalProsecutionsAndInjunctions
