A really fun problem today.

I started off with a brute force approach replacing question mark characters with possible characters in the string which let me solve Part 1 pretty fast without using my brain too much, but it obviously fell apart terribly for Part 2.

I eventually settled on something a lot simpler for Part 2 which also worked for Part 1. Start off trying to see if we can build a 1 length set of instructions for the barcode. We do this by trying to figure out if what the restriction on each character would need to be.

For example, if we're trying to solve `rro??` we go through and see that in order for 1 length to be valid the first character would need to be both `r` and `o` and different points. This makes it invalid.

Then we move on to two length. In this case the first, third and fifth characters would all need to match the first instruction character in our barcode, and the second and fourth characters would need to match the second instruction character. Therefore, in this example the first instruction character would need to be both `r` and `o` at different points, where the second character is only required to be `r`. Still invalid.

As we move onto a 3 length instruction we can see that:
- instruction 1 must be `r` or `?` (which means actually only `r`)
- instruction 2 must also be `r` or `?` (which means actually only `r`)
- instruction 3 must be `o`

This makes a 3 length valid since we are not restricting any individual character from the instructions to be multiple different things, 3 length is valid.

The core algorithm for this ends up being very simple:

```Ruby
def shortest(input)
  (1..).each do |size|
    poss = []
    input.chars.each_with_index do |c, idx|
      pidx = idx % size
      poss[pidx] ||= Set.new
      poss[pidx] << c unless c == '?'
    end
    return size if poss.all? { it.size < 2 }
  end
end
```

As long as there are 0 or 1 possibilities for each character, our result is valid.
