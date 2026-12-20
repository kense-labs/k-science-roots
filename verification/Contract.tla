---- MODULE Contract ----
\* sync: 48c541131ee9ccc6a2fb2f4e9e87f114cd3ea2e1
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:6@48c5411
\* anchor accepted: verification/model.k:6@48c5411
\* anchor post: verification/model.k:6@48c5411
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2,4,6,7,8}
Observed == {1,2,4,6,7,8}
PostOK == {1,2,3,4,5,6,7,8,9,10}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:6@48c5411
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
