#import "/template.typ": *

#show: content => post("game-of-life", 0,
[
  Today I wanted to talk to you about the work of one of my favorite mathematicians, John Conway. A brilliant man who had a unique perspective on mathematics, and whose tragic death during the pandemic I deeply mourn. Conway has been so prolific that I could devote all my blog posts to his genius (and I will, to some extent!) without worrying about running out of content. Of all his creations and discoveries, the most famous is surely the one I'm going to tell you about: _The Game of Life_. I've developed a little tool#footnote[Thank you Typst, my dear, for being so wonderful. It only took me a few dozen lines of native code to write a GIF generator for game instances.] so you can witness this fascinating world right here on my blog, so please enjoy!

  _And God said, "Let there be light," and there was light._ (Genesis 1:3)

  = Game? Life?
  == A game without a player?
  Conway was an avid player. He loved games, but also appreciated their relevance to mathematics education. He enjoyed spending time playing Go and Backgammon with his colleagues during tea time (yes, he was British) in the common rooms at the University of Cambridge. In the 1970s, Conway became interested in *cellular automata*. Think of them as an abstractly formalized sandbox studied through the lens of mathematics: a grid of "cells" that change their state (_alive_ or _dead_, _black_ or _white_, _1_ or _0_, etc.) step by step based on simple rules and the states of neighboring cells. Once you set the initial state, a cellular automaton runs on "its own" since each cell updates from one generation to the next based only on its current state, its neighbors' states and the fixed rule set. The player makes no decisions#footnote[If it plays with a piece of paper and a pen, for example, it only changes the state of the game by systematically applying the predefined rules; therefore, it does not act like a sentient player, but like a machine that executes.], and can neither win nor lose. For this reason, it is said to be a *zero-player game*, i.e. a simulation game that does not require a player. 
  
  What particularly interested Conway was how minimal and predetermined rules could give rise to complex behaviors. He spent months testing rule variations until he found the simplest rules that allow the emergence of life-like behavior. It's important to remember that in the 1970s, computer simulations were not common, so Conway and his colleagues tested their rules by manually simulating the game's states on a Go board. A good choice for a two-state (alive or dead) 2D grid: each square on the board represented a cell, and the piece placed on it represented the cell's state (for example, white for _alive_ and black for _dead_), and each cell depended on the state of its eight neighboring cells.

  In the late 1970s, Conway had discovered the “perfect” rules that allowed him to tune the birth and survival thresholds, so populations would neither explode chaotically into infinity nor die out too quickly.\
  There are only 4 rules to follow at each stage between transitions:

  + _(Underpopulation)_ If a living cell has fewer than two living neighbors, it dies.
  + _(Overpopulation)_ If a living cell has more than three living neighbors, it dies.
  + _(Survival)_ If a living cell has two or three living neighbors, it remains alive.
  + _(Reproduction)_ If a dead cell has three living neighbors, it becomes alive.

  #figure(caption: [A simulation illustrating all the rules:

  (in purple) the cell at step $s = 0$ is underpopulated, so it dies at the next step $s = 1$;\
  (in red) the cell at step $s = 0$ is overpopulated, so it dies at the next step $s = 1$;\
  (in yellow) the cell is alive and has 2 living neighbors, so it survives at step $s = 1$;\
  (in green) the cell is dead at step $s = 0$ and has 3 living neighbors, so it becomes alive at step $s = 1$.],
  image("gen-gif/rules.gif", width: 50%, height: 50%))

  == Emergence?
  By defining these 4 simple rules, Conway sought to show that the *emergence* of complex patterns was possible. Not only do such patterns exist, but there are also many of them. So many, in fact, that a genuine taxonomy has been developed to classify them according to their behaviour#footnote[Given the abundance of diverse, autonomous and complex structures, a wiki was later created to explore the _zoology_ of the Game of Life.]. Without any central control, these minimal rules make it possible to generate self-organizing structures whose complexity causes them to behave like living systems: just as chemistry gives rise to biology without an external blueprint.

  Conway spent months with his students brute-force manual testing initial configurations (known as *seeds*) and observing their behavior. What is remarkable about this game is that, even though the rules are deterministic and predetermined, it is impossible to predict the behavior of the cells without simulating it.

  #figure(caption: [The _blinker_, a type of oscillator.],
  image("gen-gif/oscillator.gif", width: 50%, height: 50%))<blinker>

  There are three main types of patterns: *still lifes* (the ones that do not change from one generation to the next), *oscillators* (the ones that cycle through a fixed sequence of states; for example, @blinker shows an oscillator of period 2, meaning it returns to its original shape and position after 2 steps) and *spaceships* (the ones that translate themselves across the grid; see e.g. @glider).

  #figure(caption: [The _glider_, a type of spaceship.],
  image("gen-gif/glider.gif", width: 50%, height: 50%))<glider>

  Cute, isn't it? But there's a whole range of spaceships out there: here's a more complex one in @lobster.

  #figure(caption: [The _lobster_ (an obvious name), a "faster" and "bigger" spaceship than the glider.],
  image("gen-gif/lobster.gif", width: 50%, height: 50%))<lobster>

  Some patterns are significantly more complex because they can grow or produce smaller structures. These are then classified into categories such as *guns* or *breeders*.

  #figure(caption: [The _Gosper glider gun_, a type of gun#footnote[This is the very first gun ever discovered (the oldest structure capable of generating spaceships ever found).], i.e. a structure emitting spaceships periodically (here, in red, you can see the formation of gliders).], image("gen-gif/gun.gif", width: 50%, height: 50%))<gun>

  When he published _The Game of Life_, Conway offered \$50 to anyone who could find a seed capable of growing indefinitely. It took Bill Gosper, a mathematician at MIT, only a few weeks to discover this 36-cell structure that acts as a periodic glider factory (see @gun). Gosper's discovery had a significant scientific impact, as he had just refuted Conway's conjecture: Conway himself did not believe that such simple rules could lead to *infinite growth*; and its evidence had just opened the door to a whole new realm of possibilities.

  = How far can this go?
  If there are structures capable of reproducing gliders, is it possible to construct structures capable of producing Gosper glider guns, each of which will produce gliders? Is it then possible to construct structures that produce these Gosper glider gun structures? And so on?
  == Self-replicating machines?
  Since some structures are capable of acting as true factories for other complex structures, why couldn't there be a structure capable of producing a copy of itself?

  We call any (finite) pattern that copies itself after some period, a *replicator*. John von Neumann, another brillant mathematician, described what replicators needed to exist: a recipe, i.e. a description of themselves, and a machine (known as the constructor) capable of reading that description and constructing the pattern from it. The description acts both as instructions and passive data, avoiding infinite regress (since the machine doesn't need to contain a full picture of itself, only a recipe).\
  Does this description of cell division remind you of a key concept in biology? Yes, indeed: this split between the constructor and the receipe is the same as that between DNA and the ribosome. Von Neumann had predicted this behavior, which is at the origin of life, long before the discovery of DNA's role by biologists#footnote[No hard feelings, it's wonderful to see all the scientific disciplines come together and build on one another.]!

  However, the thing is, I've been selling you a pipe dream with my little animations from the very beginning, and you're probably expecting to see an example of a replicator right below this paragraph. Well... as of today, we don't know of any elementary replicators. But we know they exist #footnote[We even have explicit constructions, often gigantic ones that my little homemade GIFs couldn't possibly handle.]! But, how do we know that? The answer is: *universal computation*.

  == Universal computation?
  Just like in my #link("../p-np/p-np-0.html")[blog post on P vs NP], exploring a topic like this would require me to provide a formal definition of Turing machines and other mathematical and computer science concepts that can quickly seem too abstract. So I'll try to keep it simple without getting into math.

  A *computation* is a task that can be performed by a machine by mechanically following a series of steps. A machine has a specific task to perform: for example, a calculator performs calculations, and a CD player plays CDs. These machines follow a list of instructions (called an algorithm) and each machine has its own list of instructions that it is capable of reading, and thus using to perform a computation. If you want your calculator to be able to play music, you must redesign the machine for that task. *Universal computation* is the surprising discovery that a single machine can do every job of this kind. You don't need to rebuild the machine, you only need to give the right instructions for a specific task.

  This concept is abstract in mathematical terms#footnote[Turing formalized it in a famous paper that laid the foundation for theoretical computer science, hence the term (universal) _Turing machine_.], but every day you use a concrete example of a universal computing machine (I bet you're reading this on a computer or a phone).

  Within two weeks of Conway's discovery, both Conway's team and a group from MIT (involving Gosper) showed that the Game of Life has the power of a universal (Turing) machine, i.e. the *Game of Life is universal*. It can be viewed as a computer in an abstract sense. In practice, the computations are performed differently than on your computer, which uses transistors, but these concepts can be wired. For every concept in a computer, there is an object in the Game of Life that plays the same role: a bit (a 0 or 1) is just a glider present or absent at a given moment (like a transistor that is either on or off); the computer clock is just glider gun (a pattern that emits a glider every fixed number of steps, like a clock); the logic gates (`AND`, `OR`, `XOR`, etc.) are just the collisions between gliders but arranged so that the outcome depends on which gliders arrived; etc.

  Anything your computer can do, the Game of Life can. Calculate $2+2$ in the Game of Life? It's possible. Play Minecraft in the Game of Life? Of course. Play the Game of Life... in the Game of Life#footnote[I can only recommend this great #link("https://blog.amandaghassaei.com/2020/05/01/the-recursive-universe/")[blog post by Amanda Ghassaei]!]? Oh my...

  #figure(caption: [_OTCA metapixel_, constructed by Brice Due, video by Phillip Bradbury.], image("gol.gif", width: 50%, height: 50%))

  = Can I ask a question?

])