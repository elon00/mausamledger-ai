import LeanVerify.Transitions
namespace LeanVerify
def mausamledger_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= mausamledger_aiQuotaCap
end LeanVerify
