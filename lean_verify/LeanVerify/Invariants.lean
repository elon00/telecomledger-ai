import LeanVerify.Transitions
namespace LeanVerify
def telecomledger_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= telecomledger_aiQuotaCap
end LeanVerify
