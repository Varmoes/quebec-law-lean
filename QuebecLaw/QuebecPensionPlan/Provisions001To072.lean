import Std.Internal.Rat

namespace QuebecLaw.QuebecPensionPlan.Provisions001To072

open Std.Internal (Rat)

/-- Verify the applicable edition and the provision’s application to the facts. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 0.1. Captures the base and additional components of the Québec Pension Plan. -/
def planComponents (c : Context) (basePlan additionalPlan : Prop) : Prop :=
  c.sectionApplies "0.1" ∧
    (basePlan ∧ additionalPlan)

/-- Section 0.2. Captures separate statutory functions of the base and additional plans. -/
def baseEntitlementAndEnhancement (c : Context) (baseDeterminesTitleIVEntitlement additionalEnhancesBenefits : Prop) : Prop :=
  c.sectionApplies "0.2" ∧
    (baseDeterminesTitleIVEntitlement ∧ additionalEnhancesBenefits)

/-- Section 0.3. Captures the respective funding sources. -/
def respectiveFunding (c : Context) (baseFundedByBaseContributions additionalFundedByAdditionalContributions : Prop) : Prop :=
  c.sectionApplies "0.3" ∧
    (baseFundedByBaseContributions ∧ additionalFundedByAdditionalContributions)

/-- Section 1. Captures the shared paragraph h worker categories. -/
def workerClassification (c : Context) (selfEmployed familyTypeResource intermediateResource employee : Prop) : Prop :=
  c.sectionApplies "1" ∧
    (selfEmployed ∨ familyTypeResource ∨ intermediateResource ∨ employee)

/-- Section 1.1. Captures Article 77’s exclusion from listed residency determinations. -/
def civilCodeResidenceExclusion (c : Context) (listedActOrRegulation appliesCivilCodeArticle77 : Prop) : Prop :=
  c.sectionApplies "1.1" ∧
    (listedActOrRegulation ∧ ¬ appliesCivilCodeArticle77)

/-- Section 2. Captures default coverage and exceptions. -/
def ordinaryPensionableEmployment (c : Context) (employmentInQuebec statutoryException regulatoryException : Prop) : Prop :=
  c.sectionApplies "2" ∧
    (employmentInQuebec ∧ ¬ statutoryException ∧ ¬ regulatoryException)

/-- Section 3. Captures paragraph a annual remuneration and cash working-day alternatives. -/
def specifiedSectorCashEmploymentException (c : Context) (listedSector hiredForCashRemuneration : Prop) (cashRemunerationCents workdays : Nat) : Prop :=
  c.sectionApplies "3" ∧
    (listedSector ∧ (cashRemunerationCents < 25000 ∨ hiredForCashRemuneration ∧ workdays < 25))

/-- Section 4. Captures one subject for an inclusion regulation. -/
def inclusionRegulationOutsideQuebec (c : Context) (outsideQuebec wouldBePensionableInQuebec : Prop) : Prop :=
  c.sectionApplies "4" ∧
    (outsideQuebec ∧ wouldBePensionableInQuebec)

/-- Section 5. Captures potential duplication ground for regulatory exception. -/
def duplicationExceptionRegulation (c : Context) (foreignOrCanadianLaw wouldDuplicateContributionsOrBenefits : Prop) : Prop :=
  c.sectionApplies "5" ∧
    (foreignOrCanadianLaw ∧ wouldDuplicateContributionsOrBenefits)

/-- Section 6. Captures delegation to define listed expressions. -/
def definitionalRegulation (c : Context) (listedDefinedExpression : Prop) : Prop :=
  c.sectionApplies "6" ∧
    (listedDefinedExpression)

/-- Section 7. Captures both establishment routes and Canada gate. -/
def deemedQuebecEmployment (c : Context) (employedInCanada reportsForWorkAtEmployerEstablishment workEstablishmentInQuebec payEstablishmentInQuebec : Prop) : Prop :=
  c.sectionApplies "7" ∧
    (employedInCanada ∧ (reportsForWorkAtEmployerEstablishment ∧ workEstablishmentInQuebec ∨ ¬ reportsForWorkAtEmployerEstablishment ∧ payEstablishmentInQuebec))

/-- Section 8. Captures annual residence test and both exclusions. -/
def selfEmploymentContributionResidence (c : Context) (residentInQuebecDuringYear onlyI3Section8ParagraphA outsideQuebecAtRelevantCanadianEndDate : Prop) : Prop :=
  c.sectionApplies "8" ∧
    (residentInQuebecDuringYear ∧ ¬ onlyI3Section8ParagraphA ∧ ¬ outsideQuebecAtRelevantCanadianEndDate)

/-- Section 8.1. Captures resource coverage, relevant year-end residence and limited residence exclusion. -/
def resourceContributionResidence (c : Context) (familyTypeOrIntermediateResource quebecResidentAtRelevantYearEndUnderI3 onlyI3Section8ParagraphA : Prop) : Prop :=
  c.sectionApplies "8.1" ∧
    (familyTypeOrIntermediateResource ∧ quebecResidentAtRelevantYearEndUnderI3 ∧ ¬ onlyI3Section8ParagraphA)

/-- Section 9. Captures first day of the next month using sequential month indices. -/
def statutoryBirthdayMonth (c : Context) (actualAgeAttainmentMonth deemedBirthdayMonth : Nat) : Prop :=
  c.sectionApplies "9" ∧
    (deemedBirthdayMonth = actualAgeAttainmentMonth + 1)

/-- Section 10. Captures continued effect of declaration despite amendment or replacement. -/
def similarPlanContinuity (c : Context) (priorDeclaration amendmentOrReplacement : Prop) : Prop :=
  c.sectionApplies "10" ∧
    (priorDeclaration ∧ amendmentOrReplacement)

/-- Section 11. Captures supplemental administrative powers as a statutory dependency. -/
def retirementAgencySupplementalPowers (c : Context) (quebecPensionPlanAdministration powersUnderRetraiteQuebecAct : Prop) : Prop :=
  c.sectionApplies "11" ∧
    (quebecPensionPlanAdministration ∧ powersUnderRetraiteQuebecAct)

/-- Section 12.1. Captures agreement prerequisites for Retraite Québec. -/
def authorizedAgreement (c : Context) (responsibleMinisterAuthorization qualifiedCounterparty agreement : Prop) : Prop :=
  c.sectionApplies "12.1" ∧
    (responsibleMinisterAuthorization ∧ qualifiedCounterparty ∧ agreement)

/-- Section 26. Captures formal decision and record requirements. -/
def writtenReasonedDecisionRecord (c : Context) (written statedReasons formsPartOfRecord : Prop) : Prop :=
  c.sectionApplies "26" ∧
    (written ∧ statedReasons ∧ formsPartOfRecord)

/-- Section 30. Captures inquiry authority and subject-matter gate. -/
def agencyInquiryAuthority (c : Context) (withinCompetence agencyOrDesignatedPerson : Prop) : Prop :=
  c.sectionApplies "30" ∧
    (withinCompetence ∧ agencyOrDesignatedPerson)

/-- Section 31. Captures the obstruction branch of the prohibition. -/
def obstructionProhibition (c : Context) (inspectorOrInvestigatorInPerformance hindered : Prop) : Prop :=
  c.sectionApplies "31" ∧
    (inspectorOrInvestigatorInPerformance ∧ hindered)

/-- Section 34. Captures separate deposit accounting for plan components. -/
def segregatedPlanDeposits (c : Context) (baseDepositsSeparatedFromAdditional : Prop) : Prop :=
  c.sectionApplies "34" ∧
    (baseDepositsSeparatedFromAdditional)

/-- Section 37.0.1. Captures years with no worker or applicable employer contribution under Title III. -/
def postAge72NoContribution (c : Context) (year age72Year : Nat) : Prop :=
  c.sectionApplies "37.0.1" ∧
    (age72Year < year)

/-- Section 37.1. Captures expanded remuneration payment events for Title III and section 81 regulations. -/
def broadMeaningOfPaid (c : Context) (paid allocated granted awarded : Prop) : Prop :=
  c.sectionApplies "37.1" ∧
    (paid ∨ allocated ∨ granted ∨ awarded)

/-- Section 37.2. Captures section 195.1 approval and deemed pensionable employment income. -/
def approvedAgreementDeemedIncome (c : Context) (agreementUnder1951 approvedByRetraiteQuebec : Prop) (agreementAmount deemedIncome : Rat) : Prop :=
  c.sectionApplies "37.2" ∧
    (agreementUnder1951 ∧ approvedByRetraiteQuebec ∧ deemedIncome = agreementAmount)

/-- Section 37.3. Captures when section 37.2 ceases to apply. -/
def endOfAgreementDeeming (c : Context) (approvedAgreementCeasedUnderRegulations : Prop) : Prop :=
  c.sectionApplies "37.3" ∧
    (approvedAgreementCeasedUnderRegulations)

/-- Section 38. Captures statutory published series basis for Base Wage. -/
def monthlyBaseWage (c : Context) (statisticsCanadaPublishedIndustrialCompositeWeeklyAverage baseWage : Rat) : Prop :=
  c.sectionApplies "38" ∧
    (baseWage = statisticsCanadaPublishedIndustrialCompositeWeeklyAverage)

/-- Section 39. Captures strictly greater than one percent difference test in either direction. -/
def baseWageMethodChangeThreshold (c : Context) (newMethodAdopted : Prop) (oldBase newBase : Rat) : Prop :=
  c.sectionApplies "39" ∧
    (newMethodAdopted ∧ (oldBase * 101 / 100 < newBase ∨ newBase < oldBase * 99 / 100))

/-- Section 40. Captures threshold in 1966 and 1967. -/
def maximumPensionableEarnings1966And1967 (c : Context) (year amountDollars : Nat) : Prop :=
  c.sectionApplies "40" ∧
    ((year = 1966 ∨ year = 1967) ∧ amountDollars = 5000)

/-- Section 40.1. Captures requirements for regulatory monthly substitute. -/
def approvedReplacementWageMeasurement (c : Context) (officialSeriesCeased publishedDataUsed regulationPrescribed : Prop) : Prop :=
  c.sectionApplies "40.1" ∧
    (officialSeriesCeased ∧ publishedDataUsed ∧ regulationPrescribed)

/-- Section 40.2. Captures last revision before computation rule. -/
def lastPublishedWageRevision (c : Context) (verifiedLastRevisionBeforeComputation : Prop) (lastRevisedValue valueUsed : Rat) : Prop :=
  c.sectionApplies "40.2" ∧
    (verifiedLastRevisionBeforeComputation ∧ valueUsed = lastRevisedValue)

/-- Section 40.3. Captures change date and strict one percent threshold for verified 12-month averages. -/
def revisionThresholdAfter1987 (c : Context) (newBasisAdopted : Prop) (adoptionDate : Nat) (formerAverage newAverage : Rat) : Prop :=
  c.sectionApplies "40.3" ∧
    (newBasisAdopted ∧ 19870415 < adoptionDate ∧ (formerAverage * 101 / 100 < newAverage ∨ newAverage < formerAverage * 99 / 100))

/-- Section 40.4. Captures the 107 and 114 percent rates and rounding down to $100 for nonnegative whole-dollar inputs. -/
def additionalMaximumPensionableEarnings (c : Context) (year maximumEarnings resultDollars : Nat) : Prop :=
  c.sectionApplies "40.4" ∧
    (2024 ≤ year ∧ resultDollars = maximumEarnings * (if year = 2024 then 107 else 114) / 10000 * 100)

/-- Section 41. Captures ordinary equality absent a statutory proration event. -/
def ordinaryMaximumForWorker (c : Context) (prorationEvent : Prop) (annualMaximum workerMaximum : Rat) : Prop :=
  c.sectionApplies "41" ∧
    (¬ prorationEvent ∧ workerMaximum = annualMaximum)

/-- Section 41.1. Captures proration with independently verified event and statutory proportion. -/
def proratedAdditionalMaximum (c : Context) (verifiedApplicableSection41Event : Prop) (additionalMaximum verifiedProportion workerMaximum : Rat) : Prop :=
  c.sectionApplies "41.1" ∧
    (verifiedApplicableSection41Event ∧ workerMaximum = additionalMaximum * verifiedProportion)

/-- Section 42. Captures the historical percentage bands, floor to $100 and fixed 1998 onward amount for nonnegative whole-dollar inputs. -/
def basicExemption (c : Context) (year maximumEarnings exemptionDollars : Nat) : Prop :=
  c.sectionApplies "42" ∧
    (1966 ≤ year ∧ exemptionDollars = (if year < 1975 then maximumEarnings * 12 / 10000 * 100 else if year < 1998 then maximumEarnings * 10 / 10000 * 100 else 3500))

/-- Section 43. Captures ordinary equality to Basic Exemption absent relevant event. -/
def ordinaryPersonalExemption (c : Context) (prorationEvent : Prop) (basicExemption personalExemption : Rat) : Prop :=
  c.sectionApplies "43" ∧
    (¬ prorationEvent ∧ personalExemption = basicExemption)

end QuebecLaw.QuebecPensionPlan.Provisions001To072
