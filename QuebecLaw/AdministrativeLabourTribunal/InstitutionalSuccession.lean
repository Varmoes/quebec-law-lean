namespace QuebecLaw.AdministrativeLabourTribunal.InstitutionalSuccession

inductive FormerBody where
  | payEquityCommission | labourStandardsCommission | occupationalHealthAndSafetyCommission
  | employmentInjuriesBoard | labourRelationsCommission
  deriving DecidableEq

inductive SuccessorBody where
  | labourStandardsPayEquityAndSafetyCommission | administrativeLabourTribunal
  deriving DecidableEq

/-- Sections 237 and 238. The former body is resolved from the language and
context of the other enactment or document before applying the substitution. -/
def successorReference (contextIndicatesOtherwise : Bool) (body : FormerBody) :
    Option SuccessorBody :=
  if contextIndicatesOtherwise then none
  else
    match body with
    | .payEquityCommission | .labourStandardsCommission | .occupationalHealthAndSafetyCommission =>
      some .labourStandardsPayEquityAndSafetyCommission
    | .employmentInjuriesBoard | .labourRelationsCommission =>
      some .administrativeLabourTribunal

/-- Section 239. Rights and obligations of these two bodies pass to the new Commission. -/
def rightsAndObligationsTransferred : FormerBody → Bool
  | .payEquityCommission | .labourStandardsCommission => true
  | _ => false

end QuebecLaw.AdministrativeLabourTribunal.InstitutionalSuccession
