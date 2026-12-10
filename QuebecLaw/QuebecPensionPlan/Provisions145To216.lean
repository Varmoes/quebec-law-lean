import Std.Internal.Rat

namespace QuebecLaw.QuebecPensionPlan.Provisions145To216

open Std.Internal

/-- The caller verifies the edition and any governing transitional rules for the facts. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

inductive UnadjustedEarningsCategory where
  | base | firstAdditional | secondAdditional
  deriving DecidableEq

private def smaller (a b : Rat) : Rat := if a < b then a else b

private def leastOfThree (a b c : Rat) : Rat := smaller (smaller a b) c

/-- R-9, s. 82.1. Commencement on Gazette publication or prescribed later date. -/
def ordinaryRegulationCommencement (law : Applicability)
    (publication prescribedLater effective : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (effective = max publication prescribedLater)

/-- R-9, s. 83. Fine range for section 31 contravention. -/
def section31Fine (law : Applicability)
    (contravenedSection31 : Prop)
    (fine : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (contravenedSection31 ∧ 100 ≤ fine ∧ fine ≤ 500)

/-- R-9, s. 84. Bar to the regulatory penalty for the same failure absent a timely prior demand. -/
def priorConvictionPenaltyException (law : Applicability)
    (coveredConviction sameFailure demandBeforeService : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredConviction ∧ sameFailure ∧ ¬ demandBeforeService)

/-- R-9, s. 85. Base fine range for a classified offence. -/
def baseFineRangeForOffence (law : Applicability)
    (classifiedOffence : Prop)
    (baseFine : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (classifiedOffence ∧ 25 ≤ baseFine ∧ baseFine ≤ 5000)

/-- R-9, s. 86. Two routes to the contributor-child classification. -/
def contributorChild (law : Applicability)
    (minor : Prop)
    (contributorsChild standsInPlaceOfParent : Prop)
    (residenceYears : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (minor ∧ (contributorsChild ∨ (standsInPlaceOfParent ∧ 1 ≤ residenceYears)))

/-- R-9, s. 91. Ordinary marriage branch at date of death. -/
def ordinaryMarriedSurvivingSpouse (law : Applicability)
    (marriedAtDeath legallySeparated : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (marriedAtDeath ∧ ¬ legallySeparated)

/-- R-9, s. 91.1. First-paragraph route involving a pre-July 1989 separation judgment. -/
def historicSeparationSpouseRoute (law : Applicability)
    (marriedAtDeath separationEffectiveBeforeJuly1989 laterSeparationJudgment competingThreeYearUnion : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (marriedAtDeath ∧ separationEffectiveBeforeJuly1989 ∧ ¬ laterSeparationJudgment ∧ ¬ competingThreeYearUnion)

/-- R-9, s. 91.2. Applies the transitional receipt cutoff for qualifying death. -/
def historicSameSexSurvivorApplication (law : Applicability)
    (sameSexContributor deathInSpecified1985To1999Interval : Prop)
    (applicationDate : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (sameSexContributor ∧ deathInSpecified1985To1999Interval ∧ 20020302 ≤ applicationDate)

/-- R-9, s. 95. Requires a declaration of severe and prolonged disability. -/
def statutoryDisabilityDeclaration (law : Applicability)
    (declaredByRetraiteQuebec severe prolonged : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (declaredByRetraiteQuebec ∧ severe ∧ prolonged)

/-- R-9, s. 95.1. Core documents for the disability assessment. -/
def disabilityEvidence (law : Applicability)
    (illnessHistory relevantHealthDocuments requiredRegulatoryInformation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (illnessHistory ∧ relevantHealthDocuments ∧ requiredRegulatoryInformation)

/-- R-9, s. 95.2. Identifies examination required by Retraite Québec for declared disability. -/
def requiredExamination (law : Applicability)
    (declaredDisabled requiredByRetraiteQuebec examinedByDesignatedProfessional : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (declaredDisabled ∧ requiredByRetraiteQuebec ∧ examinedByDesignatedProfessional)

/-- R-9, s. 95.3. Identifies valid objection to the designated professional. -/
def validProfessionalObjection (law : Applicability)
    (examRequired objectionValidToRetraiteQuebec : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (examRequired ∧ objectionValidToRetraiteQuebec)

/-- R-9, s. 95.4. Statutory disjunction relieving the assessment duty. -/
def disabilityAssessmentNotRequired (law : Applicability)
    (replacementIndemnityPayable failsContributionRequirements : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (replacementIndemnityPayable ∨ failsContributionRequirements)

/-- R-9, s. 96. Applies the latest of statutory date floors after classification. -/
def disabilityStartLowerBound (law : Applicability)
    (twelveMonthFloor onset : Nat)
    (applicableOtherFloors : List Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (twelveMonthFloor ≤ onset ∧ ∀ floor ∈ applicableOtherFloors, floor ≤ onset)

/-- R-9, s. 96.1. Defines replacement indemnity by payment and unreduced amount. -/
def replacementIndemnityDefinition (law : Applicability)
    (unreduced payableUnderA3001 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (unreduced ∧ payableUnderA3001)

/-- R-9, s. 96.2. Full calendar month paid and January 1986 threshold. -/
def indemnityMonth (law : Applicability)
    (paidThroughout : Prop)
    (yearMonth : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (paidThroughout ∧ 198601 ≤ yearMonth)

/-- R-9, s. 96.3. Ordinary minimum of 24 consecutive months. -/
def ordinaryIndemnityPeriod (law : Applicability)
    (consecutiveCoveredMonths : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (24 ≤ consecutiveCoveredMonths)

/-- R-9, s. 97.1. Classifies base, first additional and second additional earnings. -/
def unadjustedEarningsCategories (law : Applicability)
    (category : UnadjustedEarningsCategory) : Prop :=
  law.verifiedArchivedApplicability ∧ (category = .base ∨ category = .firstAdditional ∨ category = .secondAdditional)

/-- R-9, s. 98. Selects the least of the three classified base amounts. -/
def baseEarningsMinimum (law : Applicability)
    (first second third computed : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (computed = leastOfThree first second third)

/-- R-9, s. 98.1. Selects the least of the three classified first additional amounts. -/
def firstAdditionalEarningsMinimum (law : Applicability)
    (first second third computed : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (computed = leastOfThree first second third)

/-- R-9, s. 98.1.1. Uses the lesser of the statutory wages and contribution-derived amounts. -/
def baseAndFirstContributionWageLimit (law : Applicability)
    (first second computed : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (computed = smaller first second)

/-- R-9, s. 98.1.2. Uses the lesser of the two statutory similar-plan amounts. -/
def similarPlanBaseAndFirstWageLimit (law : Applicability)
    (first second computed : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (computed = smaller first second)

/-- R-9, s. 98.2. Selects the least of three classified second additional amounts. -/
def secondAdditionalEarningsMinimum (law : Applicability)
    (first second third computed : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (computed = leastOfThree first second third)

/-- R-9, s. 98.2.1. Uses the lesser of the two second-additional wage bases. -/
def secondContributionWageLimit (law : Applicability)
    (first second computed : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (computed = smaller first second)

/-- R-9, s. 98.2.2. Uses the lesser of the two similar-plan second-additional bases. -/
def similarPlanSecondWageLimit (law : Applicability)
    (first second computed : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (computed = smaller first second)

/-- R-9, s. 99. Assigns a paid annual contribution to all months of the year. -/
def annualContributionDeeming (law : Applicability)
    (paidForYear : Prop)
    (month : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (paidForYear ∧ 1 ≤ month ∧ month ≤ 12)

/-- R-9, s. 101. Models start date using the independently classified floor for the contribution class. -/
def contributoryPeriodStart (law : Applicability)
    (birthday18 statutoryFloor startDate : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (startDate = max birthday18 statutoryFloor)

/-- R-9, s. 102.1. Identifies procedural events capable of giving rise to partition. -/
def formalPartitionEvent (law : Applicability)
    (separation divorce annulment civilUnionDissolution civilUnionAnnulment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (separation ∨ divorce ∨ annulment ∨ civilUnionDissolution ∨ civilUnionAnnulment)

/-- R-9, s. 102.2. Selected divorced and annulled marriage classes. -/
def formerMarriedSpouseClassification (law : Applicability)
    (marriageDissolved marriageAnnulled : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (marriageDissolved ∨ marriageAnnulled)

/-- R-9, s. 102.3. Equal sharing applied independently to any of the three earnings classes. -/
def formalPartitionEqualShares (law : Applicability)
    (first second share : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (share = (first + second)/2)

/-- R-9, s. 102.3.1. Identifies formal proceeding trigger for the statement process. -/
def partitionStatementProceedingGate (law : Applicability)
    (qualifyingApplicationIntroduced : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifyingApplicationIntroduced)

/-- R-9, s. 102.4. Five categories excluded from partition. -/
def excludedPartitionMonth (law : Applicability)
    (beforeEither18 atOrAfterEither72 payableRetirementPension excludedDisability insufficientAggregateEarnings : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (beforeEither18 ∨ atOrAfterEither72 ∨ payableRetirementPension ∨ excludedDisability ∨ insufficientAggregateEarnings)

/-- R-9, s. 102.4.1. No partition if at least one benefit is payable and neither former spouse would benefit. -/
def noBenefitPartitionBar (law : Applicability)
    (benefitsPayableForAtLeastOne neitherWouldBenefitAsDetermined : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (benefitsPayableForAtLeastOne ∧ neitherWouldBenefitAsDetermined)

/-- R-9, s. 102.5. Models receipt of the required material with an effective-date floor. -/
def judgmentApplicationDeemedDate (law : Applicability)
    (judgmentEffective receiptDate applicationDate : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (applicationDate = max judgmentEffective receiptDate)

/-- R-9, s. 102.6. Allows legal representatives to apply for the specified foreign judgment or declaration. -/
def outOfProvinceRepresentative (law : Applicability)
    (outOfProvinceJudgmentOrDeclaration legalRepresentative : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (outOfProvinceJudgmentOrDeclaration ∧ legalRepresentative)

/-- R-9, s. 102.7. Requires document of title for representatives, heirs and orphans. -/
def representativeTitleDocument (law : Applicability)
    (representativeHeirOrOrphan providedTitleDocument : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (representativeHeirOrOrphan ∧ providedTitleDocument)

/-- R-9, s. 102.7.1. Written notice including a statement to persons with known addresses. -/
def writtenPartitionNotice (law : Applicability)
    (addressKnown writtenNoticeWithStatement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (addressKnown → writtenNoticeWithStatement)

/-- R-9, s. 102.8. Ninety-day withdrawal period after receipt for the covered application. -/
def foreignPartitionWithdrawal (law : Applicability)
    (outOfProvinceJudgmentOrDeclaration appliedByFormerSpouse : Prop)
    (daysFromReceipt : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (outOfProvinceJudgmentOrDeclaration ∧ appliedByFormerSpouse ∧ daysFromReceipt ≤ 90)

/-- R-9, s. 102.8.1. Bars a second partition benefiting the same spouse for the same month. -/
def duplicatePartitionBar (law : Applicability)
    (sameMonth sameFormerSpouse alreadyBenefited : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (sameMonth ∧ sameFormerSpouse ∧ alreadyBenefited)

/-- R-9, s. 102.8.2. Three-year limit with judicial exception. -/
def judgmentChallengeTimeLimit (law : Applicability)
    (yearsSinceEffectiveJudgment : Rat)
    (courtException : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (yearsSinceEffectiveJudgment ≤ 3 ∨ courtException)

/-- R-9, s. 102.9. Recomputes existing benefits to account for partition. -/
def recomputeBenefitInPayment (law : Applicability)
    (benefitInPayment partitionEffectIncorporated : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (benefitInPayment ∧ partitionEffectIncorporated)

/-- R-9, s. 102.10. First day of following month, using a continuous month index. -/
def deemedPartitionMonth (law : Applicability)
    (receiptMonth partitionMonth : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (partitionMonth = receiptMonth + 1)

/-- R-9, s. 102.10.1. Limits applicable sections to the listed judgments effective after June 30 1989. -/
def formalPartitionSpecifiedTransition (law : Applicability)
    (formerMarriedOrLegallySeparated classifiedJudgment : Prop)
    (effectiveDate : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (formerMarriedOrLegallySeparated ∧ classifiedJudgment ∧ 19890630 < effectiveDate)

/-- R-9, s. 102.10.2. Models a stated condition excluding application of family patrimony rules. -/
def familyPatrimonyOptOutTransition (law : Applicability)
    (electedExclusionBefore1991 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (electedExclusionBefore1991)

/-- R-9, s. 102.10.3. Identifies earnings potentially partitioned under the de facto union rule. -/
def deFactoPartitionEarningsScope (law : Applicability)
    (registeredDuringDeFactoUnion : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registeredDuringDeFactoUnion)

/-- R-9, s. 102.10.4. Three-year deadline from the applicable classified trigger. -/
def deFactoPartitionApplicationDeadline (law : Applicability)
    (yearsFromStatutoryTrigger : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (yearsFromStatutoryTrigger ≤ 3)

/-- R-9, s. 102.10.5. Equal partition for each distinct earnings class. -/
def deFactoPartitionEqualShares (law : Applicability)
    (first second share : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (share = (first + second)/2)

/-- R-9, s. 102.10.6. Agreement filing as a gateway to the earnings statement. -/
def deFactoStatementWhenAgreementFiled (law : Applicability)
    (formerDeFactoSpouse agreementFiled : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (formerDeFactoSpouse ∧ agreementFiled)

/-- R-9, s. 102.10.7. Presumes the complete application was made on receipt. -/
def completeDeFactoApplicationDeemedDate (law : Applicability)
    (documentsComplete agreementPresentIfRequired : Prop)
    (receiptDate applicationDate : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (documentsComplete ∧ agreementPresentIfRequired ∧ applicationDate = receiptDate)

/-- R-9, s. 102.10.8. Joint withdrawal within 90 days after notice. -/
def jointDeFactoWithdrawal (law : Applicability)
    (jointApplication : Prop)
    (daysFromNotice : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (jointApplication ∧ daysFromNotice ≤ 90)

/-- R-9, s. 102.10.9. Identifies five incorporated sections using segmented numeric labels after 102. -/
def incorporatedFormalPartitionRules (law : Applicability)
    (suffix : List Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (suffix = [4, 1] ∨ suffix = [7, 1] ∨ suffix = [8, 1] ∨ suffix = [9] ∨ suffix = [10])

/-- R-9, s. 102.10.10. Two temporal exclusions before July 1 1999. -/
def deFactoHistoricalExclusion (law : Applicability)
    (cessationBeforeJuly1999 premaritalUnion judgmentBeforeJuly1999 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (cessationBeforeJuly1999 ∨ (premaritalUnion ∧ judgmentBeforeJuly1999))

/-- R-9, s. 105. Classifies the qualified contributor retirement and disability payment branches. -/
def qualifiedContributorPensionBranches (law : Applicability)
    (retirementRequest disabilityRequest qualifiedRetirement qualifiedDisability : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((retirementRequest ∧ qualifiedRetirement) ∨ (disabilityRequest ∧ qualifiedDisability))

end QuebecLaw.QuebecPensionPlan.Provisions145To216
