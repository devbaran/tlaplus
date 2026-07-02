--------------------------- MODULE QuestItem ---------------------------
EXTENDS Integers

CONSTANT questId
CONSTANT itemId
VARIABLES userInventory, userQuestList

Init ==
    /\ userInventory = {}
    /\ userQuestList = {}

CollectQuestItem ==
    /\ itemId \notin userInventory
    /\ questId \in userQuestList
    /\ userInventory' = userInventory \cup {itemId}
    /\ UNCHANGED <<userQuestList>>

TakeQuest ==
    /\ questId \notin userQuestList
    /\ userQuestList' = userQuestList \cup {questId}
    /\ UNCHANGED <<userInventory>>

CompleteQuest ==
    /\ itemId \in userInventory
    /\ questId \in userQuestList
    /\ userInventory' = userInventory \ {itemId}  \* \setminus yerine sadece \ kullanıyoruz
    /\ userQuestList' = userQuestList \ {questId}  \* \setminus yerine sadece \ kullanıyoruz

Next == 
    \/ CollectQuestItem
    \/ TakeQuest
    \/ CompleteQuest

QuestSafetyInvariant ==
    (itemId \in userInventory) => (questId \in userQuestList)
=============================================================================