# Inventory

We'll begin our adventure by beginning an adventure. The adventures that hooked me were Castle of Riddles and Philosopher's Quest. Philosopher's Quest begins as follows:

> You are standing in a small shop which normally has goods for sale. There are areas of the shop intended for the display of treasure. There is an exit south, above which hangs a sign, reading: "Leave treasure here. Please note that only two objects may be removed from this shop. So choose carefully!"
>
> There is an aqualung here. There is a bunch of keys here A cup of china tea is on the floor. There is a steel rod here.

Set theory is concerned with collections of things. Our adventure has already presented us with such a collection: the four objects in the shop. This opening description allows us to introduce a number of foundational ideas from set theory.

We have a collection of items in the shop. The mathematical name for a collection of items is a **set**. Mathematicians like to assign letters to concepts, because they're lazy, and if they can get away without writing full words, they will. Let's assign the letter `S`$ to the set that contains the four items in the shop. Another concept in set theory is that of **membership**. We can say that the aqualung is a member of the set `S`$. Again, mathematicians spend a lot of time talking about sets, and members of sets, and they'd rather not keep writing "is a member of", so they use a special symbol `\in`$. Its formal name is **membership symbol**. It comes from the Greek letter Epsilon - `\varepsilon`$. It was actually invented by an Italian mathematician called Giuseppe Peano, in 1889. He was writing a book called *Arithmetices principia, nova methodo exposita* - in Latin. He said the symbol stood for *est* - which is Latin for "is". It looks like a capital E in English, so I remember it as "Element of".

With this knowledge we can write our first bit of mathematical specification. We can describe the set `S`$ by listing its members between curly braces:

```$
S = \{\text{aqualung}, \text{keys}, \text{cup}, \text{rod}\}
```

And we can express the fact that the aqualung is a member of `S`$ as follows:

```$
\text{aqualung} \in S
```

Adventure games have a concept known as **inventory** - it basically means the stuff you're currently carrying and/or able to use. In Philosopher's Quest the player starts the game without any items in their inventory.

{line-numbers: false}
```text
:INV

You're not holding anything.
```

This introduces us to another important idea in set theory - the **empty set**. Let's assign the letter `I`$ to the set of items that represents our inventory. There currently aren't any items in the inventory, so the set `I`$ is the empty set. The symbol for the empty set is `\varnothing`$. This one has a story behind it too. It might look like a zero, which helps, given that it means a set with 0 items in it, but it actually comes from Norwegian! In Norwegian, the letter Ø is the 28th letter of the alphabet. It sounds like the eu sound in the French word *deux* or the ö in the German word *schön*. Amusingly the IPA representation is *øː* which is delightfully self-referential. Anyway, the story goes that the French mathematician André Weil introduced it in 1939. Some years later his daughter learned the symbol at school, but didn't know it was her own father who had been responsible for its adoption in the mathematical world, and was suitably impressed when her father told her its origin!

We can state that at the start of the game the set representing player inventory is empty:

```$
I = \varnothing
```

Players attempting to solve text adventures need to interact with the game world - looking at things, moving around, collecting objects, and trying to use them to solve puzzles. Suppose we wanted to use the cup to carry or decant something, we might decide to empty it first. If we try that in the starting room, we are told:

{line-numbers: false}
```text
:EMPTY CUP

You're not holding that!
```

This makes sense, because we know the inventory set is empty. But even if we were to pick up the keys and the rod, we still couldn't interact with the cup because the cup is not a member of the set `I`$. The mathematical symbol for that is just the membership symbol with a line through it. It's called the **non-membership symbol**. We can use it like this:

`\text{cup} \notin I`$: `\text{cup}`$ is not an element of `I`$.

The design and implementation of text adventures is, to a significant degree, a process of making a mathematical model of a closed world, and evaluating expressions within that world to determine outcomes.

So the game engine needs to know about set membership, so it can determine if the user can interact with an object.

The sign in the shop says the player can only remove two items from the shop. So it follows that the game engine also needs to know about how many things are in a set. If the player has three things in their inventory, they should not be allowed to leave the room. The mathematical name for the number of things in a set is **cardinality**. We express that using what are called **cardinality bars**:

```$
|S| = 4
```

The number of elements of set `S`$ is 4.

## Summary

Before we leave the shop, let's write down the model of our adventure so far. The mathematical representations of game state we've been discussing are called **propositions**. Our current propositions are:

The shop is a set of four objects, and those objects are the keys, the cup, the rod, and the aqualung:

```$
\begin{gathered}
|S| = 4 \\
S = \{\text{aqualung}, \text{keys}, \text{cup}, \text{rod}\}
\end{gathered}
```

The player starts the game with no inventory. Inventory is the empty set:

```$
I = \varnothing
```

The game engine asks questions about membership, to determine whether we can use an object. When we attempt to empty the cup, the game checks membership of the cup element against the shop set and the inventory set. The cup belongs to the shop set, but it does not belong to the inventory set:

```$
\begin{gathered}
\text{cup} \in S \\
\text{cup} \notin I
\end{gathered}
```

Because the cup is not in the set `I`$, the game responds to `EMPTY CUP` with "You're not holding that!"

The game cares about cardinality - only two things may be removed from the shop. If the player picks up the rod and the keys, the game state will be:

```$
\begin{gathered}
S = \{\text{aqualung}, \text{cup}\} \\
I = \{\text{keys}, \text{rod}\} \\
|S| = 2 \\
|I| = 2
\end{gathered}
```

When the game asks questions, those questions relate to two mathematical signs. The membership symbol `\in`$ gives information to support decisions about whether the player can use an item, and the cardinality bars `|S|`$ give information to support decisions about whether the player can leave the room.

In the next chapter we'll look a bit more at the outcome of commands - how do we model and make sense of the fact that the same command has different outcomes under different circumstances.
