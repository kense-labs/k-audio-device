---- MODULE Contract ----
\* sync: 1977c45af18c44446c2f2417c4df1e3426dc8aec
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@1977c45
\* anchor accepted: verification/model.k:5@1977c45
\* anchor post: verification/model.k:5@1977c45
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,6,7}
Observed == {2,6,7}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@1977c45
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
