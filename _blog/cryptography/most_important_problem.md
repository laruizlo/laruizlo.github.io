---
layout: post
title: On Millennium Prize Problems and Trust Infrastructure
author: Luis A Ruiz Lopez
category: cryptography
tags: [Cryptanalysis, AI, RSA, Post-quantum migration, Riemann Hypothesis]
date: 2026-11-29
---

## The most important problem in math

I love a good breakthrough... or at least I used to.

When I first saw the announcement of a [Lean-verified proof](https://www.math.uwaterloo.ca/~mrubinst/alpoge_claude_grh/) of the Generalized Riemann Hypothesis, I didn't know how to react. I was first introduced to that problem in my early career, and it was always described as the hardest and most important problem in mathematics. For over a century, tons of the smartest mathematicians had tried to solve it, but it would take a breakthrough to make any progress.

However, finally it has been *solved*.

The solution didn't impact my life or the lives of my family. Its confirmation really has nothing to do with cryptography, which is what I do now.

That high spirit didn't last too long though. The day after, I started feeling a bit uneasy -- not because the problem was no longer within reach, but because it became *very clear in my bones* that solving math problems was no longer something unique to humans. Not only had the *[Erdosification](https://www.dpmms.cam.ac.uk/~wtg10/2cultures.pdf)* of math come to an end, but the mere concept of hardness of a mathematical problem had changed fundamentally.

![AI results in mathematics: 2026 highlights, a timeline from May to November 2026](most_important_problem/ai_math_2026_timeline.png)

And that has everything to do with cryptography.

## The test of time

Mathematics used to be an expensive commodity.

I know... Mathematicians were never the highest earners in our society, but that is not exactly what expensive means in this context. What it means is that *thinking is hard*, and that hardness is built in, ingrained deep at the bottom of the security model for all our cryptography. How?

A cryptosystem consists of two things:

- a problem that is hard in theory and
- parameters that make it hard in practice.

We assess the hardness of a problem by how much attention it has received, and how long it has remained unsolved. That's what is referred to as *the test of time*. To use it in the real world, we reach a consensus when the attacks -- i.e., solutions to the problem -- stop improving.

Parameters are then determined by grabbing the best-known attack(s) and working backwards. In this model, these attacks don't change much over time -- predictions of improvements get extrapolated from recent history, considering the human pace of development. Large parameters exist to allow for long-term security while these improvements continue to happen.

However, when asked how secure 128 bits is, we informally argue security by saying

*"it'd take millions of zillions of ages of the universe to break"*,

and then we walk away.

What if another better attack gets discovered?

*"Trust me bro: Tons of mathematicians tried it and failed, we'll be fine. It would take a breakthrough to make any progress."*

Sounds familiar, eh?

No, this time is different. Breakthroughs in mathematics are becoming commonplace. The machines are now solving age-old problems, overturning conjectures, and providing new techniques. Mathematics is having its own industrial revolution.

![Named math problems solved since 2000, with the 2026 AI-involved results broken out month by month](most_important_problem/named_problems_solved.png)

At least while we adjust to this new reality, we can no longer extrapolate the shelf life for a best-known attack to any cryptosystem in the same way we did in the past couple of decades. The test of time changes when the time accelerates. When math becomes cheaper, and thinking can be outsourced, the [half-life of cryptographic hardness](https://www.linkedin.com/pulse/half-life-cryptographic-hardness-dariia-porechna-mbyhf/) shrinks.

We're no longer walking to the destination; we're traveling in a vehicle that is getting increasingly faster... fast.

## Cryptanalynomics

How many people were really trying?

There was no incentive to break people's crypto, much less the one you sell. Cryptanalysis, as a career, was high risk and low reward. Case in point, the only attacks I remember by name are Shor's and Grover's algorithms. Not to mention the number of programs and institutions that fund research in cryptanalysis -- not many.

Neither money nor glory.

Nadia Heninger makes this case in her talk "[cryptanalynomics](https://www.youtube.com/watch?v=Zw_KnYacLmM)." She mentions how cryptanalysis for RSA has been relying on "five underpaid French researchers" and how funding for RSA cryptanalysis is "at most low hundreds of thousands of dollars/year."

No wonder the asymptotic cost of factoring hasn't changed since 1993.

After Shor's algorithm and the planned post-quantum migration, the incentives to improve the existing bound were almost non-existent. The general number field sieve, running in $L_N[1/3, (64/9)^{1/3}]$, remains the best attack we know.

![All modern digital infrastructure resting on one thin block: classical factoring costs precisely L_N(1/3, 1.923). Adapted from xkcd 2347, "Dependency" (CC BY-NC 2.5); factoring cost from Nadia Heninger, "Cryptanalynomics"](most_important_problem/dependency_factoring.png)

However, some of the people who know these algorithms best don't think 1993 is the last stop. In the same talk, Nadia revealed that the guess of Emmanuel Thomé and Antoine Joux is "quasi-polynomial," adding that we "just don't know how to do it." They don't believe RSA-2048 will live long enough to be a victim of a quantum attack. Mind you, this guess was posed pre-AI.

With AI, the cryptanalynomics have changed.

More fruits hang low when you have a ladder, and for the past few months, a lot of fruit is becoming reachable, just hanging there, ripe and ready to be taken. A few months ago, I wrote a [blog post](https://www.keyfactor.com/blog/mathematics-the-strongest-case-for-cryptographic-agility/) for Keyfactor looking into attacks on constructions such as SQIsign, HAWK, and McEliece. To my surprise, the most consequential ones were aided or written by AI. In the case of the [attack on HAWK](https://assets.claude.com/e8d50c167ad47beeb03d6109a4a484be95cb38ea.pdf), Anthropic [says](https://www.anthropic.com/research/discovering-cryptographic-weaknesses) the attack was mostly driven by an agent, with a human checking in occasionally. [The one on McEliece](https://eprint.iacr.org/2026/1630) was AI-assisted, and totally unexpected for most people in the field. What was considered for decades as a conservative choice is [now distrusted](https://www.bsi.bund.de/SharedDocs/Downloads/DE/BSI/Krypto/Hinweis_Classic_McEliece.pdf?__blob=publicationFile&v=2) by the same organization that had previously recommended it.

## Breaking RSA

The quantum threat, we used to say.

We've been talking about how quantum adversaries pose a threat to cryptography for over a decade. But more recently, [rumors](https://scottaaronson.blog/?p=10362#comment-2044495) were going around that quantum computers are no longer needed to factor large integers. If the rumors hold any water, all we needed was a clever classical algorithm, and AI just came up with one; it's just hidden behind closed doors.

Regardless of whether those rumors are true or not, what is true is that we can't, with any degree of confidence, say that the best attack will remain $L_N[1/3, 1.923]$ for the next 2–3 years.

How much better does the attack need to be? Using [NIST's own formula](https://doi.org/10.6028/NIST.SP.800-56Br2) for RSA key strength, shrinking the sieve's constant from 1.923 to about 1.43, with the exponent untouched, makes RSA-2048 roughly as hard as RSA-1024 is today -- that's estimated to be about [30 million dollars of GPU time](https://cognition.com/blog/factoring-rsa-260). A quarter off one constant, not a new complexity class, not a mind-blowing breakthrough, not P=NP or P=BQP, or even factoring in P. It only needs to be better than what's already there.

But we can just migrate, right? Don't we have [a plan](https://nvlpubs.nist.gov/nistpubs/ir/2026/NIST.IR.8547.pdf) in place?

## The most important problem in crypto

Oh, by the way, how is that post-quantum migration going?

Key exchanges are [getting there](https://blog.cloudflare.com/post-quantum-visibility/). Certificates are still running entirely on RSA and ECDSA. Post-quantum solutions (namely Merkle tree certs) will only start [rolling out next year](https://blog.google/security/cultivating-a-robust-and-efficient-quantum-safe-https/) -- if we're lucky.

Trust infrastructure still makes heavy use of RSA-2048, and it is a long way away from reducing its reliance on RSA altogether. Among the top million sites, almost nine in ten RSA keys [are still 2048-bit](https://scotthelme.co.uk/top-1-million-analysis-june-2026-the-state-of-crypto/), that is, over 40% of the entire share. If we talk about root CAs, 18% of the roots in Mozilla's trust store remain RSA-2048.

![Key types in each top-1M crawl, 2017 to 2026: RSA-2048 falls from 82.3% to 40.7% while ECDSA P-256 rises to 51.4%](most_important_problem/top1m_key_types.png)

![Mozilla's web roots by key type, 2016 to 2026: 20 RSA-2048, 54 RSA-4096, 35 ECDSA P-384 and 3 ECDSA P-256 roots today](most_important_problem/mozilla_roots_key_types.png)

What do we migrate to though? Can we just increase the key size? What about ECDSA, is that safe? Do we trust the post-quantum schemes?

We are entering a period of volatile cryptographic assumptions while we adapt to tokens being added to brain-years as our unit to measure cryptanalysis. For the coming several years, it will no longer be tenable to think of crypto as a static component of security.

Regardless of what cryptography we decide to trust moving forward, at the moment we have no option but to find effective ways to migrate away from compromised algorithms.

Is this the current most important problem in crypto? I would argue it is.

![Two migrations side by side: DES took 21 years from warning to public break and 7 more to be withdrawn; SHA-1 went from first attack to browser cutoff in 12 years but stays approved until 2030](most_important_problem/des_sha1_migrations.png)

The speed at which we react must match the speed at which threats are being developed. We can't afford to work on SHA-1 and DES timelines.

## Bottomlining

Are we cooked, chat?

The AI threat to cryptography is different. It isn't that agents have no sense of what is hard -- they absorb our priors too, and will happily declare a problem impossible and not try. The difference is that their priors are cheap to override: you can tell an agent to keep going, run thousands of them on the long shots an expert would drop, and pay by the token instead of by the career.

And tokens are way cheaper.

On the 15th of October of this year, Terence Tao said in a [Numberphile interview](https://www.youtube.com/watch?v=bAnwMdfcMVw) that the AI companies "couldn't touch" the Riemann Hypothesis, that "something beyond current AI" was needed, and that real progress might come from "some combination of humans and AIs in 2050 or something." Five weeks later, on the 20th of November, the prediction was 24 years off. Even the brightest among us are getting blindsided.

In the world of math, the speed of time is changing in front of our eyes, and we must find a way to protect our digital infrastructure from this shake-up.

This is the Trillennium-prize problem.
