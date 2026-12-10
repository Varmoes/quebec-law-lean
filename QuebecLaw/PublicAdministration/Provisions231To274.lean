namespace QuebecLaw.PublicAdministration.Provisions231To274

def frenchBudgetDestinations : List (String × String) :=
  [("A-2.1", "6"), ("A-3.01", "2"), ("A-21.1", "Schedule"), ("C-2", "20.4"),
    ("M-30", "3.0.4"), ("N-1.1", "39.0.1"), ("V-5.01", "4")]

def frenchBudgetReplacements : List (String × String) :=
  [("aux prévisions budgétaires déposées", "au budget de dépenses déposé"),
    ("les prévisions budgétaires déposées", "le budget de dépenses déposé"),
    ("les prévisions budgétaires soumises", "le budget de dépenses soumis"),
    ("les prévisions budgétaires", "le budget de dépenses")]

def financialReferenceDestinations : List (String × String) :=
  [("C-19", "29.9.2"), ("C-27.1", "14.7.2"), ("M-28", "10.2"), ("M-28", "11.5")]

def governmentReferenceDestinations : List (String × String) :=
  [("A-28", "3"), ("A-29", "19"), ("A-29", "19.1"), ("S-4.2", "432")]

inductive ContractingBody
  | chiefElectoralOfficer
  | commissionDeLaRepresentation
  | publicProtector
  | auditorGeneral

def contractingAuthority : ContractingBody → String × String
  | .chiefElectoralOfficer => ("E-3.3", "488.1")
  | .commissionDeLaRepresentation => ("E-3.3", "540.1")
  | .publicProtector => ("P-32", "35.2")
  | .auditorGeneral => ("V-5.01", "61")

/-- Section 239. French wording substitutions in the seven operative integrated destinations. -/
def frenchBudgetReplacementApplies
    (chapter provision original replacement : String) : Prop :=
   (chapter, provision) ∈ frenchBudgetDestinations ∧ (original, replacement) ∈ frenchBudgetReplacements

/-- Section 240. Replaces A-6 references by A-6.01 at four destinations. -/
def financialAdministrationReferenceReplacementApplies
    (chapter provision : String) (referenceToFormerFinancialAdministrationAct : Prop) : Prop :=
  (chapter, provision) ∈ financialReferenceDestinations ∧ referenceToFormerFinancialAdministrationAct

/-- Section 241. Replaces Government with Conseil du trésor at four named destination sections. -/
def governmentReferenceReplacementApplies
    (chapter provision : String) (referenceToGovernment : Prop) : Prop :=
  (chapter, provision) ∈ governmentReferenceDestinations ∧ referenceToGovernment

/-- Section 243. Continues regulations made under the five specified former A-6 provisions. -/
def formerRegulationDeemedUnderAct
    (enablingSection : String) : Prop :=
  enablingSection ∈ (["25", "49", "49.1", "49.3.2", "49.6"] : List String)

/-- Section 244. Deems former s. 49.4 policies under s. 61. -/
def formerPolicyDeemedUnderSection61
    (adoptedUnderFormerSection49_4 : Prop) : Prop :=
  adoptedUnderFormerSection49_4

/-- Section 245. Deems former s. 49.5.1 directory under s. 62. -/
def formerSpecialtyDirectoryDeemedUnderSection62
    (establishedUnderFormerSection49_5_1 : Prop) : Prop :=
  establishedUnderFormerSection49_5_1

/-- Section 246. Carries over registration for continuing specialties. -/
def supplierRegistrationCarriesOver
    (registeredInOldSpecialtyOnEveOfRegulationCommencement specialtyInNewDirectory : Prop) : Prop :=
  registeredInOldSpecialtyOnEveOfRegulationCommencement ∧ specialtyInNewDirectory

/-- Section 247. Deems four contract regulation authorities under their corresponding Acts. -/
def contractRegulationAuthority
    (body : ContractingBody) (chapter provision : String) : Prop :=
  contractingAuthority body = (chapter, provision)

/-- Section 250. Deeming of directives, policies and decisions under repealed A-6 or F-3.1.1 provisions. -/
def formerDecisionDeemedUnderAct
    (decisionOfConseilOrChair madeUnderRepealedProvisionOfFormerActs : Prop) : Prop :=
  decisionOfConseilOrChair ∧ madeUnderRepealedProvisionOfFormerActs

/-- Section 251. Corresponding applicable statutory references substitute in existing instruments. -/
def formerReferenceReadAsCorrespondingProvision
    (referenceInRegulationOrderOrOtherDocument formerA6OrF3_1_1Provision correspondingA6_01ProvisionApplies : Prop) : Prop :=
  referenceInRegulationOrderOrOtherDocument ∧ formerA6OrF3_1_1Provision ∧ correspondingA6_01ProvisionApplies

/-- Section 252. Chair of Conseil du trésor administers the Act. -/
def chairResponsibleForAdministration
    (actorChairsConseilDuTresor : Prop) : Prop :=
  actorChairsConseilDuTresor

/-- Section 253. Deadline of October 1, 2005 for report by the chair. -/
def governmentReportTimely
    (date : Nat) : Prop :=
  date ≤ 20051001

/-- Section 254. Tabling deadline before April 1, 2001. -/
def firstStrategicPlanTabledTimely
    (firstPlanOfBodyUnderChapterII : Prop) (date : Nat) : Prop :=
  firstPlanOfBodyUnderChapterII ∧ date < 20010401

end QuebecLaw.PublicAdministration.Provisions231To274
