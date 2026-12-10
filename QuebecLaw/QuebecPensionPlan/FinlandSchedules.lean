namespace QuebecLaw.QuebecPensionPlan.FinlandSchedules

/-- Verify the original amendment protocol, its commencement and the applicable domestic rules. -/
def inApplicableEdition (verified rule : Prop) : Prop :=
  verified ∧ rule

/-- O.C. 991-98, Schedule 1, art. 1. Replacement definition includes cash, in-kind and supplementary benefits. -/
def benefitDefinition (providedByApplicableLegislation cashOrInKindBenefit relatedSupplementOrIncrease : Prop) : Prop :=
  providedByApplicableLegislation ∧ (cashOrInKindBenefit ∨ relatedSupplementOrIncrease)

/-- O.C. 991-98, Schedule 1, art. 2. Finnish health insurance is covered except mother’s, father’s and parent’s allowances. -/
def finnishHealthInsuranceScope (healthInsuranceScheme parentalAllowanceKind : Prop) : Prop :=
  healthInsuranceScheme ∧ ¬ parentalAllowanceKind

/-- O.C. 991-98, Schedule 1, art. 3. Residual personal scope based on current or past subjection to either party’s legislation or acquired entitlements. -/
def residualPersonalScope (subjectNowOrPreviously acquiredEntitlement : Prop) : Prop :=
  subjectNowOrPreviously ∨ acquiredEntitlement

/-- O.C. 991-98, Schedule 1, art. 4. Equal treatment under either party’s law, with residence qualification for Finnish law. -/
def sameTreatment (coveredPerson residesInEitherTerritory contraryAgreementProvision : Prop) (finnishLegislation : Bool) : Prop :=
  coveredPerson ∧ ¬ contraryAgreementProvision ∧ (finnishLegislation = true → residesInEitherTerritory)

/-- O.C. 991-98, Schedule 1, art. 5. Continued origin coverage for qualifying assignment before expiry of 36 months. -/
def temporaryAssignmentCoverage (originLegislationAndEmployment sameOrAffiliatedEmployer temporaryOtherTerritory : Prop) (completedMonths : Nat) : Prop :=
  originLegislationAndEmployment ∧ sameOrAffiliatedEmployer ∧ temporaryOtherTerritory ∧ completedMonths < 36

/-- O.C. 991-98, Schedule 1, art. 6. Designated institutions added alongside competent authorities. -/
def articleTenAuthority (competentAuthorities designatedInstitutions : Prop) : Prop :=
  competentAuthorities ∨ designatedInstitutions

/-- O.C. 991-98, Schedule 1, art. 7. Exact proportion for the future-period amount when replaced art. 13(2) or (3) applies. -/
def futurePeriodFinnishBenefitProportion (benefitPart fullFuturePeriodBase finnishInsuranceMonths : Nat) : Prop :=
  benefitPart * 480 = fullFuturePeriodBase * finnishInsuranceMonths

/-- O.C. 991-98, Schedule 1, art. 8. Excludes art. 15(a) for a stay undertaken to receive available in-kind benefits. -/
def plannedCareException (stayToReceiveBenefits benefitsAvailableInOtherTerritory : Prop) : Prop :=
  stayToReceiveBenefits ∧ benefitsAvailableInOtherTerritory

/-- O.C. 991-98, Schedule 1, art. 9. Where both parties’ exposure criterion is met, the latter party refers the claim to the former if its own law cannot grant benefits. -/
def lastExposurePartyReferral (exposedUnderBothLaws noBenefitUnderLatterLaw : Prop) : Prop :=
  exposedUnderBothLaws ∧ noBenefitUnderLatterLaw

/-- O.C. 991-98, Schedule 1, art. 10. Health chapter insured-person gate and exclusion. -/
def insuredForHealthChapter (entitledUnderOtherPartyImmediatelyBeforeDeparture personOrFamilyExcludedUnder8Or9 : Prop) : Prop :=
  entitledUnderOtherPartyImmediatelyBeforeDeparture ∧ ¬ personOrFamilyExcludedUnder8Or9

/-- O.C. 991-98, Schedule 1, art. 11. Ends entitlement to former party benefits after the specified date. -/
def formerPartyBenefitsEnd (articleTwentyEffectiveDateReached : Prop) : Prop :=
  articleTwentyEffectiveDateReached

/-- O.C. 991-98, Schedule 1, art. 12. Expanded temporary stay categories under replaced art. 21(2). -/
def additionalArticle21Groups (assignedWorker registeredStudentAtPlaceOfStay universityOrPostUniversityResearch programTrainingPlacement : Prop) : Prop :=
  assignedWorker ∨ registeredStudentAtPlaceOfStay ∨ universityOrPostUniversityResearch ∨ programTrainingPlacement

/-- O.C. 991-98, Schedule 1, art. 13. Spouse added alongside dependants in agreement art. 22. -/
def article22AccompanyingFamily (spouse dependant : Prop) : Prop :=
  spouse ∨ dependant

/-- O.C. 991-98, Schedule 1, art. 14. Includes spouse or dependant in amended agreement art. 23. -/
def article23FamilyStatus (spouse dependant : Prop) : Prop :=
  spouse ∨ dependant

/-- O.C. 991-98, Schedule 1, art. 15. Providing institution bears cost of covered in-kind benefits. -/
def inKindBenefitCostBearer (providesCoveredInKindBenefits : Prop) : Prop :=
  providesCoveredInKindBenefits

/-- O.C. 991-98, Schedule 1, art. 16. For a qualifying suspended claim, keeps prior calculation for earlier periods and allows later recalculation only if more advantageous. -/
def pendingClaimBenefit (preCommencement : Bool) (oldAmount amendedAmount : Nat) : Nat :=
  if preCommencement then oldAmount else max oldAmount amendedAmount

/-- O.C. 991-98, Schedule 1, art. 17. Commencement fixed by exchange of letters and protocol ends with agreement. -/
def protocolDates (verifiedExchangeCommencement verifiedBaseTermination : Nat) : Nat × Nat :=
  (verifiedExchangeCommencement, verifiedBaseTermination)

/-- O.C. 991-98, Schedule 2, art. 1. Original agreement and amendment protocol signing dates used by arrangement definitions. -/
def definedAgreementDates : Nat × Nat :=
  (19861030, 19950712)

/-- O.C. 991-98, Schedule 2, art. 2. Identifies the three Finnish liaison bodies by order of the amended provision. -/
def finnishLiaisonBodies : List String :=
  ["Social Insurance Institution", "Central Pension Security Institute", "Federation of Accident Insurance Institutions"]

/-- O.C. 991-98, Schedule 2, art. 3. Certificate gate under the referenced agreement provisions. -/
def assignmentCertificateGate (underAgreement7Or10 quebecArticle6Para3 : Prop) : Prop :=
  underAgreement7Or10 ∨ quebecArticle6Para3

/-- O.C. 991-98, Schedule 2, art. 4. Records deletion of six-month transitional window for existing employment. -/
def formerSixMonthWindowAvailable : Bool :=
  false

/-- O.C. 991-98, Schedule 2, art. 5. Records deletion of express competent-authority assent wording from art. 6(3). -/
def separateAuthorityAssentRequiredByFormerWording : Bool :=
  false

/-- O.C. 991-98, Schedule 2, art. 6. RAMQ registration and documents for covered persons and accompanying family. -/
def inKindRegistrationGate (coveredPersonOrAccompanyingFamily ramqRegistered prescribedForm requiredDocuments : Prop) : Prop :=
  coveredPersonOrAccompanyingFamily ∧ ramqRegistered ∧ prescribedForm ∧ requiredDocuments

/-- O.C. 991-98, Schedule 2, art. 7. Replaced student reference adds full-time and qualifying research or trainee attestations. -/
def articleNineEvidenceCategories (fullTimeStudent acceptedResearcher acceptedTraineeInStudyProgram : Prop) : Prop :=
  fullTimeStudent ∨ acceptedResearcher ∨ acceptedTraineeInStudyProgram

/-- O.C. 991-98, Schedule 2, art. 8. Revokes original arrangement art. 10. -/
def arrangementArticleRepealed : Nat :=
  10

/-- O.C. 991-98, Schedule 2, art. 9. Follows agreement protocol commencement and ends on termination of the agreement. -/
def arrangementLinkedDates (agreementProtocolCommencement agreementTermination : Nat) : Nat × Nat :=
  (agreementProtocolCommencement, agreementTermination)

end QuebecLaw.QuebecPensionPlan.FinlandSchedules
