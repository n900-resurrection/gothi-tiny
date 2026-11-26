# gothi-tiny

A module for [gothi](https://github.com/n900-resurrection/n900-gothi): **Ask the dolphin** in the menu **Modules**. Type a question on the keyboard (slide it out), press **Enter**, and the dolphin answers in a speech bubble. The answers come from [TINY](https://github.com/n900-resurrection/nokia-n900-apps/tree/master/apps/tiny), a neural network with **367,000 weights** that reads and writes letter by letter, knows about 3,500 facts (countries and capitals, chemical elements, animals, space, the body, simple sums, a few words in other languages) and runs on the phone. On other questions it answers confidently and is wrong, and that is part of the fun.

| the empty field | a question | the answer |
|---|---|---|
| ![Empty](screenshots/empty.png) | ![Typed](screenshots/typed.png) | ![Answer](screenshots/answer.png) |

*(Screenshots are rendered on a computer with the same code; the answer is a real answer of TINY.)*

Keys: **Enter** asks, **Esc** (or Ctrl) leaves; in the answer **Up/Down** scroll, **Enter** or **Esc** asks again. With the keyboard closed (the touch layout) the page asks you to slide it out, there is no on-screen keyboard yet.

How it works: `module/ask-tiny` puts the question (from the environment variable `GOTHI_INPUT`, never from the command line) to `tiny /P` (the plain text mode of TINY) and prints only the answer. `GOTHI_TINY_CREATIVITY` (0 to 9, default 0) sets how free the answers are: 0 is the surest, 9 the freest. The network is 380 kB and the answer takes a second or two; nothing is sent anywhere.

Package: `gothi-tiny`, depends on `gothi (>= 0.8.0)` and `tiny`.
