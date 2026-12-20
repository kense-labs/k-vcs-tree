---- MODULE Contract ----
\* sync: 1a70ecb37521679f32f40f9ba5b93a51ac76dd5d
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@1a70ecb
\* anchor accepted: verification/model.k:5@1a70ecb
\* anchor post: verification/model.k:5@1a70ecb
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,5,9,13}
Observed == {1,5,9,13}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@1a70ecb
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
