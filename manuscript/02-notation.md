# Notation

This chapter lists the mathematical notation used in the rest of the book. It is the notation of Zermelo-Fraenkel set theory and first-order logic, which is the common ground of most formal methods. Return here whenever a symbol is unfamiliar.

## Sets

A set is a collection of distinct things, called its elements.

- `x \in A`$: `x`$ is an element of `A`$.
- `x \notin A`$: `x`$ is not an element of `A`$.
- `\varnothing`$: the empty set, which has no elements.
- `\{a, b, c\}`$: the set whose elements are exactly `a`$, `b`$ and `c`$.
- `\{x \in A \mid P(x)\}`$: the elements of `A`$ for which `P(x)`$ holds.
- `|A|`$: the number of elements of `A`$.

## Relationships between sets

- `A \subseteq B`$: every element of `A`$ is an element of `B`$.
- `A \subset B`$: `A \subseteq B`$ and `A \neq B`$.
- `A \cup B`$: the union, the elements in `A`$ or `B`$ or both.
- `A \cap B`$: the intersection, the elements in both `A`$ and `B`$.
- `A \setminus B`$: the difference, the elements of `A`$ that are not in `B`$.
- `\mathcal{P}(A)`$: the power set, the set of all subsets of `A`$.
- `A \times B`$: the product, the set of ordered pairs `(a, b)`$ with `a \in A`$ and `b \in B`$.

## Relations and functions

A relation from `A`$ to `B`$ is a subset of `A \times B`$. A function is a relation that gives exactly one result for each input.

- `f : A \to B`$: `f`$ is a function from `A`$ to `B`$.
- `f(x)`$: the result of applying `f`$ to `x`$.
- `\operatorname{dom} f`$: the domain of `f`$, the inputs for which it is defined.
- `\operatorname{ran} f`$: the range of `f`$, the outputs it can produce.
- `x \mapsto e`$: the function that sends `x`$ to the expression `e`$.

## Logic

- `\lnot P`$: not `P`$.
- `P \land Q`$: `P`$ and `Q`$.
- `P \lor Q`$: `P`$ or `Q`$, or both.
- `P \Rightarrow Q`$: if `P`$ then `Q`$.
- `P \Leftrightarrow Q`$: `P`$ if and only if `Q`$.
- `\forall x \in A \cdot P(x)`$: for every `x`$ in `A`$, `P(x)`$ holds.
- `\exists x \in A \cdot P(x)`$: for some `x`$ in `A`$, `P(x)`$ holds.

## Axioms

Two of the Zermelo-Fraenkel axioms show the notation at work. Extensionality says that sets with the same elements are equal:

```$
\forall A \, \forall B \, \bigl( \forall x \, (x \in A \Leftrightarrow x \in B) \Rightarrow A = B \bigr)
```

Power set says that every set has a set of all its subsets:

```$
\forall A \, \exists P \, \forall B \, \bigl( B \in P \Leftrightarrow B \subseteq A \bigr)
```
