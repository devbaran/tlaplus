# Verification of Quest Item Logic in TLA+

While I was playing World of Warcraft and doing some quests, I thought about whether we can be sure that we can get a quest item only if we have the quest.

I wanted to see if that logic works or not and decided to write some really simple TLA+ logic.

In that game, we have some quests.
In one quest, we have to collect one item.
Let's assume that the item comes from a zombie (you have to kill that zombie to collect that item).

But there are rules:
* If the user has the quest, then they can collect that item.
* If the user has the item, then they should have the quest also.
* If the user has that item already, they shouldn't collect that item again.
* When the user turns in (completes) the quest, both the quest and the item should be removed from the user's active lists.

Let's try our case with TLA+.