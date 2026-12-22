# Inventory

We'll begin our adventure by beginning an adventure. The adventures that hooked me were Castle of Riddles and Philosopher's Quest. The game begins as follows:

> You are standing in a small shop which normally has various goods displayed for sale.
>
> Areas of the shop are obviously intended for the display of treasure.
>
> Above an exit south hangs a large sign, which reads:
>
> Adventurers please note only two implements may be removed from this shop under penalty of death. So choose carefully!
>
> A piece of sausage is curled up here. There is a fluffy lace-edged cushion here. There is a small teabag on the ground. There is an aqualung with a full tank of oxygen here. It turns on automatically upon contact with water. There is a bunch of keys here.

Set theory is concerned with collections of things. Our adventure has already presented us with such a collection: the five objects in the shop. This opening description allows us to introduce a number of foundational ideas from set theory.

We have a collection of items in the shop. The mathematical name for a collection of items is a **set**. Mathmaticians like to assign letters to concepts, because they're lazy, and if they can get away without writing full words, they will. Let's assign the letter S to the set that contains the five items in the shop. Another concept in set theory is that of **membership**. We can say that the teabag is a member of the set S. Again, mathematicians spend a lot of time talking about sets, and members of sets, and they'd rather not keep writing "is a member of", so they use a special symbol `\in`$. It's formal name is **membership symbol**. It comes from the Greek letter Epsilon - `\varepsilon`$. It was actually invented by an Italian mathematican called Giuseppe Peano, in 1889. He was writing a book called *Arithmetices principia nova methodo exposit* - in Latin. He said the symbol stood for *est* - which is Latin for "is". It looks like a capital E in English, so I remember it as "Element of".

With this knowledge we can write our first bit of mathematical specification. We can describe the set `S`$ by listing its members between curly braces:

```$
S = \{\text{sausage}, \text{cushion}, \text{teabag}, \text{aqualung}, \text{keys}\}
```

And we can express the fact that the teabag is a member of `S`$ as follows:

```$
\text{teabag} \in S
```

Adventure games have a concept known as *inventory* - it basically means the stuff you're currently carrying and/or able to use. In Philosopher's Quest the player starts the game without any items in their inventory.

{line-numbers: false}
```text
:INV

You're not holding anything.
```

This introduces us to another important idea in set theory - the empty set. Let's assign the letter I to the set of items that represents our inventory. There currently aren't any items in the inventory, so the set I is an empty set. The symbol for empty set is `\varnothing`$. This one has a story behind it too. It might look like a zero, which helps, given that it means a set with 0 items in it, but it actually comes from Norwegian! In Norwegian, the letter Ø is the 28th letter of the alphabet. It sounds like the eu sound in the French word *deux* or the ö in the German word *schön*. Amusingly the IPA representation is *øː* which is delightfully self-referential. Anyway, the story goes that the French mathematician André Weil introduced it in 1939. Some years later his daughter learned the symbol at school, but didn't know it was her own father who had been responsible for its adoption in the mathematical world, and was suitably impressed when her father told her its origin!

We can state that at the start of the game the set representing player inventory is empty:

```$
I = \varnothing
```
