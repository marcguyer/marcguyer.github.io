---
title: "Fourteen Worktrees"
date: 2026-12-08T09:00:00-05:00
tags: ["AI", "Agentic Coding", "Software Development", "Developer Experience", "Teams"]
description: "How a small team runs many coding agents in parallel on one monorepo without getting in each other's way, and why the code is still worth keeping."
draft: false
comments: true
---

As I write this, I have fourteen git worktrees checked out against one monorepo. Each one is a ticket, and most of them have an agent working in it or waiting for me to review its work. A few of my colleagues are doing the same thing on the same codebase at the same time, and we rarely get in each other's way.

Our small team finished about 1,650 tickets in the last 90 days. A year ago, the same team finished about 300. Agents co-wrote most of that code, which might sound alarming. Here's why it doesn't worry me.

## Every ticket gets its own space

Each ticket gets its own worktree, named after its Jira ticket. A git hook rejects any commit message that doesn't include the branch's ticket number, so every change can be traced back to its ticket. A small bootstrap script sets up the environment the worktree needs.

The Docker Compose project name comes from the worktree's directory name, so each worktree runs its own stack with its own network and volumes. It's the same stack we run in CI.

All of these conventions are in one markdown file, written for both people and agents.

## Rules the repo enforces

The repo includes its own agent hooks. Each one is a small shell script that replaced a review comment someone was tired of writing. Hand-written database migrations are blocked, because we generate them. A branch that changes the schema without a migration, or makes a user-facing change without a changelog entry, gets a warning. We even block British spellings in commit messages. The team chats in German, but the repo is written in American English, and "behaviour" kept slipping in.

Along with the hooks, the repo has skills for work we do often, like adding a data entity, adding an API subservice, or building a shared React component. They save some typing, but mostly they make the twelfth entity an agent adds look just like the first one a person wrote.

## Decisions written down

The repo holds more than fifty architecture decision records and a glossary of domain terms, and most directories have their own notes for whoever is about to change them, person or agent. The main instructions file is short. It mostly says to read the docs closest to the code you're changing and to trust them over the general instructions.

That's what keeps parallel work consistent. When three people's agents change the payout system in the same week, they all read the same decision record.

## Agents at the start of a ticket

We've also put agents at the start of the process. When someone files a ticket, a triage agent reads it against the code and decides whether it's clear enough to build without asking anyone a question. If it isn't, the agent posts its questions on the ticket and sends it back. If it is, and a person agrees, an implementation agent makes the change and opens a pull request.

Nothing merges on its own. Every change goes through a pull request and a human review.

## Fast, and still worth keeping

None of this is clever. It's the normal setup of a well-run team, written down clearly enough that an agent follows it every time. The agents give us the speed. The conventions are why we'll still want to own this code a year from now.

Next, we're working on making a second and third local stack as cheap to run as the first, making test suites safe to run in parallel, and moving to cloud dev boxes for when a laptop runs out of room. I'll write about those as they land.
