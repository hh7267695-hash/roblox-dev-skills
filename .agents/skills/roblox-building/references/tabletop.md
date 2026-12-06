# Tabletop sets and board games

Read this for chess, okey, cards, dominoes, backgammon or any table game, whether as room decor or as a playable game.

## Choose the scale first

- **Room scale.** The table sits in a room beside the avatar. Table and chairs follow the room scale, and small pieces are exaggerated so they read.
- **Game scale.** The game is played through a scripted camera and clickable pieces. Scale the whole board up so a piece is comfortable to click, and do not let avatars walk on it.

Default to room scale for "decor" or "model" requests and game scale for "play" requests. Write the choice in the plan.

## Build rules

- Real proportions first, then exaggerate only what must read. Pieces get a base detail (a felt ring or plinth), because a bare cylinder reads as a placeholder.
- Round or turned pieces approximate a lathe profile with a stack of cylinders from a radius function. State that it is an approximation and offer a mesh tool for sculpted pieces such as a knight.
- Name pieces by identity and square (`White_Pawn_e2`), set attributes for type, side and square, tag them, and give each piece a base part as its pivot so a move is a single `PivotTo`.

## Rules live in a pure module

- Write the rules as a pure module with no Roblox calls: state in, legal moves or result out. This is the same split as [pure-core examples](../../../../examples/README.md).
- The server holds the real state, validates every client intent (turn owner, piece ownership, legal move, rate) and replicates only what each player may see.
- Test rules against known positions before building any UI. Chess move generation can be verified with perft from the start position: depth 1 is 20, depth 2 is 400, depth 3 is 8902 and depth 4 is 197281. A mismatch proves a move generator bug.

## Hidden information

- Never replicate another player's hand. Other players see face-down pieces with no identifying attribute, and each client receives only its own hand through a remote.
- Reveal hands to everyone only at the showdown the rules define.
- Shuffle on the server with a seeded `Random` created there. The client never decides a draw.

## Okey notes

Standard okey uses 106 tiles: numbers 1 to 13 in four colors, two sets of each (104), plus two fake okey tiles. Four players sit at racks, a face-down pile sits in the middle and one indicator tile is turned up. The okey (wild) tile is the same color as the indicator with the next number up, and 13 wraps to 1. The dealer's neighbor starts with 15 tiles and the others with 14. House rules differ on pairs mode and on whether 13 can connect to 1 in a run, so make those rule flags and confirm them with the user.
