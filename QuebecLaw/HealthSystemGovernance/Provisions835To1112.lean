import Std

namespace QuebecLaw.HealthSystemGovernance.Provisions835To1112

/-- G-1.021, s. 805. Models directors’ and officers’ solidary liability upon default, subject to the due-care defence. -/
def directorSolidarity (verifiedApplicableVersion : Prop)
    (partyDefaulted directorOrOfficer dueCareAndDiligenceEstablished : Prop) : Prop :=
  verifiedApplicableVersion ∧ (partyDefaulted ∧ directorOrOfficer ∧ ¬ dueCareAndDiligenceEstablished)

/-- G-1.021, s. 806. Models the legal hypothec on a debtor’s movable or immovable property. -/
def legalHypothecSecuresPenalty (verifiedApplicableVersion : Prop)
    (chapterDebtor debtorOwnsProperty movableOrImmovable : Prop) : Prop :=
  verifiedApplicableVersion ∧ (chapterDebtor ∧ debtorOwnsProperty ∧ movableOrImmovable)

/-- G-1.021, s. 807. Models when the non-acknowledgement rule applies to payment or a payment agreement. -/
def paymentIsNotAcknowledgement (verifiedApplicableVersion : Prop)
    (debtorPaymentOrAgreement differentAdministrativePenaltyUnderAct : Prop) : Prop :=
  verifiedApplicableVersion ∧ (debtorPaymentOrAgreement ∧ differentAdministrativePenaltyUnderAct)

/-- G-1.021, s. 808. Models the recovery certificate gateway, including early issuance on the Santé Québec’s opinion. -/
def recoveryCertificateGate (verifiedApplicableVersion : Prop)
    (unpaidInFull agreementBreached applicableWaitExpired evasionOpinion : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((unpaidInFull ∨ agreementBreached) ∧ (applicableWaitExpired ∨ evasionOpinion))

/-- G-1.021, s. 809. Models conditions for withholding a refund towards the certified debt. -/
def refundWithholdingGate (verifiedApplicableVersion : Prop)
    (certificateIssued revenueMinisterOwesRefund compliesWithTaxAdministrationAct31 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (certificateIssued ∧ revenueMinisterOwesRefund ∧ compliesWithTaxAdministrationAct31)

/-- G-1.021, s. 810. Models the filing conditions for enforcing the decision as a final judgment. -/
def enforceableAsFinalJudgment (verifiedApplicableVersion : Prop)
    (certificateFiledInCompetentCourt copyOfFinalDecisionStatesAmountFiled : Prop) : Prop :=
  verifiedApplicableVersion ∧ (certificateFiledInCompetentCourt ∧ copyOfFinalDecisionStatesAmountFiled)

/-- G-1.021, s. 811. Models when the debtor must pay the prescribed recovery charge. -/
def recoveryChargeGate (verifiedApplicableVersion : Prop)
    (debtor regulationCoversCase applicableConditionsMet : Prop) : Prop :=
  verifiedApplicableVersion ∧ (debtor ∧ regulationCoversCase ∧ applicableConditionsMet)

/-- G-1.021, s. 812. Models selected minimum fields in the monetary administrative penalties register. -/
def registerCoreFields (verifiedApplicableVersion : Prop)
    (penaltyImpositionDateRecorded failureDateNatureAndProvisionsRecorded amountRecorded : Prop) : Prop :=
  verifiedApplicableVersion ∧ (penaltyImpositionDateRecorded ∧ failureDateNatureAndProvisionsRecorded ∧ amountRecorded)

/-- G-1.021, s. 813. Models the ordinary fine range by offender type. -/
def ordinaryFine813 (verifiedApplicableVersion : Prop)
    (naturalPerson : Bool) (fineDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ ((if naturalPerson then 250 else 500) ≤ fineDollars ∧ fineDollars ≤ (if naturalPerson then 1250 else 2500))

/-- G-1.021, s. 814. Models the ordinary fine range by offender type. -/
def ordinaryFine814 (verifiedApplicableVersion : Prop)
    (naturalPerson : Bool) (fineDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ ((if naturalPerson then 500 else 1000) ≤ fineDollars ∧ fineDollars ≤ (if naturalPerson then 2500 else 5000))

/-- G-1.021, s. 815. Models the ordinary fine range by offender type. -/
def ordinaryFine815 (verifiedApplicableVersion : Prop)
    (naturalPerson : Bool) (fineDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ ((if naturalPerson then 1000 else 3000) ≤ fineDollars ∧ fineDollars ≤ (if naturalPerson then 10000 else 30000))

/-- G-1.021, s. 816. Models the ordinary fine range by offender type. -/
def ordinaryFine816 (verifiedApplicableVersion : Prop)
    (naturalPerson : Bool) (fineDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ ((if naturalPerson then 1000 else 3000) ≤ fineDollars ∧ fineDollars ≤ (if naturalPerson then 25000 else 75000))

/-- G-1.021, s. 817. Models the ordinary fine range by offender type. -/
def ordinaryFine817 (verifiedApplicableVersion : Prop)
    (offenceApartFromDeferredBranch : Prop) (naturalPerson : Bool) (fineDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (offenceApartFromDeferredBranch ∧ (if naturalPerson then 2500 else 7500) ≤ fineDollars ∧ fineDollars ≤ (if naturalPerson then 25000 else 75000))

/-- G-1.021, s. 818. Models the ordinary fine range by offender type. -/
def ordinaryFine818 (verifiedApplicableVersion : Prop)
    (naturalPerson : Bool) (fineDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ ((if naturalPerson then 2500 else 7500) ≤ fineDollars ∧ fineDollars ≤ (if naturalPerson then 62500 else 187500))

/-- G-1.021, s. 819. Models the ordinary fine range by offender type. -/
def ordinaryFine819 (verifiedApplicableVersion : Prop)
    (naturalPerson : Bool) (fineDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ ((if naturalPerson then 5000 else 15000) ≤ fineDollars ∧ fineDollars ≤ (if naturalPerson then 50000 else 150000))

/-- G-1.021, s. 820. Models the ordinary fine range by offender type. -/
def ordinaryFine820 (verifiedApplicableVersion : Prop)
    (naturalPerson : Bool) (fineDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ ((if naturalPerson then 5000 else 15000) ≤ fineDollars ∧ fineDollars ≤ (if naturalPerson then 100000 else 150000))

/-- G-1.021, s. 821. Models the fine range for the specified acceptance of remuneration or a benefit by executives or managers. -/
def managerRemunerationFine (verifiedApplicableVersion : Prop)
    (coveredExecutiveOrManager acceptedCoveredRemunerationOrBenefit : Prop) (fineDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredExecutiveOrManager ∧ acceptedCoveredRemunerationOrBenefit ∧ 15000 ≤ fineDollars ∧ fineDollars ≤ 150000)

/-- G-1.021, s. 822. Models doubling or tripling an endpoint of an applicable fine range. -/
def ordinaryRepeatFine (verifiedApplicableVersion : Prop)
    (qualifyingPriorFinding priorPenaltyWasForRepeat : Prop) (baseFine adjustedFine : Nat) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingPriorFinding ∧ (priorPenaltyWasForRepeat → adjustedFine = 3 * baseFine) ∧ (¬ priorPenaltyWasForRepeat → adjustedFine = 2 * baseFine))

/-- G-1.021, s. 823. Models the doubling applicable to each endpoint of the fine range. -/
def directorOfficerFineEndpoint (verifiedApplicableVersion : Prop)
    (offenceByDirectorOrOfficer : Prop) (naturalPersonEndpoint actualEndpoint : Nat) : Prop :=
  verifiedApplicableVersion ∧ (offenceByDirectorOrOfficer ∧ actualEndpoint = 2 * naturalPersonEndpoint)

/-- G-1.021, s. 824. Models separate offences per day for multi-day violations. -/
def continuingOffenceCount (verifiedApplicableVersion : Prop)
    (durationDays offenceCount : Nat) : Prop :=
  verifiedApplicableVersion ∧ (1 < durationDays ∧ offenceCount = durationDays)

/-- G-1.021, s. 825. Models the alternative forms of assistance or inducement treated as the same offence. -/
def participationDeeming (verifiedApplicableVersion : Prop)
    (assistsByActOrOmission inducesByStatutoryMeans underlyingOffenceCommitted : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((assistsByActOrOmission ∨ inducesByStatutoryMeans) ∧ underlyingOffenceCommitted)

/-- G-1.021, s. 826. Models attribution to the represented party with a due-diligence defence. -/
def representativeOffenceAttributed (verifiedApplicableVersion : Prop)
    (provenOffenceByCoveredRepresentative dueDiligenceEstablished : Prop) : Prop :=
  verifiedApplicableVersion ∧ (provenOffenceByCoveredRepresentative ∧ ¬ dueDiligenceEstablished)

/-- G-1.021, s. 827. Models attribution to directors or officers subject to due diligence. -/
def directorOffencePresumption (verifiedApplicableVersion : Prop)
    (qualifyingEntityOrAgentOffence directorOrOfficer dueDiligenceEstablished : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingEntityOrAgentOffence ∧ directorOrOfficer ∧ ¬ dueDiligenceEstablished)

/-- G-1.021, s. 828. Models the rule of proof for certified reproductions absent contrary evidence. -/
def copyProvesFacts (verifiedApplicableVersion : Prop)
    (penalProceedingUnderAct reproduction inspectorExactnessAffidavitUnder742 contraryEvidence : Prop) : Prop :=
  verifiedApplicableVersion ∧ (penalProceedingUnderAct ∧ reproduction ∧ inspectorExactnessAffidavitUnder742 ∧ ¬ contraryEvidence)

/-- G-1.021, s. 829. Models the obligation to give reasons when the minimum fine is imposed despite the aggravating factor. -/
def reasonsRequiredForMinimumFine (verifiedApplicableVersion : Prop)
    (statutoryAggravatingFactor minimumFineSelected : Prop) : Prop :=
  verifiedApplicableVersion ∧ (statutoryAggravatingFactor ∧ minimumFineSelected)

/-- G-1.021, s. 830. Models the additional fine limit following a prosecution application. -/
def additionalFineAllowed (verifiedApplicableVersion : Prop)
    (prosecutorApplied : Prop) (excessObtained additionalFine : Nat) : Prop :=
  verifiedApplicableVersion ∧ (prosecutorApplied ∧ additionalFine ≤ excessObtained)

/-- G-1.021, s. 831. Models the prosecution prescription window using the supplied fifth anniversary. -/
def prosecutionWithinFiveYears (verifiedApplicableVersion : Prop)
    (offenceDay proceedingDay fiveYearAnniversary : Nat) : Prop :=
  verifiedApplicableVersion ∧ (offenceDay ≤ proceedingDay ∧ proceedingDay ≤ fiveYearAnniversary)

end QuebecLaw.HealthSystemGovernance.Provisions835To1112
