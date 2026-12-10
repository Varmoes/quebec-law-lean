namespace QuebecLaw.AccessAndPrivacy.DisclosureAgreements

structure ReleaseGrounds where
  publicBodyOrOtherGovernmentAgency : Prop
  necessaryForRecipientPowersOrProgram : Prop
  clearBenefitToPerson : Prop
  justifiedByExceptionalCircumstances : Prop
  necessaryForPublicBodyServiceToPerson : Prop

def qualifyingGround (grounds : ReleaseGrounds) : Prop :=
  (grounds.publicBodyOrOtherGovernmentAgency ∧
    (grounds.necessaryForRecipientPowersOrProgram ∨ grounds.clearBenefitToPerson)) ∨
  grounds.justifiedByExceptionalCircumstances ∨ grounds.necessaryForPublicBodyServiceToPerson

structure AssessmentFindings where
  identifiableReleaseNecessary : Prop
  unreasonableToRequireConsent : Prop
  objectiveOutweighsPrivacyImpactInPublicInterest : Prop
  useEnsuresConfidentiality : Prop

def assessmentSupportsRelease (findings : AssessmentFindings) : Prop :=
  findings.identifiableReleaseNecessary ∧ findings.unreasonableToRequireConsent ∧
  findings.objectiveOutweighsPrivacyImpactInPublicInterest ∧ findings.useEnsuresConfidentiality

structure Agreement where
  written : Prop
  identifiesParties : Prop
  identifiesPurposes : Prop
  describesInformation : Prop
  specifiesTransmissionMethod : Prop
  specifiesSecurity : Prop
  specifiesReleaseIntervals : Prop
  specifiesDuration : Prop

def agreementMeetsContentRequirements (agreement : Agreement) : Prop :=
  agreement.written ∧ agreement.identifiesParties ∧ agreement.identifiesPurposes ∧
  agreement.describesInformation ∧ agreement.specifiesTransmissionMethod ∧
  agreement.specifiesSecurity ∧ agreement.specifiesReleaseIntervals ∧ agreement.specifiesDuration

def agreementInForce (commissionReceiptDay releaseDay : Nat) : Prop :=
  commissionReceiptDay + 30 ≤ releaseDay

def mayReleaseUnderSection68 (grounds : ReleaseGrounds) (findings : AssessmentFindings)
    (agreement : Agreement) (commissionReceiptDay releaseDay : Nat) : Prop :=
  qualifyingGround grounds ∧ assessmentSupportsRelease findings ∧
  agreementMeetsContentRequirements agreement ∧ agreementInForce commissionReceiptDay releaseDay

end QuebecLaw.AccessAndPrivacy.DisclosureAgreements
