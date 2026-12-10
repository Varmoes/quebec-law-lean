namespace QuebecLaw.PublicService.Provisions139To205

/-- F-3.1.1 s. 125.1. Inquiry subjects. -/
def labourTribunalPublicServiceInquirySubject (coveredDecisionAffectingPublicServant
    reviewingImpartialityAndFairness reviewingStatutoryRecruitmentOrPromotionCompliance : Prop) : Prop
    :=
  (coveredDecisionAffectingPublicServant ∧ reviewingImpartialityAndFairness) ∨
    reviewingStatutoryRecruitmentOrPromotionCompliance

/-- F-3.1.1 s. 126. Rulemaking on ethics, discipline, post-employment, provisional relief and
    predecessor regulations. -/
def publicServiceRegulationAuthority (governmentRegulation treasuryAdvice coveredSubject : Prop) : Prop
    :=
  governmentRegulation ∧ treasuryAdvice ∧ coveredSubject

/-- F-3.1.1 s. 127. Recourse trigger and 30-day filing. -/
def unrepresentedPublicServantRecourseTimely (elapsedDays : Nat) (publicServant noCollectiveAgreement
    noActRecourseForMatter matterPrescribed filedBeforeLabourTribunal : Prop) : Prop :=
  elapsedDays ≤ 30 ∧ publicServant ∧ noCollectiveAgreement ∧ noActRecourseForMatter ∧ matterPrescribed ∧
    filedBeforeLabourTribunal

/-- F-3.1.1 s. 128. Draft publication and notice. -/
def publicServiceDraftRegulationPublicationComplies (publishedTextInGazette
    includesNoticeOfAdoptionAfter30Days : Prop) : Prop :=
  publishedTextInGazette ∧ includesNoticeOfAdoptionAfter30Days

/-- F-3.1.1 s. 129. Offence elements and fine range modeled. -/
def publicServiceSelectionFraudOffence (commitsFraud incitesFraud
    connectedToRecruitmentOrPromotionSelection : Prop) : Prop :=
  (commitsFraud ∨ incitesFraud) ∧ connectedToRecruitmentOrPromotionSelection

/-- F-3.1.1 s. 130. Offence elements and statutory fine range. -/
def publicServicePartisanWorkIntimidationOffence (usesIntimidationOrThreats
    inducesPublicServantToEngageInPartisanWork punishesPublicServantForRefusal : Prop) : Prop :=
  usesIntimidationOrThreats ∧ (inducesPublicServantToEngageInPartisanWork ∨
    punishesPublicServantForRefusal)

/-- F-3.1.1 s. 171. Administrative responsibility assigned to the Treasury Chair. -/
def publicServiceActAdministrationAssigned (officeIsTreasuryChair : Prop) : Prop :=
  officeIsTreasuryChair

/-- F-3.1.1 s. 125.1. A requested inquiry entails reporting to the chair. -/
def labourTribunalInquiryAndReportRequired (requestedByTreasuryChair : Prop) : Prop :=
  requestedByTreasuryChair

/-- F-3.1.1 s. 125.1. Publication is discretionary after a failure to comply within a reasonable time.
    -/
def labourTribunalInquiryReportMayBePublished
    (coveredDepartmentOrBodyFailedToComplyWithinReasonableTime : Prop) : Prop :=
  coveredDepartmentOrBodyFailedToComplyWithinReasonableTime

/-- F-3.1.1 s. 128. A later prescribed effective day replaces the default publication-plus-15 rule. -/
def publicServiceRegulationCommencementDay
    (gazettePublicationDay : Nat) (prescribedDay : Option Nat) : Nat :=
  max (gazettePublicationDay + 15) (prescribedDay.getD (gazettePublicationDay + 15))

/-- F-3.1.1 s. 129. Statutory fine range in dollars. -/
def publicServiceSelectionFraudFineInRange (dollars : Nat) : Prop :=
  700 ≤ dollars ∧ dollars ≤ 2800

/-- F-3.1.1 s. 130. Statutory fine range in dollars. -/
def publicServicePartisanWorkIntimidationFineInRange (dollars : Nat) : Prop :=
  700 ≤ dollars ∧ dollars ≤ 7000

end QuebecLaw.PublicService.Provisions139To205
