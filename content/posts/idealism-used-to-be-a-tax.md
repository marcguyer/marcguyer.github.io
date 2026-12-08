---
title: "Idealism Used to Be a Tax"
date: 2026-12-08T08:00:00-05:00
tags: ["Software Development", "Architecture", "Craft", "AI"]
description: "For most of my career, insisting on building software properly cost me time. Now it costs almost nothing, and the insisting is where the value is."
draft: false
comments: true
---

I've always been fussy about how software gets built. I want the test written first, the infrastructure in code, the decisions written down, and a local environment that behaves like production. For most of my career, that fussiness cost me something. Over the past several months, building a platform on my own, I noticed that it doesn't anymore.

## What it used to cost

Doing things properly takes longer than doing them quickly. Writing the test first, documenting why we chose one database over another, and putting infrastructure in Terraform instead of clicking through the AWS console each took hours that a more pragmatic engineer didn't spend. They shipped on Tuesday. I shipped on Thursday, with something better built. Sometimes that difference mattered to the business, and often it didn't.

I made that trade anyway, at Resite, at Cheddar, and on client systems since. I believed it paid off over time, and I still do. But it was a real cost, and it usually came out of my evenings. The people who settled for good enough weren't wrong. They were making a reasonable call given what quality cost at the time.

## What changed

AI coding agents made the labor cheap. An agent will write the test suite, the Terraform module, the decision record, and the migration in about the time it takes me to describe them.

That changes the math. The things I used to cut under deadline pressure now cost very little. On this project I've written twenty-two architecture decision records. On a solo project in the past, I'd have written maybe three and felt guilty about the rest. Now a decision record comes out of the same conversation that produced the decision. The documentation is current. Every piece of infrastructure is in code. The local environment matches production. Everything I used to file under "we should really do that someday" is done. All the itches are scratched.

## You still have to insist

What didn't get cheaper is knowing what good looks like and refusing to accept less.

An agent will do what you ask, and it will happily do less than you want if you let it. It will skip the test if you don't require one. It will hard-code a value, leave a decision unrecorded, or build something that works on the happy path and nowhere else. It produces plausible work quickly, and plausible isn't the same as correct. If you don't insist on quality, you won't get it, and you'll get a lot of the alternative very fast.

So the fussiness is the value. The standards I used to defend on principle turned out to be exactly what keeps the work honest. A failing test tells the agent what I meant. A decision record keeps it consistent with a choice I made months ago. Terraform lets it change infrastructure in a way I can review. A local environment that matches production lets it check its own work before I ever look at it.

I made a similar argument [about TDD](/posts/improving-efficiency-ai-powered-coding-tdd/) a while back, and I believe it more now.

## The tax is gone

For twenty-five years I paid extra to build things the way I thought they should be built. I assumed I was buying something abstract, like maintainability or a clear conscience. Now the price is close to zero, and the standards are the part that matters most. If you've always been the one who insists on doing it properly, this is a good time to be that person.
