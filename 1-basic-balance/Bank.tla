--------------------------- MODULE Bank ---------------------------
EXTENDS Integers

VARIABLES enes_balance, ahmet_balance

(* start point *)
Init == 
    /\ enes_balance = 10 
    /\ ahmet_balance = 10

(* transfer action 1 *)
AhmetSendMoney == 
    /\ ahmet_balance > 0
    /\ ahmet_balance' = ahmet_balance - 5
    /\ enes_balance' = enes_balance + 5

(* transfer action 2 *)
EnesSendMoney == 
    /\ enes_balance > 0
    /\ enes_balance' = enes_balance - 5
    /\ ahmet_balance' = ahmet_balance + 5

(* next step for system, ahmet or enes can send money  *)
Next == AhmetSendMoney \/ EnesSendMoney

(* strict rule, total money cannot more than 20 *)
TotalBalanceShouldEqual20 == (enes_balance + ahmet_balance = 20)

=============================================================================