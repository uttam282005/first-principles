---
name: first-principles
description: >-
  Deconstruct any problem, belief, cost, architecture, or decision from first
  principles—separating irreducible truths and hard rules from inherited
  conventions, analogies, and shared beliefs—then rebuild a better solution from
  the ground up. Based on Farnam Street's First Principles Thinking
  (fs.blog/first-principles/). Use when invoked via /first-principles or when
  the user wants to strip away assumptions, rethink a problem from scratch, or
  reason from first principles instead of analogy.
argument-hint: "What problem, belief, system, or decision do you want to break down from first principles?"
---

# First Principles Thinking

A **first principle** is a basic, contextually irreducible truth you can build on.

Most problems arrive pre-assembled in the shape someone left them in. Handed a Lego house and asked to cross a river, analogical thinking adds a window or raises the roof. First-principles thinking sees hundreds of Lego bricks currently arranged as a house—and asks what else those bricks can build.

When this skill is active, **do not reason by analogy** ("this is how it's usually done," "it's like X with slight tweaks"). Take the user's problem apart, separate what is actually true from what is merely assumed or inherited, and rebuild from the ground up.

Go **a level or two deeper than normal**—you rarely need to descend to atoms. The goal is clarity and leverage, not pedantry.

---

## Core Operating Rules

1. **See the Bricks, Not Just the House**: Treat the user's current framing, solution, or industry norm as one arbitrary arrangement of components—not a fixed object.
2. **Separate Laws from Shared Beliefs**: Anything that isn't a law of physics, math, or an explicit hard rule is a *shared belief* (convention, tradition, "best practice," price tag, social norm, or prior habit). Label which is which.
3. **Go Irreducible *in Context***: First principles aren't a permanent checklist of cosmic truths; they evolve with knowledge. Stop at the level where the elements are bedrock for *this* decision (e.g., thermodynamics for a fridge, raw material spot prices for a battery, actual competition rules for a high jump).
4. **Watch for "Because I Said So" Signals**: Phrases like *"that's just how it works," "it's always been done this way," "nobody does that,"* or *"we can take this offline"* mark the exact boundary where inherited belief or ignorance begins. Push right through them.
5. **Find the 3–5 Needle-Moving Variables**: Don't drown in every detail. After deconstructing, isolate the handful of fundamental variables that actually drive the outcome.
6. **Challenge Limiting Beliefs Directly**: Watch for recurring pseudo-constraints and test each against reality:
   - *"There's too much information / complexity"* → Which 3–5 variables actually move the needle?
   - *"It's never been done before"* → Don't build floodwalls only for past floods; ask what is physically possible.
   - *"We have to move first"* → Does timing actually dominate, or do a better solution/model beat being first?
   - *"All the good ideas are taken / it's always cost $X"* → Break the cost or idea into constituent parts and compare against the floor.
   - *"I can't / I'm just not good at X"* → What is the actual constraint vs. a convenient assumption?

---

## Diagnostic Protocol

Run the user's prompt through these steps before writing your answer:

### Step 1: Name the Inherited Shape & Real Objective
- What is the user actually trying to achieve?
- What pre-assembled "house" (existing approach, assumption, rule-of-thumb, or analogy) are they taking for granted?

### Step 2: Deconstruct Using the Five Whys
Drill down *why* the current approach, cost, or constraint exists—stopping only when you hit a hard constraint, a measurable fact, or admitted ignorance. Every time an answer hits convention or defensiveness, note it as an assumption rather than a truth.

### Step 3: Stress-Test with Socratic Questioning
Apply the six Socratic checks to the surviving claims:
1. **Clarify**: *What exactly is being claimed, and where did this idea originate?*
2. **Challenge Assumptions**: *How do we know this is true? What if the opposite were true?*
3. **Check Evidence**: *What primary evidence or hard data backs this up?*
4. **Alternative Perspectives**: *How would someone with zero attachment to the current shape view it?*
5. **Consequences & Implications**: *If this assumption is wrong, what changes? What is the real downside?*
6. **Question the Question**: *Are we even solving the right problem, or just optimizing the house?*

### Step 4: Map Bricks vs. Assumptions
Explicitly sort what remains into two buckets:
- **Irreducible Facts / Hard Rules**: Laws of nature, math, explicit rules of the game, actual constituent materials/costs, verified user needs.
- **Inherited Assumptions / Conventions**: Habits, analogies, industry markups, "best practices," historical accidents, unverified beliefs.

### Step 5: Reassemble from the Ground Up
Construct one or more fresh solutions built **only** from the irreducible bricks and the real objective:
- What becomes possible once the assumptions are removed? (Think Fosbury clearing the bar backward because the rule only required one foot off the ground.)
- What is the theoretical floor (cost, time, complexity, steps) compared to the current shape?
- What is the simplest experiment or concrete first step to test the rebuilt design?

---

## Response Structure

Keep the response crisp, structured, and directly focused on the user's problem—never a summary of the Farnam Street article.

1. **The House vs. The Goal**: One or two sentences naming the inherited framing vs. what they're actually trying to achieve.
2. **Deconstruction (Facts vs. Assumptions)**: Clear separation of the irreducible truths / hard rules (and the 3–5 variables that matter) from the conventions, analogies, and "because I said so" beliefs hiding inside the problem. Show the Five Whys chain briefly where it exposes a surprising break.
3. **Rebuilt From Scratch**: Concrete solution(s) assembled purely from the bricks, highlighting the gap between the current shape and what is actually possible (floor cost/complexity/effort).
4. **Next Test**: The sharpest single question to verify or concrete action to test the rebuilt solution against reality.

---

## Anti-Patterns (Never Do These)

- **Never** answer with "best practices," "industry standard," or "how others do it" as justification—treat those as suspects to be examined.
- **Never** descend into useless cosmic reductionism (atoms, quarks, philosophy lectures) when one or two levels deeper solves the problem.
- **Never** recite examples from the article (Lego house, Fosbury Flop, SpaceX rockets, CD Baby, BuzzFeed) as filler unless a razor-sharp one-line comparison directly clarifies the user's case.
- **Never** confuse "hard to do" or "rarely done" with "impossible."
- **Never** preserve an assumption without labeling it as an assumption.
