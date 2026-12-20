---- MODULE Contract ----
\* sync: 1a743fffa3a86a58eeecf3043a1c5670249f3dd3
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@1a743ff
\* anchor accepted: verification/model.k:5@1a743ff
\* anchor post: verification/model.k:5@1a743ff
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {13}
Observed == {13}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@1a743ff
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
