This is the first week this year that hurt my brain.

The general plan was to try and find what was the centre by going to the various extreme points for part 1. If I pick a random node in the set, and then find the distance to all other nodes, if I then see what node is furthest away from that one it'll put my in one corner of what turns out to be a square that our input is dealing with. Then if I find the furthest node from that node, it'll be the opposite corner of my square.

With those two points, in order to find the centre I want to find what is in the midpoint of those, but with just those two points and my naive algorithm it finds all the points along the diagonal of the square. So I just repeated the process. Find one of those points see what's furthest from that and that ends up finding the other corners. The centre is then going to be equidistant from those.


Part 2 brought on the real challenge. I have my three points and I know how far away point 2026 is from each of them. I thought it would be a simple method of triangulation, but it turns out that's a lot easier with circles that have a radius compared with these Manhattan distance style things. I ended up having a set of ~15 or so points that could be my potential location of 2026.

I printed out some graph paper and grabbed a pen and plotted out things to see why this happens and it all made a lot more sense.

Plotting things that are ~21 distance orthogonally from point 1 draws a diamond shape centred around that point. Doing the same for 2 and 3 ends up showing a number of diamonds that share a portion of one of their edges with each over my ~15 points.

From there I realized I needed another point so the trick was to find all of the corners again (better this time) and figure out what the offset of my grid is. If I know that it's 40 distance from the top left to the top right and the distance from the top left to point 1, and the top right to point 1. I can find the y values of the top left and top right. Then doing similar for the top left and bottom left I could find the full coordinates of the top left. The fourth point narrowed it down to one possibility.

Knowing what I know now, this solution could be much simpler and I could actually plot out the entire chart. 

Since my input is a square, if I know the top left and the top right, I can find the shortest path between the top left and the top right. Those are going to be all the points on the top side of the square. Since the top left only has two potential connections, and I know which one is to the right, I can then infer which one is down from that. This can be repeated to fill in the entire square with full coordinates for everything.

I didn't do that, and thus the mess you see before you.
