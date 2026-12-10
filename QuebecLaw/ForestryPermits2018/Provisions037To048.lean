namespace QuebecLaw.ForestryPermits2018.Provisions037To048

/-- Dates are calendar dates expressed as YYYYMMDD. Verify the applicable edition independently. -/
structure Context where
  date : Nat
  originalEditionApplies : Prop

def effective (c : Context) : Prop :=
  c.originalEditionApplies ∧ 20180816 ≤ c.date

def petroleumClauseEffective (c : Context) : Prop :=
  effective c ∧ 20180920 ≤ c.date

def duesPayable (c : Context) (billingDateReached permitDirectionsTriggerPayment : Prop) : Prop :=
  effective c ∧ (billingDateReached ∨ permitDirectionsTriggerPayment)

inductive PermittedModification
  | location
  | volumeOrQuantity
  | speciesOrGroups
  | activityConditions

def mayApplyToModify (c : Context) (_condition : PermittedModification)
    (permitUnderChapterIII : Prop) : Prop :=
  effective c ∧ permitUnderChapterIII

structure ModificationApplication where
  writtenToMinister : Prop
  permitNumberAndActivityProvided : Prop
  identityAndApplicableContactInformationProvided : Prop
  changesDescribed : Prop

def modificationApplicationMeetsRequirements (c : Context) (a : ModificationApplication) : Prop :=
  effective c ∧ a.writtenToMinister ∧ a.permitNumberAndActivityProvided ∧
    a.identityAndApplicableContactInformationProvided ∧ a.changesDescribed

def modificationBarredForUnpaidDues (c : Context) (duesAtApplicationPaid : Prop) : Prop :=
  effective c ∧ ¬ duesAtApplicationPaid

inductive RevisableCondition
  | location
  | volumeOrQuantity
  | speciesOrGroups
  | destination

def mayRevise (c : Context) (_condition : RevisableCondition)
    (statutoryFiveYearReviewOrCutChange opportunityForObservations
     qualifyingPermit duringTermOrAtRenewal : Prop) : Prop :=
  effective c ∧ statutoryFiveYearReviewOrCutChange ∧ opportunityForObservations ∧
    qualifyingPermit ∧ duringTermOrAtRenewal

def renewalEntitlementConditions (c : Context)
    (duesPaid termsStandardsActAndRegulationsRespected sufficientAllowableCut
     timberSupplyPermit : Prop) (harvested permitTotal : Nat) : Prop :=
  effective c ∧ duesPaid ∧ termsStandardsActAndRegulationsRespected ∧
    sufficientAllowableCut ∧ (timberSupplyPermit → permitTotal ≤ 2 * harvested)

def mayRefuseRenewalForCessation (c : Context) (plantMonths holderMonths : Nat) : Prop :=
  effective c ∧ (6 ≤ plantMonths ∨ 6 ≤ holderMonths)

def mayAddRenewalConditions (c : Context) (atRenewal publicInterestWarrants : Prop) : Prop :=
  effective c ∧ atRenewal ∧ publicInterestWarrants

inductive Purpose
  | publicUtility
  | mining
  | petroleum
  | development
  | experimentOrResearch
  deriving DecidableEq

/-- Section 45. The activity's factual connection to the selected purpose is verified. -/
def chapterIVApplies (c : Context) (purpose : Purpose)
    (statutoryActivityForPurposeEstablished : Prop) : Prop :=
  effective c ∧ statutoryActivityForPurposeEstablished ∧
    (purpose = .petroleum → 20180920 ≤ c.date)

structure Eligibility where
  carriesOutRequiredPublicUtilityActivity : Prop
  holdsMiningRights : Prop
  holdsPetroleumSection15Right : Prop
  stateLandLeaseForResortOrRoughShelterAndCompletesInstallations : Prop
  otherwiseAuthorizedByActForDevelopment : Prop
  associationAndQualifyingResearchProjectEstablished : Prop

/-- Section 46. Eligibility and the decision to issue the permit are distinct. -/
def eligible (c : Context) (purpose : Purpose) (e : Eligibility) : Prop :=
  effective c ∧ match purpose with
    | .publicUtility => e.carriesOutRequiredPublicUtilityActivity
    | .mining => e.holdsMiningRights
    | .petroleum => 20180920 ≤ c.date ∧ e.holdsPetroleumSection15Right
    | .development =>
        e.stateLandLeaseForResortOrRoughShelterAndCompletesInstallations ∨
        e.otherwiseAuthorizedByActForDevelopment
    | .experimentOrResearch => e.associationAndQualifyingResearchProjectEstablished

structure PermitApplication where
  writtenToMinister : Prop
  applicantDetailsProvided : Prop
  activityDetailsProvided : Prop
  destinationProvidedIfKnown : Prop
  miningDescriptionAndProof : Prop
  petroleumDescriptionAndProof : Prop
  researchProjectDescription : Prop
  thirdPartyIdentityProvidedIfKnown : Prop

/-- Section 47, second paragraph, subparagraph 4. Only this application
    requirement is delayed by s. 60. -/
def petroleumApplicationDetailsRequired (c : Context) (purpose : Purpose) : Prop :=
  petroleumClauseEffective c ∧ purpose = .petroleum

def permitApplicationMeetsRequirements (c : Context) (purpose : Purpose)
    (a : PermitApplication) : Prop :=
  effective c ∧ a.writtenToMinister ∧ a.applicantDetailsProvided ∧ a.activityDetailsProvided ∧
    a.destinationProvidedIfKnown ∧ a.thirdPartyIdentityProvidedIfKnown ∧
    (purpose = .mining → a.miningDescriptionAndProof) ∧
    (petroleumApplicationDetailsRequired c purpose → a.petroleumDescriptionAndProof) ∧
    (purpose = .experimentOrResearch → a.researchProjectDescription)

structure MinisterialRequirements where
  engineerApprovedAssessmentRequired : Prop
  engineerApprovedAssessmentProvided : Prop
  scalingRequired : Prop
  scaledUnderSection70 : Prop
  engineerApprovedPrescriptionRequired : Prop
  engineerApprovedPrescriptionProvided : Prop

def meetsMinisterialRequirements (c : Context) (m : MinisterialRequirements) : Prop :=
  effective c ∧
    (m.engineerApprovedAssessmentRequired → m.engineerApprovedAssessmentProvided) ∧
    (m.scalingRequired → m.scaledUnderSection70) ∧
    (m.engineerApprovedPrescriptionRequired → m.engineerApprovedPrescriptionProvided)

def mayRefuseIssueForPriorPermit (c : Context)
    (priorSection73Permit suspended cancelled refusedAtRenewal publicUtilityPurpose : Prop) : Prop :=
  effective c ∧ priorSection73Permit ∧
    (suspended ∨ cancelled ∨ (refusedAtRenewal ∧ ¬ publicUtilityPurpose))

end QuebecLaw.ForestryPermits2018.Provisions037To048
