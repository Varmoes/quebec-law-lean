namespace QuebecLaw.PenalProcedure.PenaltyNotices

/-- Section 141.1. Judicial grounds and limits for general warrant or telewarrant. -/
def generalWarrantLegalGate
    (authorizedApplicantAffidavit reasonableGroundsForOffenceAndExpectedInformation servesAdministrationOfJustice : Prop)
    (otherStatutoryAuthorityAvailable prohibitedIntrusion : Prop) : Prop :=
  authorizedApplicantAffidavit ∧ reasonableGroundsForOffenceAndExpectedInformation ∧ servesAdministrationOfJustice ∧ ¬ otherStatutoryAuthorityAvailable ∧ ¬ prohibitedIntrusion

/-- Section 141.2. Reasonableness and professional secrecy conditions. -/
def generalWarrantTerms
    (judgeSetsTermsForReasonableness protectsLawyerAndNotarySecrecy : Prop) : Prop :=
  judgeSetsTermsForReasonableness ∧ protectsLawyerAndNotarySecrecy

/-- Section 141.3. Requirements for judicial extension of a notice deadline. -/
def noticeExtensionLegalGate
    (extensionYears : Nat)
    (writtenAffidavitApplication competentJudge beforeInitialDeadlineExpires : Prop)
    (interestsOfJustice : Prop) : Prop :=
  writtenAffidavitApplication ∧ competentJudge ∧ beforeInitialDeadlineExpires ∧ interestsOfJustice ∧ extensionYears ≤ 3

/-- Section 141.4. Incorporated procedural rules. -/
def generalWarrantIncorporatedRules
    (adaptedArticles99To101Point1 authorizesSearch appliesDivisionsThreeAndFour : Prop) : Prop :=
  adaptedArticles99To101Point1 ∧ (authorizesSearch → appliesDivisionsThreeAndFour)

/-- Section 141.5. Judicial gate for general production order. -/
def generalProductionLegalGate
    (authorizedApplicantAffidavit recipientUnderInvestigation reasonableGroundsForOffence : Prop)
    (reasonableGroundsForEvidence reasonableGroundsForPossessionOrControl : Prop) : Prop :=
  authorizedApplicantAffidavit ∧ ¬ recipientUnderInvestigation ∧ reasonableGroundsForOffence ∧ reasonableGroundsForEvidence ∧ reasonableGroundsForPossessionOrControl

/-- Section 141.6. Reasonable suspicion and eligible recipient for financial production order. -/
def financialProductionLegalGate
    (authorizedApplicantAffidavit qualifyingRecipient recipientUnderInvestigation : Prop)
    (reasonableSuspicionOfOffence reasonableSuspicionOfInvestigativeUtility reasonableSuspicionOfPossessionOrControl : Prop) : Prop :=
  authorizedApplicantAffidavit ∧ qualifyingRecipient ∧ ¬ recipientUnderInvestigation ∧ reasonableSuspicionOfOffence ∧ reasonableSuspicionOfInvestigativeUtility ∧ reasonableSuspicionOfPossessionOrControl

/-- Section 141.7. Deemed original for Canada Evidence Act purposes. -/
def preparedDocumentDeemedOriginal
    (preparedForProductionUnder141Point5Or6 : Prop) : Prop :=
  preparedForProductionUnder141Point5Or6

/-- Section 141.8. Subsequent-use restriction for material compelled from a natural person. -/
def compelledEvidenceProtected
    (compelledFromNaturalPerson laterProceedingAgainstThatPerson perjuryContradictoryEvidenceOrFabricationProsecution : Prop) : Prop :=
  compelledFromNaturalPerson ∧ laterProceedingAgainstThatPerson ∧ ¬ perjuryContradictoryEvidenceOrFabricationProsecution

/-- Section 141.9. Judicial grounds for a time-limited non-disclosure order. -/
def productionNonDisclosureOrder
    (authorizedApplicantAffidavit underlyingProductionOrder reasonableGroundsDisclosureRisksInvestigationForSpecifiedPeriod : Prop) : Prop :=
  authorizedApplicantAffidavit ∧ underlyingProductionOrder ∧ reasonableGroundsDisclosureRisksInvestigationForSpecifiedPeriod

/-- Section 141.10. Challenge eligibility, application and notice deadlines. -/
def productionOrderChallenge
    (daysAfterOrder clearDaysNotice : Nat)
    (coveredRecipient beforeProductionRequired inWritingToCompetentJudge : Prop) : Prop :=
  coveredRecipient ∧ beforeProductionRequired ∧ inWritingToCompetentJudge ∧ daysAfterOrder ≤ 30 ∧ 3 ≤ clearDaysNotice

/-- Section 141.11. Sole applicant procedure for listed orders. -/
def soleApplicantHearing
    (applicationUnder141Point5Or6Or9 soleApplicantPresent : Prop) : Prop :=
  applicationUnder141Point5Or6Or9 → soleApplicantPresent

/-- Section 141.12. Exclusion from article 122 and Chapter III Division IV. -/
def productionMaterialExemption
    (communicatedUnder141Point5Or6 : Prop) : Prop :=
  communicatedUnder141Point5Or6

/-- Section 142. District options for penal proceeding. -/
def penalVenue
    (allegedOffenceDistrict defendantResidenceHeadOfficeOrEstablishmentDistrict detentionDistrict : Prop)
    (defendantConsentsToDistrict : Prop) : Prop :=
  allegedOffenceDistrict ∨ defendantResidenceHeadOfficeOrEstablishmentDistrict ∨ detentionDistrict ∨ defendantConsentsToDistrict

/-- Section 143. Conditions for deeming offence committed in one of the districts. -/
def deemedDistrict
    (qualifyingBoundaryOrWaterCase vehicleJourneyCrossesDistricts offenceSpansDistricts : Prop) : Prop :=
  qualifyingBoundaryOrWaterCase ∨ vehicleJourneyCrossesDistricts ∨ offenceSpansDistricts

/-- Section 144. Required mode of commencement. -/
def statementCommencesProceeding
    (institutedByStatementOfOffence : Prop) : Prop :=
  institutedByStatementOfOffence

/-- Section 145. Prescribed form including electronically generated statements. -/
def statementForm
    (followsRegulatoryForm : Prop) : Prop :=
  followsRegulatoryForm

/-- Section 146. Conditions for additional warning on statement. -/
def statementWarningRequired
    (servedUnder157Point2 conditions163SecondParagraph1And2And4 : Prop) : Prop :=
  servedUnder157Point2 ∧ conditions163SecondParagraph1And2And4

/-- Section 147. Written authorization and covered offences. -/
def issuerAuthorization
    (writtenProsecutorAuthorization offenceCoveredByAuthorization : Prop) : Prop :=
  writtenProsecutorAuthorization ∧ offenceCoveredByAuthorization

/-- Section 148. Earliest stage for judge to review sentence request. -/
def sentenceNoticeTiming
    (judgeHasDeterminedGuilt : Prop) : Prop :=
  judgeHasDeterminedGuilt

/-- Section 149. Use applicable rules for both indicated sentences. -/
def sentenceAmountRules
    (chapterSevenDivisionTwoApplies indicationAccountsForThoseRules : Prop) : Prop :=
  chapterSevenDivisionTwoApplies → indicationAccountsForThoseRules

/-- Section 150. Separate counts for multiple offences. -/
def separateCounts
    (eachOffenceHasSeparateCount : Prop) : Prop :=
  eachOffenceHasSeparateCount

/-- Section 151. Offence description prevails over inconsistent reference. -/
def descriptionPrevails
    (statutoryReferenceConflictsWithDescription descriptionDeterminesOffence : Prop) : Prop :=
  statutoryReferenceConflictsWithDescription → descriptionDeterminesOffence

/-- Section 152. Sufficient offence and circumstances particulars. -/
def adequatelyParticularizedCount
    (enoughDetailToKnowAccusation enablesFullDefence : Prop) : Prop :=
  enoughDetailToKnowAccusation ∧ enablesFullDefence

/-- Section 153. Rule against invalidity solely for listed omissions or imprecision. -/
def imprecisionAloneDoesNotInvalidate
    (onlyGroundIsListedImprecisionOrOmission : Prop) : Prop :=
  onlyGroundIsListedImprecisionOrOmission

/-- Section 154. Rule for alternative means and multiple things in one count. -/
def alternativesAloneNotMultiplicity
    (onlyMultiplicityGroundIsMultipleMeansOrThings : Prop) : Prop :=
  onlyMultiplicityGroundIsMultipleMeansOrThings

end QuebecLaw.PenalProcedure.PenaltyNotices
