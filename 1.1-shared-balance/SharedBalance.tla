--------------------------- MODULE SharedBalance ---------------------------
EXTENDS Integers

VARIABLES enes_balance, ahmet_balance, shared_balance, 
          ahmet_pending, enes_pending

Init == 
    /\ enes_balance = 10 
    /\ ahmet_balance = 10
    /\ shared_balance = 5      
    /\ ahmet_pending = FALSE   
    /\ enes_pending = FALSE    

AhmetStart ==
    /\ shared_balance >= 5
    /\ ahmet_pending' = TRUE
    /\ UNCHANGED <<enes_balance, ahmet_balance, shared_balance, enes_pending>>

\* commit adiminda balance controlu yapilmadiginda, SharedBalanceNeverNegative violate olur
AhmetCommit ==
    /\ ahmet_pending = TRUE
    /\ shared_balance' = shared_balance - 5
    /\ ahmet_balance' = ahmet_balance + 5
    /\ ahmet_pending' = FALSE
    /\ UNCHANGED <<enes_balance, enes_pending>>

EnesStart ==
    /\ shared_balance >= 5
    /\ enes_pending' = TRUE
    /\ UNCHANGED <<enes_balance, ahmet_balance, shared_balance, ahmet_pending>>

EnesCommit ==
    /\ enes_pending = TRUE
    /\ shared_balance' = shared_balance - 5
    /\ enes_balance' = enes_balance + 5
    /\ enes_pending' = FALSE
    /\ UNCHANGED <<ahmet_balance, ahmet_pending>>

Next == AhmetStart \/ AhmetCommit \/ EnesStart \/ EnesCommit

SharedBalanceNeverNegative == shared_balance >= 0
=============================================================================