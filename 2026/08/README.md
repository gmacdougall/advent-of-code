The classic simple Part 1 and gotcha for Part 2 by adding 100 trillion.

The key for Part 2 was figuring out how to mathematically determine what the character should be without having to find all the intervening characters.

For example, with the sample input (`abcde` seed) I know that when we ask for the character in position 5 (assuming zero index) that this character would have been defined on the first step. Then when I ask for the characters in position 6 or 7, I know those were defined on the second step, etc.

This follows a pattern of [Triangular Numbers](https://en.wikipedia.org/wiki/Triangular_number) offset by the length of the seed. There are some formulas that you can use to figure out which step that we're on and what the starting character in the step is. Then it's some very simple math to figure out what the character is from the source. Recursion back to your starting seed and you can get the answer in ~120ms.

The big help for me today is the [Encyclopedia of Integer Sequences](https://oeis.org/) which helped me find the formulae for these triangular number sequences that I struggled with on my own.
